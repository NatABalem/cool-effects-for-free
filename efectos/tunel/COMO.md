# tunel

Recorte: sí

2. **Medir la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   De la persona:
   - `personaX` = CARA_X, `personaY` = CARA_Y
   - `zoom` = 436 ÷ ALTO_CARA, redondeado a 2 decimales; mínimo 1.
     (El efecto acerca a la persona hasta que su cara mide 436 px y queda en x=527, y=660 del cuadro, como en el efecto 11.)
   Del túnel (las del bloque gallery-tunnel del catálogo; si la persona no pide otra cosa, NO se pasan y quedan como en el efecto 11):
   `speed` 2.2 (velocidad), `palette` «#ffb9cb,#33efe0,#fdfaf1,#f4f1ea,#ffb9cb,#33efe0», `grid` 2, `fill` 0.62, `fog` 14.25,
   `edgeColor` #F4F1EA, `edgeOpacity` 0.5, `backdrop` #141416, `images` vacío, `imageMix` 0.5.
   (Calibrado con la toma original: 530, 500, 330 → personaX 530, personaY 500, zoom 1.32.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"personaX":CARA_X,"personaY":CARA_Y,"zoom":Z}' -o "$P/out.mp4"
   ```
   Avisos esperables de `check`: en «Lint», el AVISO (no error) `composition_file_too_large` (el efecto va entero en un solo
   index.html a propósito: las variables no llegan a un efecto cargado desde `compositions/`); en «Layout», `canvas_content_at_edge #gt-canvas`
   (el túnel ocupa todo el cuadro); `audio_none`. Lo único que NO puede aparecer es un ERROR en «Lint» o en «Runtime».
   Necesita internet al renderizar (three.js se carga de la web, como en el bloque original).

5. **Mirar el resultado.** Sacar cuadros a los 0,3 / 1 / 1,8 / 2,5 / 4 / 5,5 / 7,5 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Entre 0,3 y 1,5 s la persona se acerca; el fondo original se abre en círculo desde detrás de la cabeza.
   - Desde los 2,5 s se ve el túnel de baldosas DETRÁS de la persona, con la cabeza entera adentro del cuadro (pelo y mentón) y centrada.
   - Abajo, un degradé oscuro tapa el corte del recorte.
   Si la cabeza queda cortada arriba o muy grande, renderizar otra vez (paso 4) con `zoom` 0.15 menos.
   Si quedan restos del fondo original alrededor de la persona después de los 3 s, controlar que `personaX/personaY` sean los de la cara.
