#!/usr/bin/env bash
set -u

cd "$(dirname "$0")/.." || exit 1
work=$(mktemp -d) || exit 1
cleanup() { rm -rf "$work"; }
trap cleanup EXIT

failed=0
run_step() {
  name=$1
  shift
  log="$work/${name// /_}.log"
  if "$@" >"$log" 2>&1; then
    printf '  %-12s ok\n' "$name"
  else
    printf '  %-12s FAILED\n' "$name"
    cat "$log"
    failed=1
  fi
}

printf 'bloodpod verification\n'
run_step "blood check" blood check
run_step "blood lint" blood lint
run_step "blood test" blood test
run_step "blood build" blood build

if [ "$failed" -eq 0 ]; then
  printf 'summary: all checks passed\n'
else
  printf 'summary: verification failed\n'
fi
exit "$failed"
