# Gitflow

- `main`: stable, release-ready. Merged from `develop` only.
- `develop`: integration branch. All feature work merges here via PR.
- `feature/*`: branch from `develop`, merge back to `develop` via PR.
- `hotfix/*`: branch from `main`, merge to both `main` and `develop`.

Tags on `main` mark releases.
EOF