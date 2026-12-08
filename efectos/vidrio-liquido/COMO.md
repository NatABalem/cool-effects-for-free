# vidrio-liquido

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`).
   La barra mide 760 × 150 px, centrada a lo ancho; `barraY` es su borde de arriba:
   - `barraY` = CARA_Y + ALTO_CARA × 2.212, redondeado.
     Tiene que quedar como mínimo en MENTÓN + 60, con MENTÓN = CARA_Y + ALTO_CARA / 2 (si da menos, usar ese mínimo),
     y como máximo en 1700.
   - `caida` = barraY − CARA_Y − ALTO_CARA × 0.33, redondeado; máximo 620, mínimo 150.
     (Es lo que cae la gota: así empieza debajo de la cara y no la cruza.)
   (Calibrado con la toma original: 500, 330 → barraY 1230, caida 620.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"barraY":BY,"caida":CAIDA}' -o "$P/out.mp4"
   ```
   Con la toma original `check` no da avisos (solo «audio_none», informativo: el efecto no tiene sonido).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,9 / 1,3 / 2,4 / 3,8 / 5 / 7,5 s:
   `ffmpeg -v error -y -ss 2.4 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.4s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - La gota (0,9 s) cae por debajo de la cara, sin pasar por ojos, nariz ni boca.
   - La barra de vidrio (desde 2,4 s) queda DEBAJO del mentón, con los 4 íconos adentro y la marca que pasa de uno a otro.
   - Se ve la toma borrosa a través del vidrio.
   Si la barra toca el mentón, renderizar otra vez (paso 4) con `barraY` 80 px más (y recalcular `caida`).
