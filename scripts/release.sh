#!/usr/bin/env bash
# Compiles the story and writes the release, as the Release button in Inform does.
# It needs Inform.app (build 6M62) in /Applications.
# Run: scripts/release.sh
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
app="/Applications/Inform.app/Contents"
project="The Warden of Orun.inform"
release="The Warden of Orun.materials/Release"

cd "$root"
"$app/MacOS/6M62/ni" -internal "$app/Resources/Internal" -project "$project" -format=ulx -release 2>&1 \
  | grep "Translation succeeded" || { echo "Inform 7 failed. See $project/Build/Problems.html"; exit 1; }

(cd "$project/Build" && "$app/MacOS/inform6" -kE2~S~DwG \
  "+include_path=$app/Resources/Library/6.11,.,../Source" auto.inf output.ulx | tail -2)

"$app/MacOS/cBlorb" -osx "$project/Release.blurb" "$project/Build/output.gblorb" | grep -E "Completed|rror"
cp "$project/Build/output.gblorb" "$release/The Warden of Orun.gblorb"
echo "Release written to $release"
