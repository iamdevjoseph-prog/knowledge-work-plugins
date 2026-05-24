#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Validate all JSON files in the repo
echo "Validating JSON files..."
find "$CLAUDE_PROJECT_DIR" -name "*.json" ! -path "*/.git/*" | while read -r f; do
  python3 -c "import json,sys; json.load(open(sys.argv[1]))" "$f" || { echo "Invalid JSON: $f"; exit 1; }
done
echo "All JSON files valid."
