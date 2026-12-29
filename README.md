# bloodpod

A small Podman manager built in Blood (desktop UI via `pkg/ui`).

![bloodpod screenshot](docs/screenshots/bloodpod.png)

## Features

- Podman liveness + container list (name, state, image, ports, status).
- Hierarchy-first desktop UI: sidebar sections for Containers, Images, Pods, Volumes, and Networks; Containers toolbar with Refresh, auto-refresh indicator, filter, state facet, sort key, sort direction, and Clear.
- Progressive-disclosure container rows: compact name/badge/image/ports summary, one contextual Start or Stop action, a visible Exec action for running containers, and an overflow menu for Details, Logs, Inspect, Metrics, Exec (running), Restart, and destructive Remove.
- Tabbed inspector for Details, Logs, Inspect, and Metrics, plus the embedded Exec terminal view. One `Mode` state owns Browse, Inspect, Exec, and ConfirmRemove so panels never overlap.
- Container lifecycle: optimistic Start, Stop, Restart, and confirmed Remove with pending feedback and action results.
- Empty, loading, error, and no-match states each offer one primary action; empty-state Start Podman machine and Run sample container run as cancellable background operations with busy and retry states.
- Cmd-K / Ctrl-K command palette covering every container action, Refresh, sidebar sections, theme toggle, and reduced-motion toggle.
- Dark and light themes from semantic `tokens.blood` design tokens (three type sizes, radii, 4/8/12/16/24 spacing), ~150 ms transitions, reduced-motion snapping, and WCAG AA text contrast.
- Native window chrome clearance: the shell and overlays stay below the macOS titlebar/traffic lights and clear the notch in fullscreen; the reserved chrome strip remains draggable and native controls keep receiving clicks.
- Filter (text + state facet) and sort (name/state/image, asc/desc) persisted to `~/.bloodpod.conf`.
- Auto-refresh every 5s without blanking the list on periodic refresh.
- macOS menu bar status item: online/offline dot, running container count, Show and Quit actions.

## Requirements

- Blood toolchain (`blood` CLI) — see `AGENTS.md`.
- Podman (machine running) for real data; the app falls back gracefully when Podman is unavailable.

## Build

```
blood check
blood build
```

## Run

```
./app
```

## Test

```
blood test
```

Run the full local gate with `scripts/verify.sh` (it runs `blood check`, `blood lint`, `blood test`, and `blood build` and prints a short summary). CI runs the same checks on `ubuntu-24.04` via `.github/workflows/ci.yml`.

## Project layout

- `tokens.blood` — `ThemeMode`, semantic `DesignTokens` for dark/light themes, spacing/type/radius scales, and motion helpers.
- `model.blood` — container/domain models, `Section`, `InspectorTab`, `ActionVerb`, `PendingAction`, `Mode`, `Overlay`, `PaletteCommand`, `Msg`, `AppState`.
- `chrome.blood` — host chrome rect/insets types and pure edge-inset conversion; `chrome_mac.m`/`chrome_linux.c` report the native unobscured content rect.
- `data.blood` — Podman CLI wrappers, filtering/sorting, section loading, palette command builder, refresh validation helpers.
- `view.blood` — `draw`, sidebar, toolbar, rows, inspector, exec panel, dialogs, row menu, and palette.
- `update.blood` — `on`, optimistic actions, refresh, section/inspector/palette/theme handlers, and exec helpers.
- `main.blood` — `main` and window loop updating window theme/motion spec and host chrome geometry each draw.
- `app_tests.blood` — pure-function tests.
- `view_tests.blood` — headless visual regression tests (layout, contrast, palette, empty states, invariance, chrome clearance, fullscreen reflow), visual baseline comparisons, and the end-to-end Exec path test.
- `docs/visual-baseline/` — committed headless scene baselines compared by tests; update intentionally with `scripts/update-visual-baseline.sh`.
- `scripts/verify.sh` — local check/lint/test/build summary script.
- `docs/research/features.md` — feature roadmap and status.
- `docs/ui-ux-regression-audit.md` — post-overhaul regression pass, cognitive walkthrough, interaction cost, information scent, and smoke results.

## Status

0.2.5 is the latest release. It ships the hierarchy-first UI/UX overhaul, the restored visible Exec action, native window chrome clearance, Podman machine start, and the labeled sample container action. See `CHANGELOG.md` and `docs/release-0.2.5.md`.

## Contributing

See `CONTRIBUTING.md` for branching, build/test commands, PR expectations, and issue reporting.

## License

MIT — see `LICENSE`.
