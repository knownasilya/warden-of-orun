#!/usr/bin/env bash
# Builds the web site into _site/.
# It takes the Inform release folder, removes the Quixe interpreter,
# and puts the player in its place as play.html.
# Run: scripts/build-site.sh [output directory]
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
release="$root/The Warden of Orun.materials/Release"
out="${1:-$root/_site}"

rm -rf "$out"
mkdir -p "$out"
cp -R "$release/." "$out/"
rm -rf "$out/interpreter" "$out/play.html"

cp -R "$root/player/src" "$root/player/vendor" "$root/player/app.css" "$out/"
cp "$root/player/index.html" "$out/play.html"
# An optional bundled model: player/models/model.gguf
if [ -d "$root/player/models" ]; then cp -R "$root/player/models" "$out/"; fi

# The Inform landing page names Quixe. Name the player instead.
sed -i.bak 's/using the Quixe interpreter/using the player on this site/' "$out/index.html"
rm -f "$out/index.html.bak"

echo "Site built in $out"
