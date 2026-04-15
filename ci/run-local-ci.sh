#!/bin/sh
# Local CI script - mirrors .github/workflows/docker-smoke-test.yml
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FIXTURE="$(dirname "$0")/fixtures/sample.yaml"
WORK="$ROOT/work"

step() { printf '\n=== [%s] %s ===\n' "$1" "$2"; }

# --------------------------------------------------
# [1/4] Checkout - skip (already on local filesystem)
# --------------------------------------------------
step "1/4" "Checkout (local: skip)"
echo "Working directory: $ROOT"

# --------------------------------------------------
# [2/4] Docker image build
# --------------------------------------------------
step "2/4" "Docker image build"
docker build -t redoc-cli "$ROOT"

# --------------------------------------------------
# [3/4] Run HTML generation (smoke test)
# --------------------------------------------------
step "3/4" "Run HTML generation (smoke test)"
cp "$FIXTURE" "$WORK/sample.yaml"
docker run --rm \
    --mount "type=bind,source=$WORK,target=/work" \
    redoc-cli

# --------------------------------------------------
# [4/4] Verify generated HTML exists
# --------------------------------------------------
step "4/4" "Verify generated HTML exists"
if test -f "$WORK/sample.html"; then
    echo "OK: $WORK/sample.html"
else
    echo "FAIL: $WORK/sample.html not found"
    exit 1
fi

echo ""
echo "All steps passed."

