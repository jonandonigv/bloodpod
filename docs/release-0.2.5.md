# Release 0.2.5

Release plan and reference for the 0.2.5 slice.

## What changes

0.2.5 ships the work merged to `develop` since 0.2.4:

- Hierarchy-first UI/UX overhaul (PR #32): sidebar sections, grouped container toolbar, progressive-disclosure rows, tabbed inspector, Cmd-K command palette, optimistic Start/Stop/Restart/Remove, dark/light design tokens, reduced-motion behavior, and headless visual regression baselines.
- Visible Exec row action restored for running containers, with an end-to-end headless Exec path test (PR #33).
- Native window chrome clearance using host-reported insets, with fullscreen reflow and a native-chrome baseline scene (PR #34).
- Start Podman machine now runs a cancellable background worker with busy, failure, and guidance states (PR #35).
- Run sample container now creates or reuses one labeled `bloodpod-demo` container with pending and retryable failure states, safe cleanup, and prompt cancellation (PR #36).
- `podman_cli.blood` shared Podman CLI helpers and `scripts/verify.sh` local gate summary.

## Version decision

0.2.5 is a feature slice shipped on a patch bump, following the same cadence as 0.2.2 (embedded Exec session) and 0.2.3 (macOS tray). The items deferred from 0.2.4 remain open for 0.3.0 and are not part of this release.

## Scope

### Must have

| PR | Item | Done when |
| --- | --- | --- |
| [#32](https://github.com/jonandonigv/bloodpod/pull/32) | Hierarchy-first UI/UX overhaul | Sidebar, toolbar, rows, inspector, palette, themes, motion, and visual baselines pass tests |
| [#33](https://github.com/jonandonigv/bloodpod/pull/33) | Visible Exec action | Running rows expose Exec directly and the headless Exec path test passes |
| [#34](https://github.com/jonandonigv/bloodpod/pull/34) | Window chrome clearance | Shell and overlays clear native controls and notch; fullscreen reflows to zero inset |
| [#35](https://github.com/jonandonigv/bloodpod/pull/35) | Start Podman machine | Stopped machine starts from the empty state through a cancellable worker with busy and retry states |
| [#36](https://github.com/jonandonigv/bloodpod/pull/36) | Run sample container | Empty state creates or reuses one labeled `bloodpod-demo` with cleanup, cancellation, and tests |

### Won't Have this time

| Issue | Item | Target |
| --- | --- | --- |
| [#24](https://github.com/jonandonigv/bloodpod/issues/24) | Linux StatusNotifierItem tray backend | 0.3.0 |
| [#25](https://github.com/jonandonigv/bloodpod/issues/25) | Configurable auto-refresh interval | 0.3.0 |
| [#26](https://github.com/jonandonigv/bloodpod/issues/26) | Persist settings beyond filter/sort | 0.3.0 |
| [#27](https://github.com/jonandonigv/bloodpod/issues/27) | Lifecycle actions for images, pods, volumes, and networks | 0.3.0 |
| [#28](https://github.com/jonandonigv/bloodpod/issues/28) | Keyboard shortcuts, theming, accessibility, and animations | 0.3.0 |
| [#29](https://github.com/jonandonigv/bloodpod/issues/29) | TUI client once terminal capability is available | 0.3.0 |

The 0.2.5 UI overhaul covers theming, reduced motion, contrast, and the Cmd-K command palette. Issue #28 remains open for the remaining shortcuts, accessibility, and animation scope.

## Definition of Done

- [ ] `blood check` passes.
- [ ] `blood lint` exits 0.
- [ ] `blood test` passes.
- [ ] `blood build` produces the app binary.
- [ ] CI `verify` is green on `ubuntu-24.04`.
- [ ] `CHANGELOG.md` is updated.
- [ ] `README.md` is updated.
- [ ] `package.blood` version is bumped to 0.2.5.
- [ ] The app binary is attached to the release.

## Feature freeze and RC

No RC tag is required for this slice. The final `v0.2.5` tag is created only after the smoke checks below pass.

### macOS smoke checklist

- [ ] Launch the app.
- [ ] Podman online and offline status display correctly.
- [ ] Container list renders and refresh updates it without blanking the list.
- [ ] Sidebar sections and tabbed inspector navigate correctly.
- [ ] Cmd-K palette routes container actions, sidebar sections, theme, and reduced motion.
- [ ] Filter and sort settings persist in `~/.bloodpod.conf`.
- [ ] macOS tray shows dot and running container count, with working Show and Quit actions.
- [ ] Exec session supports input and paste for running containers.
- [ ] Window chrome clearance holds at normal size and fullscreen.
- [ ] Start Podman machine handles stopped, missing-machine, and non-macOS hosts.
- [ ] Run sample container creates or starts one `bloodpod-demo`, shows busy and failure states, and cleans up on failure.
- [ ] Quit exits promptly while a worker is active.

### Linux smoke checklist

- [ ] CI `blood check`, `blood lint`, `blood test`, and `blood build` pass on `ubuntu-24.04`.
- [ ] The built app launches and shows the offline fallback when Podman is absent.
- [ ] Window chrome insets work on Linux; tray remains unavailable (#24).

## Next train

The following issues are deferred to 0.3.0:

- [#24](https://github.com/jonandonigv/bloodpod/issues/24) Linux StatusNotifierItem tray backend
- [#25](https://github.com/jonandonigv/bloodpod/issues/25) Configurable auto-refresh interval
- [#26](https://github.com/jonandonigv/bloodpod/issues/26) Persist settings beyond filter/sort
- [#27](https://github.com/jonandonigv/bloodpod/issues/27) Lifecycle actions for images, pods, volumes, and networks
- [#28](https://github.com/jonandonigv/bloodpod/issues/28) Keyboard shortcuts, theming, accessibility, and animations
- [#29](https://github.com/jonandonigv/bloodpod/issues/29) TUI client once terminal capability is available
