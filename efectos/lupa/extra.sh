#!/bin/bash
# lupa: arma assets/lupa.mp4, la copia de la toma que se ve AUMENTADA dentro del vidrio.
# Mas nitida (unsharp) y un poco mas clara, para que dentro de la lupa se vea definido y no oscuro.
set -e
P="$1"
ffmpeg -v error -y -i "$P/assets/toma.mp4" -an -vf "unsharp=7:7:1.1:5:5:0.0,eq=brightness=0.035:contrast=1.06:saturation=1.08" -c:v libx264 -crf 12 -g 30 -pix_fmt yuv420p "$P/assets/lupa.mp4"
echo "Copia nítida para la lupa: $P/assets/lupa.mp4"
