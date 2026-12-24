# bloodpod

A small Podman manager built in Blood (desktop UI via `pkg/ui`).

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

## Status

v0.1.0 is a UX-verification release: it uses dummy container data (4 containers)
and does not yet shell out to the `podman` CLI. See `CHANGELOG.md` for details
and `docs/research/features.md` for the feature roadmap.
