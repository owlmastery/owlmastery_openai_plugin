# When the server is older than this skill

Find the line of what is missing. Never repeat a refused call unchanged.

| Missing | Do this |
| --- | --- |
| `around` or `sharesChangedSince` | Call without `around`, show the two dated snapshots, state no change of a strike or a total, not even of a sign, and say that a split in between would not show |
| `topStrikes` | When `otherStrikes` is larger in size than the net sum of `strikes`, say that more of the net exposure sits at strikes the tool does not list. Never call a listed strike the largest of all |
| `exposure` | Call without it: net totals in `days`, over at most 120 sessions |
| `get_greek_term` | `get_contract_greeks` without `expirations`, and `atm` and `delta25` of its three chains. Say it covers those three alone |
| `get_open_interest` | Say the server does not have it yet, and stop. Never work one out from a few strikes; `get_contract_greeks` has `oi` for strikes the user names |
| `show_greeks`, or a `view` it refuses | The numbers and `url` of `get_greek_exposure`, or `get_greek_history` for `history`. Say this chart is not there yet |
