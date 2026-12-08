#!/bin/bash
# Paso propio del efecto «laptop»: saca los 240 cuadros ENTEROS de la toma (1080x1920) como textura de la pantalla.
# La franja apaisada que entra en la pantalla se elige en index.html con la variable caraY (no hace falta rehacer esto).
# Uso (lo corre preparar.sh solo): extra.sh <carpeta-del-proyecto>
set -e
P="$1"
mkdir -p "$P/assets/pantalla"
ffmpeg -v error -y -i "$P/assets/toma.mp4" -frames:v 240 -q:v 2 "$P/assets/pantalla/f%03d.jpg"
echo "Cuadros para la pantalla: $(ls "$P/assets/pantalla" | wc -l | tr -d ' ') en $P/assets/pantalla/"
