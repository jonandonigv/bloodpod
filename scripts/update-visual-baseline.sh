#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")/.." || exit 1
BLOODPOD_UPDATE_VISUAL_BASELINE=1 blood test view_tests.blood -k "visual regression baselines"
