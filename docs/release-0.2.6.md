# Release 0.2.6

Release plan and reference for the 0.2.6 slice.

## What changes

0.2.6 ships the work merged to `develop` since 0.2.5:

- Typed resource lifecycle actions for Images, Pods, Volumes, and Networks (PR #38, issue #27).
- Discriminated `Resource` model keyed by `(ResourceKind, id)`, replacing flat `section_text` with typed Podman JSON boundary parsers and active-section loaders.
- One resource-verb action matrix covering state guards, in-use policy (Block/Cascade/Force), execution mode, failure surface, destructiveness, confirmation copy, Podman argument building, and drift detection.
- Pod Start/Stop/Restart/Remove, Image Pull/Remove, Volume Remove, and Network Remove.
- Cancellable long-running Image Pull worker with streamed progress, pull dialog, progress row, cancel action, and completion/failure reconciliation.
- Generic resource rows, row menus, confirmation dialog, palette contributions, and fresh-list reconciliation with drift rollback.
- Review fixes: drift checks only run when the refreshed section observed the resource kind, and toolbar actions derive from the matrix.

## Version decision

0.2.6 is a small feature slice shipped on a patch bump, following the 0.2.x cadence. Issue #27 is complete; the remaining deferred items stay targeted at 0.3.0.

## Scope

### Must have

| PR | Item | Done when |
| --- | --- | --- |
| [#38](https://github.com/jonandonigv/bloodpod/pull/38) | Resource lifecycle actions (#27) | Typed resource lists, action matrix, confirmations, cancellable Pull, and reconciliation tests pass |

### Won't Have this time

| Issue | Item | Target |
| --- | --- | --- |
| [#24](https://github.com/jonandonigv/bloodpod/issues/24) | Linux StatusNotifierItem tray backend | 0.3.0 |
| [#25](https://github.com/jonandonigv/bloodpod/issues/25) | Configurable auto-refresh interval | 0.3.0 |
| [#26](https://github.com/jonandonigv/bloodpod/issues/26) | Persist settings beyond filter/sort | 0.3.0 |
| [#28](https://github.com/jonandonigv/bloodpod/issues/28) | Keyboard shortcuts, theming, accessibility, and animations | 0.3.0 |
| [#29](https://github.com/jonandonigv/bloodpod/issues/29) | TUI client once terminal capability is available | 0.3.0 |

Out of scope for this release: bulk prune, image build/push/registry auth, and pod creation.

## Definition of Done

- [ ] `blood check` passes.
- [ ] `blood lint` exits 0.
- [ ] `blood test` passes.
- [ ] `blood build` produces the app binary.
- [ ] CI `verify` is green on `ubuntu-24.04`.
- [ ] `CHANGELOG.md` is updated.
- [ ] `README.md` is updated.
- [ ] `package.blood` version is bumped to 0.2.6.
- [ ] The app binary is attached to the release.

## Feature freeze and RC

No RC tag is required for this slice. The final `v0.2.6` tag is created only after the smoke checks below pass.

### macOS smoke checklist

- [ ] Launch the app.
- [ ] Podman online and offline status display correctly.
- [ ] Container list renders and refresh updates it without blanking the list.
- [ ] Images section lists typed rows and Pull opens the reference dialog.
- [ ] Pods section exposes Start/Stop/Restart/Remove with state-guarded menus.
- [ ] Volumes and Networks sections list typed rows with Remove and policy-specific confirmation copy.
- [ ] Active Image Pull shows progress and Cancel aborts the operation.
- [ ] Action failures show Podman stderr and drifted results roll back optimistic state.
- [ ] Cmd-K palette includes active-section resource actions and Pull image.
- [ ] Sidebar sections, inspector, Exec, theme, reduced motion, tray, and sample container still work.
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
- [#28](https://github.com/jonandonigv/bloodpod/issues/28) Keyboard shortcuts, theming, accessibility, and animations
- [#29](https://github.com/jonandonigv/bloodpod/issues/29) TUI client once terminal capability is available
