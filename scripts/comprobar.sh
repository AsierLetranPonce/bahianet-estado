#!/usr/bin/env bash
set -euo pipefail

[ -s sitio/index.html ] || { echo "ERROR: falta sitio/index.html o esta vacio"; exit 1; }
[ -s sitio/estilos.css ] || { echo "ERROR: falta sitio/estilos.css o esta vacio"; exit 1; }
grep -q 'href="estilos.css"' sitio/index.html || { echo "ERROR: sitio/index.html no enlaza con estilos.css"; exit 1; }

echo "OK: comprobacion superada"
