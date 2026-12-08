# reflector

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `luzX` = CARA_X − 20  (dónde encuentra la cara el círculo de luz)
   - `luzY` = CARA_Y − 60  (un poco arriba del centro, para que entre el pelo)
   - `radio` = ALTO_CARA × 0.91, redondeado  (tamaño del círculo; al encontrarla se abre un 13 %)
   (Calibrado con la toma original: 530, 500, 330 → luzX 510, luzY 440, radio 300.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"luzX":LX,"luzY":LY,"radio":R}' -o "$P/out.mp4"
   ```
   Con la toma original y con la de la cocina, `check` pasa limpio (solo el aviso informativo «audio_none»: el clip no tiene sonido, es a propósito).
   La capa oscura y la viñeta están marcadas con `data-layout-allow-occlusion` (tapan el cuadro a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,5 / 1,5 / 2,4 / 3,3 / 4,5 / 7 s, por ejemplo:
   `ffmpeg -v error -y -ss 4.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-4.5s.jpg"` y mirarlos. Controlar:
   - Hasta 0,7 s la toma normal; después todo a oscuras y el círculo busca (abajo, izquierda, arriba a la derecha).
   - Desde ~4 s el círculo queda sobre la cara: la cara ENTERA adentro (frente, ojos, boca, mentón) y algo de pelo.
   Si el círculo corta el mentón, renderizar otra vez con `luzY` 30 más; si corta la frente, `luzY` 30 menos; si la cara no entra, `radio` 40 más.
