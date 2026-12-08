#!/bin/bash
# vertigo: arma assets/fondo-hueco.webm = la toma con el lugar de la persona transparente
# (alfa invertido de assets/recorte.webm, con el hueco 4 px más chico para que no quede un borde oscuro
# alrededor de la persona sobre fondos claros). Solo ffmpeg, sin volver a correr el modelo.
# Uso (lo corre preparar.sh solo): extra.sh <carpeta-proyecto>
set -e
P="$1"
[ -f "$P/assets/recorte.webm" ] || { echo "VERTIGO NECESITA EL RECORTE: correr preparar.sh con 'recorte' al final."; exit 4; }
ffmpeg -v error -y -i "$P/assets/toma.mp4" -c:v libvpx-vp9 -i "$P/assets/recorte.webm" \
  -filter_complex "[1:v]format=yuva420p,alphaextract,negate,dilation,dilation,dilation,dilation[a];[0:v][a]alphamerge,format=yuva420p[v]" -map "[v]" \
  -c:v libvpx-vp9 -pix_fmt yuva420p -crf 18 -b:v 0 -auto-alt-ref 0 -row-mt 1 -metadata:s:v:0 alpha_mode=1 -an "$P/assets/fondo-hueco.webm"
echo "Fondo con hueco: $P/assets/fondo-hueco.webm"
