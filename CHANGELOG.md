# Changelog

All notable changes to bloodpod are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.2.6] - 2027-01-01

### Added
- Resource lifecycle (#27): typed `Image`, `Pod`, `Volume`, and `Network` domain models in a discriminated `Resource` union keyed by `(ResourceKind, id)`, with typed Podman JSON boundary parsers and loaders for active non-container sections.
- Single resource-verb action matrix (`actions.blood`) covering `kind × verb × state guard`, in-use precondition policy (cascade, block, force), execution mode, failure surface, destructive flag, Podman argument builder, and confirmation title/detail helpers for containers, images, pods, volumes, and networks.
- Pod Start/Stop/Restart/Remove, Image Pull/Remove, Volume Remove, and Network Remove actions with policy-specific confirmation copy and optimistic row pending state.
- Long-running image Pull worker (`pull.blood`) streaming nonempty stdout/stderr progress lines, aborting the child on cancel or quit, with pull dialog, progress row, cancel action, and failure/success reconciliation.
- Generic action confirmation dialog and resource row menus driven by the action matrix; Images toolbar and empty state expose Pull image.
- Action reconciliation against fresh lists after every action: failures show real Podman stderr/last stdout, and drifted results (resource still present after Remove or unexpected state after Start/Stop/Restart) roll back optimistic state and show a clear drift message.
- Tests for the action matrix, guards, action args, JSON parsing shapes, resource helpers, confirmation text, palette resource commands, pull progress/cancel transitions, shim-podman pull streaming and cancellation, drift/failure reconciliation, and non-container resource rendering.

### Changed
- `PendingAction` is keyed by `ResourceKey` and records progress/cancellable state; `Mode.ConfirmRemove` became generic `Mode.ConfirmAction` plus `Mode.PullImage`; `Overlay.RowMenu` carries a `ResourceKey`.
- Palette command actions carry `ResourceKey`, add `PaletteKind.Resource` and `PaletteAction.PullImage`, and include resource lifecycle commands for the active non-container section plus a global Pull image command.
- Non-container sections render typed resource rows, headers with counts/badges, toolbars, empty states, and row menus; `AppState.resources` replaces `section_text`, and refresh reloads containers plus the active section.
- Container row, inspector, menu, confirmation, and update routing moved to generic action messages while keeping the Containers workspace visually unchanged.
- Palette visual baseline updated for the added Pull image command; other baselines unchanged.
- Package version bumped to 0.2.6; README status, `docs/research/features.md`, and `docs/release-0.2.6.md` updated.

## [0.2.5] - 2026-12-29

### Added
- Hierarchy-first desktop UI overhaul: semantic design tokens (`tokens.blood`) for dark and light themes, three type sizes, radii, 4/8/12/16/24 spacing, ~150 ms motion, reduced-motion snapping, and WCAG AA text contrast.
- Sidebar navigation for Containers, Images, Pods, Volumes, and Networks with selected/hover/pressed/focus states; sidebar footer theme and reduced-motion toggles plus a Commands (Cmd-K) trigger.
- Containers toolbar grouping Refresh, the auto-refresh indicator, filter, state facet, sort key, sort direction, and Clear.
- Progressive-disclosure container rows: compact summary, one contextual Start/Stop action, a visible Exec action for running containers, and an overflow row menu with Details, Logs, Inspect, Metrics, Exec, Restart, and Danger Remove.
- Tabbed inspector for Details, Logs, Inspect, and Metrics; Exec remains a terminal view owned by `Mode`.
- Cmd-K / Ctrl-K command palette covering every container action, Refresh, every sidebar section, theme toggle, and reduced-motion toggle, with case-insensitive filtering and arrow/enter/escape navigation.
- Optimistic Start/Stop/Restart/Remove with pending row feedback and confirmation dialog for Remove.
- Headless visual regression suite in `view_tests.blood` covering layout, contrast, overlays, empty states, palette routing, optimistic/refresh helpers, and token invariants.
- Committed headless visual baselines for browse (dark/light, plus a native-chrome inset scene), row menu, Exec, and palette in `docs/visual-baseline/`, compared exactly by tests and refreshable via `scripts/update-visual-baseline.sh`.
- Host-provided window chrome geometry (`chrome.blood`, `chrome_mac.m`, `chrome_linux.c`) converted into edge insets so the shell and overlays stay clear of macOS traffic lights/titlebar/notch while fullscreen reflows to zero inset.
- End-to-end headless Exec regression test covering running row context, More -> Exec, terminal input routing, and the restored visible Exec action.
- `scripts/verify.sh` for a short local check/lint/test/build summary.

### Fixed
- "Run sample container" now creates or starts one labeled `bloodpod-demo` container from the empty state, with pending and retryable error states, partial-container cleanup, and cancellation on quit.
- "Start Podman machine" now actually starts the stopped Podman machine through a cancellable background worker, with busy and retry states plus explicit guidance for no machine, missing Podman, and non-macOS hosts.
- Restored a visible Exec row action for running containers after the overhaul moved the embedded terminal behind the overflow menu. The overflow menu and Cmd-K palette remain available.
- Window controls no longer overlap the sidebar brand row or top-right header badges: the root shell applies host-reported chrome insets, overlays stay inside the safe area, and the reserved strip remains draggable with native control clicks intact. Fullscreen and minimum-size layouts reflow without changing the rest of the UI.

### Changed
- Replaced independent selection, view-mode, confirmation, and exec state fields with the single `Mode`, `Overlay`, and `pending` fields in `AppState`.
- Refresh now preserves filter, section, overlay, inspector tab, and exec session, using a `refreshing` flag instead of blanking the list on periodic refreshes.
- Window theme and motion preference update live from `AppState` each UI loop.
- Package version bumped to 0.2.5; README status, `docs/research/features.md`, and `docs/release-0.2.5.md` updated.

## [0.2.4] - 2026-12-28

### Added
- GitHub Actions CI workflow with a single `verify` job on `ubuntu-24.04`, running Blood 0.0.19 `check`, `lint`, `test`, and `build` on push and pull request to `main` and `develop`.
- Required status check `verify` enabled on `main` and `develop`.
- Release plan and reference in `docs/release-0.2.4.md` with scope, Definition of Done, RC smoke checks, and deferred 0.3.0 work.

### Changed
- Lint warnings cleared: explicit config error handling, removed dead exports and literal clones.
- README status updated to 0.2.4; removed stray `EOF` line.
- Package version bumped to 0.2.4.
- `docs/research/features.md` records 0.2.4 as a release-engineering patch with deferred items waiting for 0.3.0.

### Known limitations
- Linux StatusNotifierItem tray backend is not included (#24).
- Auto-refresh interval remains fixed at 5s and is not configurable (#25).
- Persistent settings are limited to filter and sort (#26).
- Lifecycle actions are limited to containers; images, pods, volumes, and networks are list-only (#27).
- No keyboard shortcuts, theming, accessibility, or animations (#28).
- No TUI client until terminal capability is available (#29).

## [0.2.3] - 2026-12-27

### Added
- macOS menu bar status item: online/offline dot plus running container count, with Show bloodpod and Quit menu actions.

### Changed
- App refreshes once at launch and then every 5s via one `Shell.every` timer; refresh also derives the tray status.
- README status updated to 0.2.3.
- Package version bumped to 0.2.3.

### Fixed
- `podman ps` rows with `Ports: null` (containers without published ports) now parse instead of falling back to dummy data.

## [0.2.2] - 2026-12-27

### Added
- Embedded Podman exec terminal session for running containers, with shell discovery, privilege indicator, bracketed paste, and screen-reader text mirror.

### Changed
- README status updated to 0.2.2.
- Package version bumped to 0.2.2.

## [0.2.1] - 2026-12-27

### Added
- Public launch prep: automated launch checklist report, running app screenshot, and `CONTRIBUTING.md`.

### Changed
- README status updated to 0.2.1.
- Package version bumped to 0.2.1.

## [0.2.0] - 2026-12-24

### Added
- Real Podman integration: container list and liveness shell out to `podman ps -a --format json` / `podman info`.
- Lifecycle actions (start/stop/restart/remove) shell out to `podman`.
- Logs panel uses `podman logs`.
- Inspect panel uses `podman inspect`.
- Live metrics panel uses `podman stats --no-stream`.
- Image list view uses `podman images`.
- Pods, volumes, and networks list views.

### Changed
- `do_action` now calls real Podman commands then refreshes state.

### Known limitations
- Exec shell and system tray deferred (capability gaps: terminal embedding, OS integration).
- Auto-refresh interval fixed at 5s; no persisted config beyond filter/sort.

## [0.1.1] - 2026-12-24

### Added
- Persisted filter/sort/config: saves to `~/.bloodpod.conf` (JSON via `std.json`) on every filter/sort change; loaded on first refresh.

### Changed
- Package capabilities extended with `.Host` (Fs, Env, Clock, Net, Tty, Random) to support config persistence.

## [0.1.0] - 2026-12-24

### Added
- Desktop app (Blood + `pkg/ui`) showing Podman liveness and a container list.
- Container lifecycle actions: start, stop, restart, remove (with confirmation).
- Container details and inspect panels.
- Container logs panel.
- Filter (text + state facet: All/Running/Exited/Created) and sort (Name/State/Image, Asc/Desc) as a derived view over canonical containers.
- Empty-state CTAs: "Start Podman machine" and "Run sample container".
- Status badge, last-updated indicator, transient success badge, per-row working indicator.
- Auto-refresh every 5s via self-re-arming `Tick` + `Cmds.after`, reentrancy-guarded by `UiState.Loading`.
- Pure-function tests (`app_tests.blood`, 8 tests) for `ports_label`, `state_badge_tone`, `dummy_containers`, `matches_filter`, `filter_changed`.

### Changed
- Desktop app moved from `prototypes/desktop/` to repository root.
- `main.blood` split into `model/data/view/update/main` (all `namespace app`).
- Header split into left/right groups with `SpaceBetween` justify to prevent overlap.
- Container list made scrollable (fill height).

### Fixed
- Crash in logs/inspect panels (removed split/index counter; panels now render as single `v.text`).
- ViewLogs move-after-use ownership error.
- Inspect handler.
- Dummy logs simplified to a single line to avoid test crash.

### Known limitations
- Uses dummy data (4 containers) for UX verification; real Podman CLI calls not yet enabled.
- Auto-refresh interval fixed at 5s; no persisted config.
- No live metrics, image list, pods, volumes/networks, exec shell, or system tray (deferred).
- No keyboard shortcuts, theming, accessibility, or animations (deferred).
- TUI prototype remains blocked (`tui.run` requires `terminal.TermWakeCtlSys` capability).
