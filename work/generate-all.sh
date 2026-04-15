#!/bin/sh
set -eux

WORK_DIR="/work"

# Collect YAML files under /work (recursive). Supports .yaml and .yml.
FILES="$(find "$WORK_DIR" -type f \( -name "*.yaml" -o -name "*.yml" \))"

if [ -z "$FILES" ]; then
  echo "No YAML files found under $WORK_DIR"
  exit 0
fi

printf '%s\n' "$FILES" | while IFS= read -r file; do
  [ -n "$file" ] || continue
  output="${file%.*}.html"
  echo "Generate: $file -> $output"
  redoc-cli bundle "$file" -o "$output"
done

echo "Done"

