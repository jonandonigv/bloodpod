# Contributing

Thanks for contributing to bloodpod. Please read this before opening a PR.

## Workflow (gitflow)

- `main` — stable, release-ready. Merged from `develop` only.
- `develop` — integration branch. All feature work merges here via PR.
- `feature/*` — branch from `develop`, merge back to `develop` via PR.
- `hotfix/*` — branch from `main`, merge to both `main` and `develop`.

Tags on `main` mark releases. See `GITFLOW.md`.

## Build & test

```
blood check
blood build
blood test
```

Run `blood check && blood build && blood test` before committing; all must pass.

## Pull requests

- Branch from `develop` (or `main` for hotfixes); keep PRs focused and small.
- Title: `type(scope): subject` (e.g. `feat(containers): add restart action`).
- Body covers Why, What changed, Scope, Tradeoffs, Blast Radius, Verification.
- Open ready for review, never as draft.
- Ensure `blood check && blood build && blood test` passes; include results in the PR.
- Update `CHANGELOG.md` for user-visible changes.

## Issues

Report bugs and feature requests at https://github.com/jonandonigv/bloodpod/issues.
Include reproduction steps, expected vs. actual behavior, and environment (OS, Blood version, Podman version).
For security issues, please do not open a public issue; contact the maintainer directly.