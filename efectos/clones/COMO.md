# clones

Recorte: sí

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.
   (preparar.sh corre solo `extra.sh`, que arma `assets/recorte-largo.webm`: el recorte de ida y vuelta, 16 s.)

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y, `altoCara` = ALTO_CARA (tal cual, sin cuentas).
   El efecto calcula solo:
   - dónde caen las copias: a 1 y a 1,42 altos de cara a cada lado de la cara, y 0,12 / 0,18 altos más abajo
     (copias al 62 % y al 50 % del tamaño);
   - dónde se desvanece el cuerpo de las copias: entre CARA_Y + 1,51 × ALTO_CARA y CARA_Y + 2,32 × ALTO_CARA.
   (Calibrado con la toma original: 530, 500, 330 → copias a ±330 y ±470 px, cuerpo que se apaga entre 998 y 1267 px.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y,"altoCara":ALTO_CARA}' -o "$P/out.mp4"
   ```
   Avisos esperables de `check`: «duplicate_media_discovery_risk» (las 4 copias usan el mismo recorte a propósito; la
   toma original da el mismo aviso). Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,7 / 1,5 / 2,5 / 4 / 6 / 7,5 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Las 4 copias salen de atrás de la persona, 2 a cada lado, con la cabeza a la altura de la cabeza de la persona.
   - La persona queda SIEMPRE delante: ninguna copia le tapa la cara.
   - Las copias no se cortan contra el borde de la pantalla más de media cabeza.
   - El cuerpo de las copias se desvanece hacia abajo (no se ve un corte duro).
   Si las copias de afuera se salen de la pantalla, renderizar otra vez (paso 4) con `altoCara` 40 px menos.
   Si quedan pegadas a la persona, con `altoCara` 40 px más.
