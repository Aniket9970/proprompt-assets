#!/usr/bin/env bash
set -euo pipefail

SLUG="${1:?Usage: bash add-project.sh <project-slug> <source-assets-dir>}"
SRC_DIR="${2:?Usage: bash add-project.sh <project-slug> <source-assets-dir>}"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="$REPO_DIR/projects/$SLUG"

mkdir -p "$DEST_DIR"
cp -R "$SRC_DIR"/. "$DEST_DIR"/
find "$DEST_DIR" -name ".DS_Store" -delete

cd "$REPO_DIR"
git add "projects/$SLUG"
if ! git diff --cached --quiet; then
  git commit -m "Add prompt assets for $SLUG"
  git push origin main
fi

ZIP_TMP="/tmp/${SLUG}-assets.zip"
rm -f "$ZIP_TMP"
(cd "$DEST_DIR" && zip -q -r "$ZIP_TMP" .)
TAG="${SLUG}-v1.0.0"
gh release create "$TAG" "$ZIP_TMP" \
  --repo Aniket9970/proprompt-assets \
  --title "$SLUG Assets v1.0.0" \
  --notes "Asset bundle for $SLUG" \
  || gh release upload "$TAG" "$ZIP_TMP" --repo Aniket9970/proprompt-assets --clobber
rm -f "$ZIP_TMP"

echo ""
echo "=== LIVE JSDELIVR CDN URLS (CORS-Enabled, Direct Browser/Three.js Ready) ==="
(cd "$DEST_DIR" && find . -type f | sort | sed "s|^\./|https://cdn.jsdelivr.net/gh/Aniket9970/proprompt-assets@main/projects/$SLUG/|")
echo ""
echo "=== LIVE RELEASE ZIP URL ==="
echo "https://github.com/Aniket9970/proprompt-assets/releases/download/$TAG/${SLUG}-assets.zip"
