# bloodpod

A small Podman manager built in Blood (desktop UI via `pkg/ui`).

![bloodpod screenshot](docs/screenshots/bloodpod.png)

## Features

- Podman liveness + container list (name, image, state, status, ports).
- Container lifecycle: start, stop, restart, remove (with confirmation).
- Container details, inspect, and logs panels.
- Filter (text + state facet) and sort (name/state/image, asc/desc).
- Empty-state CTAs: "Start Podman machine" and "Run sample container".
- Auto-refresh every 5s.
- macOS menu bar status item: online/offline dot, running container count, Show and Quit actions.
- Persisted filter/sort/config (`~/.bloodpod.conf`).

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

## Project layout

- `model.blood` — data models, enums, `Msg`, `AppState`, `THEME`.
- `data.blood` — Podman CLI wrappers and helpers.
- `view.blood` — `draw`.
- `update.blood` — `do_action`, `refresh`, `on`.
- `main.blood` — `main`.
- `app_tests.blood` — pure-function tests.
- `docs/research/features.md` — feature roadmap and status.

## Status

0.2.3 shipped: macOS menu bar status item and Podman JSON parsing fix for containers without published ports. See `CHANGELOG.md`.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for branching, build/test commands, PR expectations, and issue reporting.

## License

MIT — see `LICENSE`.
EOF