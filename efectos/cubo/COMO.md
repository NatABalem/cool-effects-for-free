# cubo

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.
   (preparar.sh corre solo `extra.sh`, que arma `assets/toma-larga.mp4`: la toma de ida y vuelta, 16 s, para las caras
   del cubo que muestran otro momento de la toma.)

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y (tal cual).
   - `altoCara` = ALTO_CARA; máximo 360 (si da más, usar 360).
   - `lado` = 760 (lado del cubo en pantalla; no hace falta cambiarlo).
   El efecto calcula solo el cuadrado de la toma que va en cada cara del cubo: lado = 3 × ALTO_CARA,
   centrado en CARA_X, desde CARA_Y − 1,2 × ALTO_CARA (entra la cabeza entera y el torso).
   (Calibrado con la toma original: 530, 500, 330 → cuadrado de 990 px desde x 35, y 104.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y,"altoCara":ALTO_CARA,"lado":760}' -o "$P/out.mp4"
   ```
   Avisos esperables de `check`: «duplicate_media_discovery_risk» (las caras del cubo usan la misma toma a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,3 / 1 / 2,4 / 3,1 / 4,2 / 5,3 / 7,8 s:
   `ffmpeg -v error -y -ss 3.1 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3.1s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - 0,3 y 7,8 s: la toma a pantalla completa.
   - 1 s: la toma se achica hasta un cuadrado; la cara de la persona está adentro y entera.
   - 2,4 / 4,2 / 5,3 s (cubo quieto): se ve un CUBO, no una tarjeta: la tapa rosada arriba y DOS caras de costado,
     una más oscura que la otra, con bordes claros y sombra en el piso.
   - 3,1 s (girando): dos caras a la vez, con perspectiva (el borde de adelante más alto que los de atrás).
   - En la cara del cubo que mira más de frente se ve la cara de la persona entera (no cortada por el borde del cuadrado).
   Si la cabeza queda cortada arriba, renderizar otra vez (paso 4) con `altoCara` 30 px más
   (agranda el cuadrado). Si la persona se ve muy chica en el cuadrado, con `altoCara` 30 px menos.
