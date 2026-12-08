#!/bin/bash
# vidrio-roto: saca el cuadro del instante de la rotura (2,6 s = cuadro 78 a 30 fps) -> assets/cuadro-impacto.png
# Los pedazos que vuelan son ese cuadro congelado, recortado en celdas.
# Uso (lo corre preparar.sh solo): extra.sh <carpeta-proyecto>
set -e
P="$1"
ffmpeg -v error -y -i "$P/assets/toma.mp4" -vf "select=eq(n\,78)" -vsync 0 -frames:v 1 "$P/assets/cuadro-impacto.png"
echo "Cuadro del golpe: $P/assets/cuadro-impacto.png"
