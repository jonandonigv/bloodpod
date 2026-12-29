# UI/UX overhaul regression audit

Base for comparison: `bcacdfc` (0.2.4, before the hierarchy-first overhaul).
Overhaul state: `667b3b9` (merge of `feature/ui-ux-overhaul`).
Fix branch: `feature/ui-regression-exec`.

Scope: verify every previously shipped capability and restore the embedded Exec terminal's visible entry point for running containers. The TUI client (#29) is out of scope: it was never shipped and remains blocked on terminal capability (`prototypes/tui/main.blood`, `CHANGELOG.md` 0.2.4 Known limitations).

Decision trail: `.audit/ui-regression-exec.tsv`.

## Cognitive walkthrough: "open a shell in a running container"

Task: as a first-time user, open an interactive shell inside a running container.

| Step | 0.2.4 | Overhaul before fix | Restored with visible Exec |
| --- | --- | --- | --- |
| Find the container | Scan rows for a `running` badge | Scan rows for a `running` badge | Scan rows for a `running` badge |
| Find the action | See `Exec` among the row buttons | See only `Start`/`Stop` and `More`; no visible Exec label | See `Stop`, `Exec`, `More` on the row |
| Open the shell | Click `Exec` | Click `More`, then scan the menu and click `Exec` | Click `Exec` |
| Result | Terminal panel opens | Terminal panel opens, only after discovering the menu | Terminal panel opens |

Failure points in the overhaul path:

1. The row's visible action set no longer contains `Exec`. A user who does not already know `More` hides it has no row-level cue that Exec exists.
2. `More` gives no information scent for `Exec`. The menu mixes four inspector items, `Exec`, `Restart`, and destructive `Remove`; `Exec` sits fifth in reading order.
3. The palette path (`Commands (Cmd-K)` or `Cmd-K`) requires remembering the command name or scanning a 29-command list for three containers, then typing `Exec <name>`. It is a fallback, not a visible signifier.
4. Exec is correctly limited to `running` containers. If every visible container is stopped, created, or exited, no Exec path appears on a row, which makes the feature look absent unless the user understands the state rule.

## Interaction cost and information scent

Measured from the checked-in view and menu code (not from user timing):

| Metric | 0.2.4 | Overhaul before fix | Restored |
| --- | --- | --- | --- |
| Pointer clicks to open Exec from a running row | 1 (`Exec`) | 2 (`More` -> `Exec`) | 1 (`Exec`) |
| Keystrokes for the pointer path | 0 | 0 | 0 |
| Visible row action labels before opening a menu | 8 on a running row | 2 (`Stop`/`Start`, `More`) | 3 (`Stop`/`Start`, `Exec`, `More`) |
| Menu items to scan after clicking `More` | Not applicable | 7 (4 inspector, `Exec`, `Restart`, `Remove`) | 7, but Exec now also has a direct row path |
| Visible cue that Exec exists | `Exec` label | none | `Exec` label on running rows |
| Palette alternative | none | `Cmd-K`, query, `Enter` (or click `Commands`, scan, click) | unchanged; secondary path |
| State rule visible on the row | Exec only on running rows | Exec only in running rows' menu and palette | Exec only on running rows |
| Disabled feedback during pending action | Not applicable | `More` disabled | `Exec` and `More` disabled with the other row action |

Information scent:

- Before the fix, `More` is a generic overflow label. It signals "additional actions exist" but not "terminal/Exec is inside", and the surrounding row context (container, running state) does not narrow the menu enough to make Exec predictable.
- The palette label `Exec <name>` has good scent once the palette is open, but opening the palette and recalling the exact verb adds interaction cost compared with a visible row button.
- The restored `Exec` button is a direct signifier on the row. It uses the secondary button style so `Start`/`Stop` remains the single primary contextual action, while Exec remains visibly available without opening a menu.

## Previously shipped capability regression pass

Every capability listed through 0.2.4 in `CHANGELOG.md` and `docs/research/features.md` was checked against the current tree and the headless test suite.

| Shipped capability | Introduced | Current path | Result |
| --- | --- | --- | --- |
| Podman liveness and container list (`podman ps -a --format json`) | 0.2.0 | `refresh`, `podman_available`, `podman_containers`, `parse_podman_containers` | pass |
| Container row fields: name, state badge, image, ports, status | 0.1.x / 0.2.0 | `draw_container_row`, details inspector | pass |
| Start / Stop / Restart / Remove lifecycle | 0.1.x / 0.2.0 | primary row action, More menu, palette; optimistic pending and confirm dialog | pass |
| Logs, Inspect, Metrics, Details | 0.2.0 | row click or More menu, inspector tabs, palette | pass; moved from inline row buttons into inspector/More, still reachable |
| Filter and sort (text, state, key, direction) | 0.1.1 | toolbar controls, `visible_containers` | pass |
| Persisted filter/sort in `~/.bloodpod.conf` | 0.1.1 | `load_config`, `save_config`, `fs_to_config`, `config_to_fs` | pass |
| Refresh and 5 s auto-refresh without blanking the list | 0.1.x / 0.2.4 | toolbar Refresh, `main.blood` `every(..., 5s, Msg.Tick)`, `refreshing` flag | pass |
| Images, Pods, Volumes, Networks lists (list-only) | 0.2.0 | sidebar sections, `load_section_text` | pass |
| Embedded Exec terminal: shell discovery, privilege label, paste, text mirror, PTY input | 0.2.2 | row `Exec`, More -> `Exec`, palette `Exec <name>`, `terminal_worker` | pass; visible row signifier restored |
| Tray status: online/offline dot, running count, Show, Quit | 0.2.3 | `tray.blood`, `sync_tray`, `TraySys` loop in `main.blood` | pass in unit/headless wiring; native tray action needs a real desktop session |
| `podman ps` null/absent `Ports` parsing | 0.2.3 | `parse_podman_containers` | pass |
| Empty, loading, error, no-match states | 0.1.x / overhaul | `draw_empty_state` with one primary action each | pass |

No previously shipped capability became unreachable except the Exec row entry point, which the fix restores. Details, Logs, Inspect, Metrics, and Restart intentionally moved under the row menu and inspector as part of the hierarchy-first design. They remain reachable there and from the palette. Exec was the only one whose removal left no visible row cue for a terminal capability that was previously a direct action.

## Smoke testing pass

Smoke scope: every behavior in the release smoke checklist and every feature listed above, exercised through existing tests plus the new end-to-end and baseline tests. Results recorded after the fix run:

- [x] `blood check`: ok
- [x] `blood lint`: ok in `scripts/verify.sh` (dependency advice lints remain informational)
- [x] `blood test`: 39 selected, 39 passed, 0 failed, 0 skipped, 0 refused
- [x] `blood build`: ok
- [x] `scripts/verify.sh`: all checks passed
- [x] Headless launch baseline for browse (dark/light), row menu, Exec terminal, and palette: all match `docs/visual-baseline/`
- [x] Built-app launch smoke check with fake Podman in `PATH` and a temporary `HOME` (no real container changes): process stayed alive and opened a 760x520 `bloodpod` window. Screenshot recaptured to `docs/screenshots/bloodpod.png` showing visible `Exec` on running rows only.

The built-app smoke check used a fake `podman` shim for `info`, `ps`, `logs`, `inspect`, `stats`, and resource lists. Native tray menu clicks and real container exec sessions still require a desktop Podman smoke run; the terminal worker, PTY argv, input routing, paste, mirror, and event handling are covered by the automated tests.

## Visual regression baseline

The overhaul already had layout and contrast lint checks, but no approved baseline of the rendered scene. The fix adds deterministic headless scene snapshots under `docs/visual-baseline/` for the key screens, compared exactly in `blood test`. Each snapshot records visible node order, kind, rounded presented rectangle, background/foreground/border colors, and visible labels. Update with `scripts/update-visual-baseline.sh` only when an intentional visual change is reviewed.

## Window chrome clearance follow-up

Reported defect: macOS window controls (traffic lights) overlapped the `bloodpod` sidebar brand row and could collide with top-right header badges.

Root cause: the app opens a standard `fullSizeContentView` window with a transparent hidden titlebar, so AppKit lays Blood's content under the titlebar. `ui.app` exposes only screen safe insets, not the window content-layout rect, so the shell had no chrome clearance and the top-right badges had no edge-aware guard.

Fix:

- `chrome_mac.m` reports the AppKit content view's unobscured rect from `contentLayoutRect`, intersected with `safeAreaRect` for the notch, in top-left logical points; `chrome_linux.c` reports unsupported because server-decorated surfaces already exclude chrome.
- `chrome.blood` converts that host rect to edge-aware `ChromeInsets` and rejects/clamps malformed or non-finite geometry.
- `main.blood` refreshes the host rect before each draw; `draw` applies it once as root padding, so the sidebar brand row, containers header, inspector/exec content, and all overlays stay inside the safe area while the reserved chrome strip stays empty for AppKit dragging and native control hit testing.
- Fullscreen reports zero inset and reflows back to the original layout; returning to windowed mode restores clearance. The 152 px sidebar brand/badge still fits at the 640×420 minimum size.
- No hardcoded titlebar height, traffic-light offset, or platform branch lives in the view.

Verification:

- [x] `blood check`, `blood lint`, `blood test` (42/42), `blood build`, and `scripts/verify.sh`: pass.
- [x] Pure-inset tests cover macOS top clearance, right/bottom/left edges, fullscreen, clamping, and malformed/NaN/infinity rejection.
- [x] Headless layout assertions verify brand, title, badge, header, palette, row menu, and confirm dialog stay inside the safe rect at normal and minimum sizes and in fullscreen.
- [x] `docs/visual-baseline/chrome-dark.tsv` records the 32 px top-inset scene alongside the existing five baselines.
- [x] Real-window smoke on the built app with the fake Podman shim and temporary `HOME`: traffic lights clear the brand row; dragging the reserved top strip moves the window; clicking the native green control enters fullscreen and reflows the content to the top; exiting fullscreen restores the clearance; opening the command palette keeps its panel inside the safe area.
- [x] `docs/screenshots/bloodpod.png` recaptured from the fixed 760×520 window.

The native strip keeps AppKit's existing hit testing: no Blood widget occupies it after root padding, so traffic-light clicks reach AppKit and drags in the empty strip move the window (both checked in the real-window smoke). Native tray actions and real container exec sessions remain the only desktop surfaces not automated.

