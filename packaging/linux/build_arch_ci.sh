#!/bin/bash
# The Arch package (Omarchy) for the machine this runs on, x86_64 or aarch64, with the local AI's runner, into out/.
# Run inside an up-to-date Arch Linux or Arch Linux ARM with the build tools installed (.github/workflows/desktop-build.yml lists them):
#   bash packaging/linux/build_arch_ci.sh
# Packs come from the published manifest on downloads.lastbook.org, the same one setup reads online.
set -euo pipefail
ROOT="$(dirname "$(dirname "$(dirname "$(realpath "$0")")")")"
cd "$ROOT"
mkdir -p derived/release out
curl -fsS --proto '=https' -o derived/release/manifest-v1.json https://downloads.lastbook.org/manifest-v1.json
bash packaging/llm/build_llm_linux.sh
PKG=arch bash packaging/linux/build_app_linux.sh
PKGFILE="$(readlink -f derived/app-build/linux/latest.arch)"
cp "$PKGFILE" out/
( cd out && sha256sum "$(basename "$PKGFILE")" | tee SHA256SUMS.txt )
