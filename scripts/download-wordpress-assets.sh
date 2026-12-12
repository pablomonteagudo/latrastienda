#!/usr/bin/env bash
# Descarga a static/ las imágenes y archivos de WordPress que aún no estén en el repositorio.
set -euo pipefail
cd "$(dirname "$0")/.."
missing=0
while IFS=$'\t' read -r url path; do
  [ -z "$url" ] && continue
  dest="static${path}"
  [ -f "$dest" ] && continue
  mkdir -p "$(dirname "$dest")"
  if curl -fsSL --retry 3 -o "$dest" "$url"; then
    echo "Descargado: $path"
  else
    echo "::warning::No se pudo descargar $url"; rm -f "$dest"; missing=$((missing+1))
  fi
done < scripts/wordpress-assets.tsv
echo "Archivos sin descargar: $missing"
