#!/usr/bin/env bash
# Builds the ZIP for OpenAI's public plugin directory: dist/owlmastery-<version>.zip.
# Usage: scripts/build-directory-zip.sh
#
# The ZIP is plugins/owlmastery with two changes. The version header is left out, because the directory takes no
# server headers, and submission/review.json goes into the manifest. The script checks what the directory's own
# upload checks, and lists what is still missing before the ZIP can be submitted. It uploads nothing.
# It needs python3 and no package.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
exec python3 -I - "$here" <<'PYTHON'
import hashlib, json, re, struct, sys, unicodedata, zipfile
from pathlib import Path, PurePosixPath

root = Path(sys.argv[1])
plugin = root / "plugins" / "owlmastery"
MANIFEST, MCP = ".codex-plugin/plugin.json", ".mcp.json"
errors, missing = [], []


def fail_if(bad, message):
    if bad:
        errors.append(message)


def supported(text, lines=False):
    """No control, invisible or separator characters, which the directory refuses."""
    return all((c == "\n" and lines) or unicodedata.category(c) not in ("Cc", "Cf", "Zl", "Zp", "Cs", "Co", "Cn") for c in text)


def check_text(name, value, limit, lines=False):
    if not isinstance(value, str) or not value.strip():
        errors.append(f"{name} is missing or empty")
        return
    fail_if(len(value) > limit, f"{name} has {len(value)} characters, over {limit}")
    fail_if(not supported(value, lines), f"{name} has a character the directory refuses")


def check_url(name, value):
    check_text(name, value, 1024)
    fail_if(isinstance(value, str) and not re.match(r"https://[^/@\s]+(/[^\s]*)?$", value), f"{name} is not a plain HTTPS address")


def object_in(path):
    value = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(value, dict):
        sys.exit(f"{path.relative_to(root)} is not a JSON object")
    return value


# The files. Anything unexpected stops the build, so that nothing private slips into a public package.
allowed = re.compile(r"\.codex-plugin/plugin\.json|\.mcp\.json|LICENSE|assets/[\w-]+\.png|skills/[a-z-]+/(SKILL\.md|agents/openai\.yaml|references/[\w-]+\.md)|skills/report/(assets/story\.html|scripts/story\.(sh|ps1))")
files = {}
for path in sorted(plugin.rglob("*")):
    name = path.relative_to(plugin).as_posix()
    if path.is_symlink():
        errors.append(f"{name} is a symbolic link")
    elif path.is_file() and path.name != ".DS_Store":
        fail_if(not allowed.fullmatch(name), f"{name} is not a file this package has")
        files[name] = path.read_bytes()
for name in (MANIFEST, MCP, "LICENSE"):
    if name not in files:
        sys.exit(f"plugins/owlmastery/{name} is missing")

manifest, mcp = object_in(plugin / MANIFEST), object_in(plugin / MCP)
review = object_in(root / "submission" / "review.json")

# The server: no header, and a declared sign-in.
version = manifest.get("version", "")
fail_if(not re.fullmatch(r"\d+\.\d+\.\d+", version), f"version '{version}' is not like 1.2.3")
servers = mcp.get("mcpServers", {})
fail_if(list(servers) != ["owlmastery"], "the MCP file must have the server owlmastery alone")
server = servers.get("owlmastery", {})
headers = server.pop("http_headers", {})
fail_if(headers != {"X-OwlMastery-Plugin": f"codex/{version}"}, f"{MCP} sends {headers}, not the version {version}")
fail_if(set(server) != {"url", "extensions"}, f"the server has {sorted(server)}, not only url and extensions")
check_url("the server's url", server.get("url"))
auth = server.get("extensions", {}).get("com.openai", {}).get("auth", {})
fail_if(auth.get("type") != "oauth" or auth.get("client") != {"mode": "cimd"}, "auth must be oauth with the client mode cimd alone")
for key in ("authorizationUrl", "tokenUrl"):
    check_url(f"auth.{key}", auth.get(key))

# The manifest and its listing.
check_text("name", manifest.get("name"), 64)
check_text("description", manifest.get("description"), 1024, lines=True)
check_text("author.name", manifest.get("author", {}).get("name"), 120)
fail_if(len(manifest.get("keywords", [])) > 25, "more than 25 keywords")
fail_if("apps" in manifest or "hooks" in manifest, "the directory takes no apps and no hooks")
listing = manifest.get("interface", {})
check_text("displayName", listing.get("displayName"), 30)
check_text("shortDescription", listing.get("shortDescription"), 30)
check_text("longDescription", listing.get("longDescription"), 4000, lines=True)
check_text("developerName", listing.get("developerName"), 80)
fail_if(listing.get("category") != "Finance", "the category is not Finance")
for i, text in enumerate(listing.get("capabilities", [])):
    check_text(f"capability {i + 1}", text, 120)
prompts = listing.get("defaultPrompt", [])
fail_if(len(prompts) > 3 or len(set(prompts)) != len(prompts), "more than three starter prompts, or two the same")
for i, text in enumerate(prompts):
    check_text(f"starter prompt {i + 1}", text, 128)
for key in ("websiteURL", "privacyPolicyURL", "termsOfServiceURL"):
    check_url(key, listing.get(key))
if "supportURL" in listing:
    check_url("supportURL", listing["supportURL"])
else:
    missing.append("supportURL in plugin.json: a public support page")


def packaged(name, value):
    """The packaged file a ./ path names, or None."""
    path = PurePosixPath(value) if isinstance(value, str) and value.startswith("./") else None
    if path is None or ".." in path.parts or str(path) not in files:
        errors.append(f"{name} names no file of the package: {value}")
        return None
    return files[str(path)]


for key in ("logo", "composerIcon"):
    image = packaged(key, listing.get(key))
    if image is None:
        continue
    if image[:8] != b"\x89PNG\r\n\x1a\n":
        errors.append(f"{key} is not a PNG")
        continue
    width, height = struct.unpack(">II", image[16:24])
    fail_if(width != height or not 48 <= width <= 4096 or len(image) > 5 << 20, f"{key} is {width} x {height}, {len(image)} bytes")

# The skills.
skills = sorted({name.split("/")[1] for name in files if name.startswith("skills/")})
for skill in skills:
    text = files.get(f"skills/{skill}/SKILL.md", b"").decode("utf-8")
    front = re.match(r"---\n(.*?)\n---\n(.*)", text, re.S)
    if not front:
        errors.append(f"skills/{skill}/SKILL.md is missing or has no front matter")
        continue
    fields = dict(re.findall(r"^([\w-]+): *(.*)$", front[1], re.M))
    fail_if(fields.get("name") != skill, f"skill {skill} is named {fields.get('name')}")
    description = fields.get("description", "")
    check_text(f"the description of {skill}", json.loads(description) if description.startswith('"') else description, 1024)
    fail_if(not front[2].strip(), f"skill {skill} has no text")
    fail_if(set(fields) - {"name", "description"}, f"skill {skill} has front matter Codex does not use: {sorted(set(fields) - {'name', 'description'})}")
    for linked in re.findall(r"references/[\w-]+\.md", front[2]):
        fail_if(f"skills/{skill}/{linked}" not in files, f"skill {skill} names {linked}, which it does not have")
    picker = files.get(f"skills/{skill}/agents/openai.yaml", b"").decode("utf-8")
    for key in ("display_name", "short_description"):
        found = re.search(rf'^  {key}: (".*")$', picker, re.M)
        check_text(f"{key} of {skill}", json.loads(found[1]) if found else None, 120)

# The review, which moves into the manifest.
fail_if(set(review) != {"review", "publication"}, "submission/review.json must have review and publication alone")
cases = review.get("review", {}).get("test_cases", {})
for kind, count, keys in (
    ("positive", 5, ("description", "prompt", "tools_triggered", "expected_behavior")),
    ("negative", 3, ("description", "prompt", "expected_behavior")),
):
    listed = cases.get(kind, [])
    fail_if(len(listed) != count, f"{len(listed)} {kind} test cases, not {count}")
    for i, case in enumerate(listed):
        fail_if(set(case) != set(keys), f"{kind} case {i + 1} has {sorted(case)}")
        for key in keys:
            check_text(f"{kind} case {i + 1}, {key}", case.get(key), 4000)
check_text("release_notes", review.get("publication", {}).get("release_notes"), 4000, lines=True)
if "demo_recording_url" in review.get("review", {}):
    check_url("demo_recording_url", review["review"]["demo_recording_url"])
else:
    missing.append("demo_recording_url in submission/review.json: a video of the test cases")

settings = manifest.setdefault("extensions", {}).setdefault("com.openai", {})
packaged("onboardingSkill", settings.get("onboardingSkill"))
fail_if(set(settings) & set(review), "plugin.json has review texts already: they belong in submission/review.json")
settings.update(review)

if errors:
    print("Not built:", *errors, sep="\n  ", file=sys.stderr)
    sys.exit(1)

for name, value in ((MANIFEST, manifest), (MCP, mcp)):
    files[name] = (json.dumps(value, indent=2, ensure_ascii=False) + "\n").encode("utf-8")
out = root / "dist" / f"owlmastery-{version}.zip"
out.parent.mkdir(exist_ok=True)
# A fixed time and mode, so that the same files always give the same ZIP.
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as archive:
    for name in sorted(files):
        entry = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
        entry.compress_type, entry.external_attr = zipfile.ZIP_DEFLATED, 0o100644 << 16
        archive.writestr(entry, files[name])
data = out.read_bytes()
print(f"{out.relative_to(root)}: {len(files)} files, {len(skills)} skills, {len(data)} bytes, sha256 {hashlib.sha256(data).hexdigest()}")
if missing:
    print("Still missing before it can be submitted:", *missing, sep="\n  ")
PYTHON
