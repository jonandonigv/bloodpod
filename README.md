# bloodpod

A small Podman manager built in Blood (desktop UI via `pkg/ui`).

![bloodpod screenshot](docs/screenshots/bloodpod.png)

## Features

- Podman liveness + container list (name, state, image, ports, status).
- Hierarchy-first desktop UI: sidebar sections for Containers, Images, Pods, Volumes, and Networks; typed resource lists with counts, state/in-use badges, metadata, Refresh toolbars, empty states, and row menus. Containers keep the filter, state facet, sort key, sort direction, and Clear toolbar.
- Progressive-disclosure container rows: compact name/badge/image/ports summary, one contextual Start or Stop action, a visible Exec action for running containers, and an overflow menu for Details, Logs, Inspect, Metrics, Exec (running), Restart, and destructive Remove.
- Tabbed inspector for Details, Logs, Inspect, and Metrics, plus the embedded Exec terminal view. One `Mode` state owns Browse, Inspect, Exec, ConfirmAction, and PullImage so panels never overlap.
- Container lifecycle: optimistic Start, Stop, Restart, and confirmed Remove with pending feedback and action results.
- Resource lifecycle for images, pods, volumes, and networks: Pod Start/Stop/Restart/Remove, Image Pull/Remove, Volume Remove, and Network Remove, driven by one action matrix with in-use policy confirmations (cascade containers, refuse in-use volume removal, force network removal), real Podman failure detail, and fresh-list reconciliation with drift detection.
- Long-running image Pull: reference dialog, streamed progress row, cancel action that aborts the Podman child, and completion/failure reconciliation.
- Empty, loading, error, and no-match states each offer one primary action; empty-state Start Podman machine and Run sample container run as cancellable background operations with busy and retry states.
- Cmd-K / Ctrl-K command palette covering every container and active-section resource action, global Pull image, Refresh, sidebar sections, theme toggle, and reduced-motion toggle.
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
- `model.blood` — container and resource domain models (`Resource`, `ResourceKey`, `ResourceKind`), `Section`, `InspectorTab`, `PendingAction`, `Mode`, `Overlay`, `PaletteCommand`, `Msg`, `AppState`.
- `actions.blood` — the resource-verb action matrix, state guards, in-use policies, Podman argument builder, confirmation copy, drift detection, and action outcome helpers.
- `chrome.blood` — host chrome rect/insets types and pure edge-inset conversion; `chrome_mac.m`/`chrome_linux.c` report the native unobscured content rect.
- `data.blood` — Podman CLI wrappers, typed JSON boundary parsers, typed section loaders, filtering/sorting, palette command builder, refresh validation helpers.
- `view.blood` — `draw`, sidebar, toolbars, container/resource rows, inspector, exec panel, dialogs, row menus, and palette.
- `update.blood` — `on`, optimistic and pull actions, confirmations, reconciliation, refresh, section/inspector/palette/theme handlers, and exec helpers.
- `pull.blood` — cancellable background image-pull worker with streamed progress events.
- `machine.blood` — background Podman machine start worker.
- `sample.blood` — background labeled sample container worker.
- `main.blood` — `main` and window loop updating window theme/motion spec and host chrome geometry each draw; owns worker channels and cleanup.
- `app_tests.blood` — pure-function tests.
- `view_tests.blood` — headless visual regression tests (layout, contrast, palette, empty states, invariance, chrome clearance, fullscreen reflow), visual baseline comparisons, and the end-to-end Exec path test.
- `docs/visual-baseline/` — committed headless scene baselines compared by tests; update intentionally with `scripts/update-visual-baseline.sh`.
- `scripts/verify.sh` — local check/lint/test/build summary script.
- `docs/research/features.md` — feature roadmap and status.
- `docs/ui-ux-regression-audit.md` — post-overhaul regression pass, cognitive walkthrough, interaction cost, information scent, and smoke results.

## Status

0.2.5 is the latest release. It ships the hierarchy-first UI/UX overhaul, the restored visible Exec action, native window chrome clearance, Podman machine start, and the labeled sample container action. See `CHANGELOG.md` and `docs/release-0.2.5.md`.

Unreleased work on `feature/resources-lifecycle` implements #27: typed resource lifecycle actions for images, pods, volumes, and networks, the shared action matrix, and cancellable image Pull with progress. See `CHANGELOG.md`.

## Contributing

See `CONTRIBUTING.md` for branching, build/test commands, PR expectations, and issue reporting.

## License

MIT — see `LICENSE`.
