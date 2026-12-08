#!/bin/bash
# clones: arma assets/recorte-largo.webm = recorte de ida y de vuelta (16 s, 720x1280, con transparencia).
# Las copias empiezan en los segundos 2, 4, 6 y 8 y duran 8 s: con la toma de 8 s se quedarían sin video.
# Uso (lo llama preparar.sh solo): extra.sh <carpeta-del-proyecto>
set -e
P="$1"
[ -f "$P/assets/recorte.webm" ] || { echo "CLONES NECESITA EL RECORTE: correr preparar.sh con «recorte»"; exit 4; }
echo "Clones: armando recorte de ida y vuelta (1-2 min)..."
ffmpeg -v error -y -c:v libvpx-vp9 -i "$P/assets/recorte.webm" \
  -filter_complex "[0:v]format=yuva420p,scale=720:1280,split[a][b];[b]reverse[r];[a][r]concat=n=2:v=1:a=0,format=yuva420p[o]" \
  -map "[o]" -c:v libvpx-vp9 -pix_fmt yuva420p -b:v 0 -crf 28 -deadline good -cpu-used 4 -row-mt 1 -auto-alt-ref 0 \
  "$P/assets/recorte-largo.webm"
echo "Recorte largo: $P/assets/recorte-largo.webm ($(ffprobe -v error -show_entries format=duration -of csv=p=0 "$P/assets/recorte-largo.webm") s)"
