#!/usr/bin/env bash
# Build a flat zip: LICENSE and package.json at the archive root (not under leads-marketplace/).
# Many upload validators only check the zip root for a license file.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/leads-marketplace-upload.zip}"
cd "$ROOT"
rm -f "$OUT"
zip -r "$OUT" . \
  -x '*.DS_Store' \
  -x '*__MACOSX*' \
  -x 'node_modules/*' \
  -x 'server/.mock-storage/*' \
  -x '.env' \
  -x 'server/.env' \
  -x 'client/.env'
echo "Created: $OUT"
unzip -l "$OUT" | rg -i '^.*LICENSE$|^.*package\.json$' | head -6