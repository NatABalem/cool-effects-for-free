# zoom-infinito

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`).
   El cuadrito mide 270 × 480 px (1/4 de la pantalla); las variables son su esquina de arriba a la izquierda:
   - `cuadroX` = 730 si CARA_X ≤ 600 (cara a la izquierda o al centro: cuadrito a la derecha);
     80 si CARA_X > 600 (cara a la derecha: cuadrito a la izquierda).
   - `cuadroY` = CARA_Y + ALTO_CARA × 1.273, redondeado; máximo 1400 (que no se salga por abajo).
   (Calibrado con la toma original: 530, 500, 330 → cuadroX 730, cuadroY 920.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"cuadroX":CX,"cuadroY":CY}' -o "$P/out.mp4"
   ```
   Aviso esperable de `check`: «duplicate_media_discovery_risk» (los 5 niveles usan la misma toma a propósito; el
   original da lo mismo). «audio_none» es informativo: el efecto no tiene sonido.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,5 / 1,3 / 2 / 3,2 / 5 / 7,8 s:
   `ffmpeg -v error -y -ss 1.3 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-1.3s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Con la cámara quieta (0,5 / 2 / 5 / 7,8 s) el cuadrito con marco blanco NO toca la cara: está debajo del mentón,
     al costado del cuerpo.
   - Adentro del cuadrito se ve la misma toma, y adentro otro cuadrito más chico.
   - Durante el zoom (1,3 / 3,2 s) la cámara entra al cuadrito; ahí la cara puede quedar fuera de cuadro un instante
     (es la transición).
   Si el cuadrito toca la cara, renderizar otra vez (paso 4) con `cuadroY` 80 px más.
