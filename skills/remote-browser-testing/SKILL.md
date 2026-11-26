---
name: remote-browser-testing
description: Test a web UI in remote Edge, Firefox, Chrome, or WebKit browser sessions using playwright-cli when browser compatibility or remote browser acceptance checks are required.
---

# Remote Browser Testing

Use `playwright-cli` for remote browser automation. Do not use Playwright MCP for this workflow.

## Browser selection

- `msedge`: Microsoft Edge compatibility; default for general UI testing.
- `firefox`: Firefox compatibility.
- `webkit`: Safari/WebKit compatibility; this is not native Safari.
- `chrome`: Chrome compatibility when requested.

For explicit cross-browser validation without a narrower browser list, run the same scenario in `msedge`, `firefox`, and `webkit`. Include `chrome` when the acceptance criteria request it.

## Procedure

1. Identify the browsers required by the acceptance criteria.
2. Give each task and browser a unique session name. Never share sessions between unrelated tasks.
3. Attach with `bash scripts/browser-attach.sh <browser> <session>` from this skill directory. The script connects to the configured remote Playwright endpoint.
4. Run commands with `playwright-cli -s=<session> ...`. Prefer `find` or targeted `snapshot` calls over verbose page output.
5. Record failed assertions, relevant console or network errors, and screenshots that show a failure.
6. Repeat the same scenario and assertions in every selected browser; report the result for each browser separately.
7. Detach every attached session with `playwright-cli -s=<session> detach`, including after failures.

Do not change Kubernetes ConfigMaps to switch browsers. Do not claim a browser passed unless its scenario actually executed and its assertions passed.
