#!/usr/bin/env bash
# Copies the web game into the app's assets as a full HTML document,
# pointing three.js at the bundled copy so the 3D cars work offline.
set -e
cd "$(dirname "$0")"
SRC="${1:-../index.html}"
{ printf '<!doctype html>\n<html lang="en"><head><meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, user-scalable=no">\n'
  sed 's#https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js#three.min.js#' "$SRC"
  printf '\n</html>\n'; } > app/src/main/assets/index.html
[ -f app/src/main/assets/three.min.js ] || { echo "Missing app/src/main/assets/three.min.js (three@0.128.0 build/three.min.js)"; exit 1; }
echo "Synced $SRC -> app/src/main/assets/index.html"
