# The package for OpenAI's plugin directory

`review.json` has the test cases and the release notes for a listing in OpenAI's plugin directory: five questions the plugin must answer, and three it must turn down. `scripts/build-directory-zip.sh` puts them into the manifest of the package, checks it against the directory's published rules, and says what is still missing.

To change a test case, edit `review.json` and build again. Never include account credentials in the repository or package.
