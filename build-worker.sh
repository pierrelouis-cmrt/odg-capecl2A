#!/usr/bin/env bash
set -euo pipefail
python3 -B scripts/hash_static_assets.py
mkdir -p _site/scripts
cp -R assets pages styles index.html site.webmanifest *.png *.ico *.svg _site/
cp scripts/*.js _site/scripts/
printf 'Page introuvable' > _site/404.html
