# vertigo

Recorte: sí (además `extra.sh` arma solo `assets/fondo-hueco.webm`, la habitación con el hueco de la persona, desde la toma + el recorte; sin volver a correr el modelo)

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una persona visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `fugaX` = CARA_X + 10  (hacia dónde se aleja la habitación y de dónde salen las líneas)
   - `fugaY` = CARA_Y + 460
   - `corteY` = CARA_Y + ALTO_CARA × 1.97, redondeado  (dónde la persona empieza a desvanecerse hacia abajo)
   - `corteLargo` = ALTO_CARA × 1.1, redondeado  (largo del desvanecido)
   (Calibrado con la toma original: 530, 500, 330 → fugaX 540, fugaY 960, corteY 1152, corteLargo 365.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"fugaX":FX,"fugaY":FY,"corteY":CY,"corteLargo":CL}' -o "$P/out.mp4"
   ```
   Con la toma original y con la de la cocina, `check` pasa limpio (solo el aviso informativo «audio_none»: el clip no tiene sonido, es a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,5 / 1,5 / 3 / 4,5 / 6 / 7,8 s, por ejemplo:
   `ffmpeg -v error -y -ss 3 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3s.jpg"` y mirarlos. Controlar:
   - Hasta 0,8 s la toma se ve normal, sin borde oscuro alrededor de brazos o manos.
   - Desde 1 s la persona queda QUIETA y del mismo tamaño, y la habitación se achica detrás, centrada en ella, con los marcos menta / rosado claro.
   - La cara se ve siempre entera; abajo la persona se desvanece suave (no un corte en seco).
   Si el desvanecido corta el pecho, renderizar otra vez con `corteY` 100 px más. Si quedan piernas o mesa flotando sin desvanecer, `corteY` 100 px menos.
