#!/bin/bash
# grid: arma assets/tile.mp4 (las baldosas chicas de la pared) a partir de la toma ya preparada.
# 270x480, la toma de 8 s ida y vuelta (16 s), así cada baldosa puede empezar en un momento distinto sin quedarse sin video.
set -e
P="$1"
ffmpeg -v error -y -i "$P/assets/toma.mp4" -filter_complex "[0:v]scale=270:480,split[a][b];[b]reverse[r];[a][r]concat=n=2:v=1[v]" -map "[v]" -an -c:v libx264 -crf 18 -g 30 -pix_fmt yuv420p "$P/assets/tile.mp4"
echo "Baldosas preparadas: $P/assets/tile.mp4"
