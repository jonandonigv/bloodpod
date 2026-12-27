# Retrospective: feature/launch-prep

Branch: `feature/launch-prep` vs base `develop` @ `96da478` (3 commits).

## What changed
- Added `CONTRIBUTING.md` (gitflow, build/test, PR, issue guidance).
- Added `docs/launch-checklist.md` (secrets, TODO/FIXME, large-file scans; all pass).
- Updated `README.md` (screenshot link, CONTRIBUTING link).
- Added `docs/screenshots/bloodpod.png`.

No source (`.blood`) changes; launch prep is docs/readiness only. Base already shipped 0.2.0 real Podman integration.

## What went well
- Automated public-launch checks pass with no source changes.
- Repo hygiene verified: no secrets, no TODOs, no tracked files >1MB; `.gitignore` covers `.blood/`, `app`, `target/`.
- Clear gitflow and contribution path now documented.
- Verification green (see below).

## Issues / risks
- No CI yet; checks are manual and must be rerun per change.
- Deferred features remain: exec shell (terminal embedding gap), system tray, TUI (capability gap), keyboard shortcuts/theming/a11y/animations, fixed 5s refresh, persisted config beyond filter/sort, and manage actions for images/pods/volumes/networks.
- Binary `app` is build output and gitignored; ensure releases attach it rather than commit it.
- Single screenshot tracked; keep image size bounded.

## Verification
- `blood check`: ok
- `blood build`: ok (`app.main -> app`)
- `blood test`: ok (8/8 passed)
- Launch checklist: all automated checks pass

## Recommended next steps
- Public flip: open PR `feature/launch-prep -> develop`, merge, then `develop -> main`, tag `v0.2.0`, publish release (attach `app` + screenshot).
- CI later: add GitHub Actions running `blood check && blood build && blood test` plus the launch scans; keep manual until then.
- Deferred features: prioritize exec shell, system tray, persisted refresh/config, and manage actions for images/pods/volumes/networks; leave out-of-scope items (K8s, compose, multi-engine, registry push/build, machine management) for later.