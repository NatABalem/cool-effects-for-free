# portal

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y
   - `escala` = ALTO_CARA × 0.003, redondeado a 3 decimales; mínimo 0.6.
     (Calibrado con la toma original: cara de 330 px → escala 1.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y,"escala":ESCALA}' -o "$P/out.mp4"
   ```

5. **Mirar el resultado.** Sacar cuadros a los 1,5 / 2,5 / 4,5 / 7 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar: los anillos están centrados en la cara y el anillo más chico NO cruza ojos, nariz ni boca.
   A los 7 s tiene que haber otra vez anillos (3, más chicos, girando suave) alrededor de la cara: el efecto ocupa los 8 s
   (se abre, la cámara lo atraviesa con un destello a los ~5,6 s y del otro lado el portal vuelve a armarse).
   Si el anillo más chico cruza la cara (a los 2,5 s o a los 7 s), renderizar otra vez (paso 4) con una `escala` mayor, por ejemplo 0.2 más.

