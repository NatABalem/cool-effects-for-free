# rompe-el-marco

Recorte: sí

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `marcoX` = CARA_X + 10 (centro horizontal del marco)
   - `marcoArriba` = CARA_Y − 100 (borde de arriba del marco: cruza la frente, así al romperse la cabeza queda AFUERA del marco)
   El marco mide siempre 860 × 1100 px; el efecto lo mantiene adentro del cuadro solo.
   (Calibrado con la toma original: cara en 530, 500 → marcoX 540, marcoArriba 400, igual que el efecto 10.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"marcoX":MX,"marcoArriba":MA}' -o "$P/out.mp4"
   ```
   Avisos esperables de `check` (la toma original da los mismos): en «Layout», `container_overflow #rm-stage` (la sacudida y el acercamiento
   del marco); `audio_none`.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,3 / 1,4 / 1,8 / 2,2 / 3,5 / 5,5 / 7,5 s:
   `ffmpeg -v error -y -ss 1.8 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-1.8s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Entre 0,6 y 1,6 s el video se encoge adentro del marco, centrado en la persona.
   - A los 1,75 s el borde de arriba se rompe (pedazos y destello) y desde ahí la cabeza entera se ve POR ENCIMA del marco
     (el pelo sale del marco; nada de la cara queda tapado por el borde).
   - El borde solo cruza la cara en el instante anterior al golpe (1,2–1,75 s): eso es la transición, está bien.
   Si al romperse el borde queda sobre los ojos o la boca, renderizar otra vez (paso 4) con `marcoArriba` 60 más.
   Si la cabeza casi no sale del marco (la frente ya está adentro), con `marcoArriba` 60 menos… pero nunca más arriba que el tope del pelo.
