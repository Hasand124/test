#!/usr/bin/env bash
set -euo pipefail
# Assemble the COMPLETE tree, including upstream device-specific binary files.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE_URL="https://github.com/Micloudtest/RI_IBY.git"
BASE_BRANCH="AERA"
OUT="${1:-${ROOT}/output}"
mkdir -p "$OUT/device/xiaomi"
if [ -e "$OUT/device/xiaomi/ruby/.git" ] || [ -f "$OUT/device/xiaomi/ruby/BoardConfig.mk" ]; then
  echo "Refusing to overwrite existing tree: $OUT/device/xiaomi/ruby" >&2
  exit 1
fi
git clone --depth=1 --branch "$BASE_BRANCH" "$BASE_URL" "$OUT/device/xiaomi/ruby"
# Remove two old Soong modules with unresolved 12.1-only dependencies.
rm -rf "$OUT/device/xiaomi/ruby/bootctrl" "$OUT/device/xiaomi/ruby/gpt-utils"
cp -a "$ROOT/device/xiaomi/ruby/." "$OUT/device/xiaomi/fog/"
# Root-level GitHub Actions and scripts go in the device-tree repo root.
cp -a "$ROOT/.github" "$OUT/device/xiaomi/ruby/"
cp -a "$ROOT/scripts" "$OUT/device/xiaomi/ruby/"
cp "$ROOT/.gitignore" "$OUT/device/xiaomi/ruby/.gitignore"
cp "$ROOT/README.md" "$OUT/device/xiaomi/ruby/README.md"
cat <<MSG
COMPLETE DEVICE TREE READY:
  $OUT/device/xiaomi/ruby
Includes original recovery/root proprietary files plus AERA configuration.
Next: cd $OUT/device/xiaomi/ruby; git status; git add -A; git commit ...; git push ...
MSG
