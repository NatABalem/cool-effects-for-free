#!/bin/bash
# Uso: preparar.sh <efecto> <video-de-entrada> <carpeta-proyecto> [recorte]
# 1) Copia efectos/<efecto>/plantilla/ al proyecto.
# 2) Deja la toma en 1080x1920, 30 fps, 8 s, sin audio -> assets/toma.mp4 (recorta al centro si no es vertical).
# 3) Si se pide "recorte": recorta a la persona del fondo -> assets/recorte.webm (modelo ya en la Mac; si no está, PARA).
# 4) Si existe efectos/<efecto>/extra.sh, lo corre con la carpeta del proyecto (pasos propios del efecto).
# 5) Saca 3 cuadros (1, 4, 7 s) con grilla: amarilla cada 100 px, ROJA en x=500/1000 e y=500/1000/1500 -> revision/cuadro-*.jpg
set -e
EF="$1"; IN="$2"; P="$3"; REC="$4"
SK="$(cd "$(dirname "$0")/.." && pwd)"
[ -d "$SK/efectos/$EF/plantilla" ] || { echo "NO EXISTE EL EFECTO: $EF (ver $SK/efectos/)"; exit 1; }
[ -f "$IN" ] || { echo "NO EXISTE EL VIDEO: $IN"; exit 1; }
mkdir -p "$P"; cp -R "$SK/efectos/$EF/plantilla/." "$P/"; mkdir -p "$P/assets" "$P/revision"
ffmpeg -v error -y -i "$IN" -t 8 -an -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -c:v libx264 -crf 12 -g 30 -pix_fmt yuv420p "$P/assets/toma.mp4"
echo "Toma preparada: $P/assets/toma.mp4 ($(ffprobe -v error -show_entries format=duration -of csv=p=0 "$P/assets/toma.mp4") s)"
if [ "$REC" = "recorte" ]; then
  INFO=$(cd "$P" && npx --yes hyperframes@0.10.23 remove-background --info 2>&1)
  echo "$INFO" | grep -q "Weights cached:    yes" || { echo "EL MODELO DE RECORTE NO ESTÁ EN LA MAC. PARAR: no bajarlo sin permiso."; exit 2; }
  echo "Recortando a la persona (1-3 min)..."
  (cd "$P" && npx --yes hyperframes@0.10.23 remove-background assets/toma.mp4 -o assets/recorte.webm --quality balanced 2>&1 | tail -1)
  [ -f "$P/assets/recorte.webm" ] || { echo "FALLÓ EL RECORTE"; exit 3; }
fi
[ -f "$SK/efectos/$EF/extra.sh" ] && bash "$SK/efectos/$EF/extra.sh" "$P"
GRID="drawgrid=w=100:h=100:t=2:c=yellow@0.6"
for v in 500 1000; do GRID="$GRID,drawbox=x=$((v-3)):y=0:w=6:h=1920:c=red@0.9:t=fill"; done
for h in 500 1000 1500; do GRID="$GRID,drawbox=x=0:y=$((h-3)):w=1080:h=6:c=red@0.9:t=fill"; done
for t in 1 4 7; do ffmpeg -v error -y -ss $t -i "$P/assets/toma.mp4" -frames:v 1 -vf "$GRID" "$P/revision/cuadro-${t}s.jpg"; done
echo "Cuadros con grilla: $P/revision/cuadro-1s.jpg, cuadro-4s.jpg, cuadro-7s.jpg"
