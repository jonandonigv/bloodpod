# Public Launch Checks

Automated checks for `feature/launch-prep`. CI workflows ignored.

## 1. Secrets scan

Scope: tracked + untracked source/docs/config, excluding `.git` and binary `app` (and `.blood/` store caches).

Commands:
```
grep -rniE 'token|secret|password|api_key|private_key|passwd|credential' --exclude-dir=.git --exclude-dir=.blood --exclude-dir=target .
grep -rniE '(AKIA...|ghp_...|sk-...|-----BEGIN ... PRIVATE KEY-----|password\s*[:=]...)' --exclude-dir=.git --exclude-dir=.blood --exclude-dir=target .
```

Findings: no secret-like literals. Matches were benign identifiers/field names (`ui.tokens`, `refresh_token` field, "secrets" docs topic). False positives: `package.lock` `ui.tokens` module name; `update.blood`/`model.blood` `refresh_token` counter field; `docs/research/features.md` Podman "secrets" feature mention.

## 2. TODO/FIXME/HACK/XXX scan

Scope: `*.blood` and `docs/` (excluding `.blood/` store caches).

Command:
```
grep -rniE 'TODO|FIXME|HACK|XXX' --include='*.blood' . | grep -v '/.blood/'
grep -rniE 'TODO|FIXME|HACK|XXX' docs/
```

Findings: none in project source/docs. (Matches inside `.blood/` caches are test data strings, not actionable.)

## 3. Tracked binary/large file check

Commands:
```
git ls-files | xargs du -h | sort -rh | head
git ls-files | xargs file
```

Findings: no tracked files over 1MB; largest tracked file 16K. All tracked files are text. `.gitignore` covers `.blood/`, `app`, `target/`. Verified.

## Result

All automated public-launch checks pass; no source changes required. Report only.