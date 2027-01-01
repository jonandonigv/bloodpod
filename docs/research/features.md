# Container/Podman manager feature research for bloodpod

Goal: identify features in developer-facing container/Podman tools and decide which fit a small Blood-based desktop app (bloodpod). Sources are primary docs/repos only.

## Sources

- Podman Desktop repository/README: https://github.com/podman-desktop/podman-desktop
- Podman Desktop docs (containers): https://podman-desktop.io/docs/containers
- lazydocker repository/README: https://github.com/jesseduffield/lazydocker
- ctop repository/README: https://github.com/bcicen/ctop
- Podman CLI command reference: https://docs.podman.io/en/latest/Commands.html

## Observed features

### Podman Desktop (desktop GUI, multi-engine)
- Containers and pods dashboard: build, run, manage, debug containers and pods. https://github.com/podman-desktop/podman-desktop#containers-and-pods-dashboard
- Work with registries, images (build/push/pull), start containers, create pods. https://podman-desktop.io/docs/containers
- View container logs and access terminal. https://podman-desktop.io/docs/containers
- Multiple container engines (Podman, Docker, Lima, crc). https://github.com/podman-desktop/podman-desktop#multiple-container-engine-support
- Podman engine install/update. https://github.com/podman-desktop/podman-desktop#podman-engine-update-support
- System tray. https://github.com/podman-desktop/podman-desktop#system-tray-support
- Kubernetes contexts/deployments, Compose, extensions, AI lab. https://podman-desktop.io/docs

### lazydocker (terminal UI)
- Single-view status of docker/docker-compose environment. https://github.com/jesseduffield/lazydocker#cool-features
- View logs for a container/service. https://github.com/jesseduffield/lazydocker#cool-features
- ASCII metrics graphs, customizable. https://github.com/jesseduffield/lazydocker#cool-features
- Attach to a container/service. https://github.com/jesseduffield/lazydocker#cool-features
- Restart/remove/rebuild containers/services. https://github.com/jesseduffield/lazydocker#cool-features
- View image ancestor layers. https://github.com/jesseduffield/lazydocker#cool-features
- Prune containers/images/volumes. https://github.com/jesseduffield/lazydocker#cool-features
- Custom commands and config. https://github.com/jesseduffield/lazydocker#cool-features

### ctop (terminal metrics UI)
- Real-time metrics for multiple containers. https://github.com/bcicen/ctop
- Single-container view. https://github.com/bcicen/ctop
- Filter containers; toggle all/running. https://github.com/bcicen/ctop#keybindings
- Sort containers and reverse sort. https://github.com/bcicen/ctop#keybindings
- View logs; exec shell. https://github.com/bcicen/ctop#keybindings
- Configure columns; save config. https://github.com/bcicen/ctop#keybindings

### Podman CLI (underlying operations)
- Container lifecycle: run/create/start/stop/restart/kill/rm/pause/unpause. https://docs.podman.io/en/latest/Commands.html
- Inspection and diagnostics: ps, inspect, logs, top, stats, port, diff, healthcheck. https://docs.podman.io/en/latest/Commands.html
- Images: images, pull, push, build, tag, rmi, history, search, save/load. https://docs.podman.io/en/latest/Commands.html
- Pods, volumes, networks, secrets. https://docs.podman.io/en/latest/Commands.html
- Machine management and Kubernetes play/kube. https://docs.podman.io/en/latest/Commands.html

## Prioritized features

### Must-have
- **Container list with status** (name, image, state, ports). [Done: dummy 0.1.x; real Podman in 0.2.0 slice 1] Rationale: core value of a manager; all four sources center on container listing. Sources: Podman `ps` (https://docs.podman.io/en/latest/Commands.html), Podman Desktop dashboard, lazydocker status view, ctop grid.
- **Start/stop/restart/remove containers**. [Done: start/stop/restart/remove] Rationale: basic lifecycle; smallest useful control surface. Sources: Podman start/stop/restart/rm, Podman Desktop manage, lazydocker restart/remove.
- **View container logs**. [Done] Rationale: first debugging step; available in all tools. Sources: Podman `logs`, Podman Desktop docs, lazydocker, ctop `l`.
- **Refresh/reload state**. [Done] Rationale: state changes externally; prototype already implies refresh. Source: current desktop prototype (`Msg.Refresh`).
- **Container details/inspect** (image, ports, mounts). [Done: details panel + inspect] Rationale: needed to act safely; Podman `inspect`. Source: https://docs.podman.io/en/latest/Commands.html

### Nice-to-have
- **Live resource metrics** (CPU/mem) per container. [Done: 0.2.0] Sources: Podman `stats`, ctop, lazydocker graphs.
- **Filter and sort containers**. [Done] Rationale: improves usability as counts grow. Source: ctop keybindings.
- **Image list** (list only). [Done: 0.2.0; typed Pull/Remove in Unreleased #27] Sources: Podman images; Podman Desktop images.
- **Pods list** (list only). [Done: 0.2.0; typed Start/Stop/Restart/Remove in Unreleased #27] Sources: Podman `pod`.
- **Volumes/networks list**. [Done: 0.2.0; typed Remove in Unreleased #27] Sources: Podman volume/network.
- **Resource lifecycle actions and image Pull** (#27). [Done: Unreleased on feature/resources-lifecycle, shared action matrix with in-use policies, cancellable Pull LRO] Rationale: complete management beyond containers; destructive actions need explicit Podman preconditions and fresh-list reconciliation. Sources: Podman `pull`, `rmi`, `pod`, `volume rm`, `network rm`.
- **Exec into container (shell)**. [Done: 0.2.2, embedded PTY exec with shell discovery and text mirror] Rationale: high value, but needs terminal embedding. Sources: Podman `exec`, Podman Desktop terminal, ctop `e`, lazydocker attach.
- **Persisted filters/sort/config**. [Done: 0.1.1, ~/.bloodpod.conf via std.sys.Host] Rationale: quality-of-life; ctop saves config. Source: ctop `S`.
- **System tray status** (macOS menu bar item: online/offline dot + running container count, menu with Show bloodpod and Quit). [Done: 0.2.3, AppKit `NSStatusItem` via root-package FFI shim `tray_mac.m`; `pkg/ui` has no tray API] Rationale: quick access; Podman Desktop provides it, but optional for small app. Source: Podman Desktop README.

### Out-of-scope (for a small Blood desktop app)
- **Kubernetes contexts/clusters/deployments**. Rationale: large surface; not core to local container management. Sources: Podman Desktop Kubernetes docs, Podman kube.
- **Compose project management**. Rationale: multi-service orchestration beyond single-container manager. Source: lazydocker compose support.
- **Multi-engine support** (Docker/Lima/crc). Rationale: bloodpod targets Podman; abstraction cost high. Source: Podman Desktop multiple engines.
- **Registry authentication and image push/build**. Rationale: build/push workflows are heavy; defer. Sources: Podman build/push/login; Podman Desktop images.
- **Machine management** (Podman VMs). Rationale: platform-specific provisioning; not core. Source: Podman `machine`.
- **Extensions/plugin system**. Rationale: overkill for small app. Source: Podman Desktop extensions.
- **Pruning and bulk cleanup**. Rationale: destructive; can be done via CLI; defer. Source: lazydocker prune.
- **Custom commands/config scripting**. Rationale: power-user feature; not needed for v1. Source: lazydocker custom commands.

## Release status

0.2.5 ships the hierarchy-first UI/UX overhaul, the restored visible Exec action, native window chrome clearance, Podman machine start from the empty state, and the labeled sample container action. The UI overhaul covers theming, reduced motion, contrast, and the Cmd-K command palette; #28 remains open for the rest. Unreleased work on `feature/resources-lifecycle` implements lifecycle actions for images, pods, volumes, and networks plus cancellable image Pull (#27), with typed resource rows, one action matrix, in-use policy confirmations, and fresh-list reconciliation. The deferred items still wait for 0.3.0: Linux StatusNotifierItem tray backend (#24), configurable auto-refresh interval (#25), persisted settings beyond filter/sort (#26), keyboard shortcuts, theming, accessibility, and animations (#28), and the TUI client once terminal capability is available (#29).
