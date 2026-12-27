# Retrospective: Public Launch & Securing Merges

Scope: making `bloodpod` public and hardening merges (v0.2.1, 2026-12-27).

## Current state
- Visibility: PUBLIC (`jonandonigv/bloodpod`), default branch `main`.
- Releases: v0.1.0, v0.1.1, v0.2.0, v0.2.1 (latest, 2026-12-27).
- Branch protection (main + develop): PR required, 1 approval, code-owner review, dismiss stale reviews, conversation resolution, no force push/deletion. Admins not enforced.
- Flow: feature/* -> develop (PR) -> main (merge commit), tag on main.

## What went well
- Public flip completed with clean hygiene: no secrets, no TODO/FIXME, no tracked files >1MB; `.gitignore` covers build outputs.
- Launch checks and `blood check`/`build`/`test` (8/8) green; README/CONTRIBUTING/launch checklist in place.
- CODEOWNERS + branch protection now gate merges on both long-lived branches.
- v0.2.1 shipped with real Podman integration and release attached.

## Issues / risks
- No CI: checks are manual and must be rerun per change.
- Admins not subject to protection (`enforce_admins` false) — bypass possible.
- Single maintainer (@jonandonigv) is sole code owner and approver; no second reviewer available.
- Deferred features remain unbuilt: exec shell (terminal embedding gap), system tray, TUI, keyboard shortcuts/theming/a11y/animations, fixed 5s refresh, persisted config beyond filter/sort, manage actions for images/pods/volumes/networks.
- Out-of-scope items deferred further: K8s, compose, multi-engine, registry push/build, machine management.

## Follow-ups
- Add GitHub Actions: `blood check && blood build && blood test` + launch scans (manual until then).
- Enable `enforce_admins` once a second maintainer exists; consider required status checks.
- Prioritize exec shell and system tray; then persisted refresh/config and manage actions.
- Attach `app` binary to each release; keep screenshot size bounded.
