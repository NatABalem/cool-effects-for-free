#!/bin/bash
# cubo: arma assets/toma-larga.mp4 = toma de ida y de vuelta (16 s, 1080x1920).
# Tres caras del cubo empiezan en los segundos 2, 4 y 6 y duran 8 s: con la toma de 8 s se quedarían sin video.
# Uso (lo llama preparar.sh solo): extra.sh <carpeta-del-proyecto>
set -e
P="$1"
echo "Cubo: armando toma de ida y vuelta (menos de 1 min)..."
ffmpeg -v error -y -i "$P/assets/toma.mp4" \
  -filter_complex "[0:v]split[a][b];[b]reverse[r];[a][r]concat=n=2:v=1:a=0[o]" \
  -map "[o]" -c:v libx264 -crf 14 -g 30 -pix_fmt yuv420p -an "$P/assets/toma-larga.mp4"
echo "Toma larga: $P/assets/toma-larga.mp4 ($(ffprobe -v error -show_entries format=duration -of csv=p=0 "$P/assets/toma-larga.mp4") s)"
