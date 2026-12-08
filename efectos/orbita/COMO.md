# orbita

Recorte: sí

2. **Medir la cabeza.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CABEZA_X`: centro de la cabeza, de izquierda a derecha.
   - `TOPE_PELO`: el punto más alto del pelo.
   - `NACIMIENTO_PELO`: donde empieza la frente.
   - `ANCHO_CABEZA`: de un borde del pelo al otro, a la altura de los ojos.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cabeza visible, PARAR y avisar.
   Referencia de la toma original: 527, 175, 265, 305.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `texto` = el texto en MAYÚSCULAS
   - `cabezaX` = CABEZA_X
   - `anilloY` = (TOPE_PELO + NACIMIENTO_PELO) / 2
   - `radio` = ANCHO_CABEZA × 1.18, redondeado
   - `letra` = ANCHO_CABEZA × 0.275, redondeado (si el texto es largo, el efecto achica la letra solo)
   (Calibrado con la toma original: 527, 175, 265, 305 → anilloY 220, radio 360, letra 84.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"texto":"TEXTO","cabezaX":X,"anilloY":Y,"radio":R,"letra":L}' -o "$P/out.mp4"
   ```
   El control marca avisos de «texto detrás de la persona» y de contraste. Son esperables: el texto pasa por detrás de la cabeza a propósito, y la toma original da los mismos avisos.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1 / 3 / 5 / 7 s, por ejemplo:
   `ffmpeg -v error -y -ss 3 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3s.jpg"`
   Mirarlos y controlar:
   - El anillo gira a la altura de la frente o del pelo, centrado en la cabeza.
   - Las letras NO tapan ojos, nariz ni boca.
   - Del lado de atrás, el texto pasa por DETRÁS de la cabeza: se ve cortado por el pelo.

   Si tapa los ojos, renderizar otra vez (paso 4) con `anilloY` 40 px menos.
   Si el anillo queda chico o grande para la cabeza, corregir `radio` y `letra`.

