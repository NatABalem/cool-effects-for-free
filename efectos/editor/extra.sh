#!/bin/bash
# editor: saca 10 miniaturas (90x160) de assets/toma.mp4 para la pista «Video» de la línea de tiempo.
# Recibe la carpeta del proyecto como $1 (lo corre preparar.sh solo).
set -e
P="$1"; mkdir -p "$P/assets/thumbs"
for i in 0 1 2 3 4 5 6 7 8 9; do
  T=$(python3 -c "print($i*0.8)")
  ffmpeg -v error -y -ss "$T" -i "$P/assets/toma.mp4" -frames:v 1 -vf scale=90:160 -q:v 4 "$P/assets/thumbs/t$i.jpg"
done
echo "Miniaturas: $P/assets/thumbs/t0..t9.jpg"
