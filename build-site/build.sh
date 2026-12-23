#!/usr/bin/env bash
# Collects the pages for build.kyleheddon.com into build-site/public/.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf public
mkdir -p public/quail-hutch
cp ../quail-coop/index.html public/quail-hutch/index.html
