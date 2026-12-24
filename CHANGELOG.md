# Changelog

All notable changes to bloodpod are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.2.0] - Unreleased

### Added
- Real Podman integration (slice 1): container list and liveness now shell out to `podman ps -a --format json` / `podman info` instead of dummy data. Falls back to dummy data on failure for now.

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
