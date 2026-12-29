#!/usr/bin/env bash
# Runs every check required to merge. Used by CI and by the pre-push hook.

set -euo pipefail
cd "$(dirname "$0")/.."

dart format --output=none --set-exit-if-changed lib test example/lib \
  example/test example/integration_test
flutter analyze
flutter test
(cd example && flutter test)
