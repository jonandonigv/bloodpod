# Release 0.2.4

Release plan and reference for the 0.2.4 slice. Budget: one day.

## What changes

0.2.4 adds a GitHub Actions CI workflow with a required status check on `ubuntu-24.04`, clears `blood lint` warnings, and adds the release plan and updated release metadata. It adds no user-facing feature.

## Version decision

0.2.4 is a SemVer patch, not a feature slice. It adds CI, clears lint warnings, and updates release docs and metadata without changing app behavior. The next feature slice is 0.3.0.

- Milestone 0.2.4: https://github.com/jonandonigv/bloodpod/milestone/1
- Milestone 0.3.0: https://github.com/jonandonigv/bloodpod/milestone/2

## Scope

### Must have

| Issue | Item | Done when |
| --- | --- | --- |
| [#21](https://github.com/jonandonigv/bloodpod/issues/21) | CI workflow and required status check | `.github/workflows/ci.yml` runs `verify` on `ubuntu-24.04`; `verify` is required on `main` and `develop`; macOS smoke check runs locally |
| [#22](https://github.com/jonandonigv/bloodpod/issues/22) | Lint warnings | `blood lint` exits 0 |
| [#23](https://github.com/jonandonigv/bloodpod/issues/23) | Release slice docs | This plan, `CHANGELOG.md`, `README.md`, `docs/research/features.md`, and the `package.blood` version are updated |

There are no Should Have or Could Have items in 0.2.4.

### Won't Have this time

| Issue | Item | Target |
| --- | --- | --- |
| [#24](https://github.com/jonandonigv/bloodpod/issues/24) | Linux StatusNotifierItem tray backend | 0.3.0 |
| [#25](https://github.com/jonandonigv/bloodpod/issues/25) | Configurable auto-refresh interval | 0.3.0 |
| [#26](https://github.com/jonandonigv/bloodpod/issues/26) | Persist settings beyond filter/sort | 0.3.0 |
| [#27](https://github.com/jonandonigv/bloodpod/issues/27) | Lifecycle actions for images, pods, volumes, and networks | 0.3.0 |
| [#28](https://github.com/jonandonigv/bloodpod/issues/28) | Keyboard shortcuts, theming, accessibility, and animations | 0.3.0 |
| [#29](https://github.com/jonandonigv/bloodpod/issues/29) | TUI client once terminal capability is available | 0.3.0 |

### Scope hammering

Anything that requires new app behavior moves to 0.3.0. 0.2.4 only ships CI, lint cleanups, and release documentation and metadata.

## Definition of Done

Applies to every 0.2.4 item.

- [ ] `blood check` passes.
- [ ] `blood lint` exits 0.
- [ ] `blood test` passes.
- [ ] `blood build` produces the app binary.
- [ ] CI `verify` is green on `ubuntu-24.04`.
- [ ] `verify` is required on `main` and `develop`.
- [ ] macOS smoke check passes locally. GitHub-hosted macOS arm64 runners were unavailable for this repository, so macOS verification is local.
- [ ] `CHANGELOG.md` is updated.
- [ ] `README.md` is updated.
- [ ] `package.blood` version is bumped to 0.2.4.
- [ ] The app binary is attached to the release.

## Feature freeze and RC

After the RC tag `v0.2.4-rc.1`, only fixes and documentation changes land. The final `v0.2.4` tag is created only after both smoke checks below pass.

### macOS smoke checklist

- [ ] Launch the app.
- [ ] Podman online and offline status display correctly.
- [ ] Container list renders and refresh updates it.
- [ ] Filter and sort settings persist in `~/.bloodpod.conf`.
- [ ] macOS tray shows dot and running container count, with working Show and Quit actions.
- [ ] Exec session supports paste and text mirror.

### Linux smoke checklist

- [ ] CI `blood check`, `blood lint`, `blood test`, and `blood build` pass on `ubuntu-24.04`.
- [ ] The built app launches under Xvfb and stays running when Podman is absent.
- [ ] Linux tray is expected to be unavailable (deferred to 0.3.0, see #24).

## Next train

The following issues are deferred to 0.3.0:

- [#24](https://github.com/jonandonigv/bloodpod/issues/24) Linux StatusNotifierItem tray backend
- [#25](https://github.com/jonandonigv/bloodpod/issues/25) Configurable auto-refresh interval
- [#26](https://github.com/jonandonigv/bloodpod/issues/26) Persist settings beyond filter/sort
- [#27](https://github.com/jonandonigv/bloodpod/issues/27) Lifecycle actions for images, pods, volumes, and networks
- [#28](https://github.com/jonandonigv/bloodpod/issues/28) Keyboard shortcuts, theming, accessibility, and animations
- [#29](https://github.com/jonandonigv/bloodpod/issues/29) TUI client once terminal capability is available
