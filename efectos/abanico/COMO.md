# abanico

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530.

3. **Calcular la variable** (formato HyperFrames, declarada en `plantilla/index.html` → `data-composition-variables`):
   - `encuadreX` = (CARA_X − 432) × 0.463, redondeado, entre 0 y 100.
     Es qué parte de la toma entra en la pantalla del celular (0 = borde izquierdo, 50 = centro, 100 = borde derecho):
     así la cara queda en el medio del celular. La altura no se elige: la toma entra justa de alto.
   (Calibrado con la toma original: 530 → 45. El efecto ya hecho usaba 50, que es el default: 6 px de diferencia, no se nota.)

4. **Controlar y renderizar** pasando la variable:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"encuadreX":ENCUADRE}' -o "$P/out.mp4"
   ```
   Con la toma original y con la de la cocina, `check` pasa limpio (solo el aviso informativo «audio_none»: el clip no tiene sonido, es a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,5 / 1,5 / 2,4 / 3,5 / 6 s, por ejemplo:
   `ffmpeg -v error -y -ss 3.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3.5s.jpg"` y mirarlos. Controlar:
   - Al principio la toma ocupa toda la pantalla y la cara se ve entera.
   - Desde 2 s la cara queda en el MEDIO de la pantalla del celular del centro, y detrás se abren 4 celulares (menta, rosado, crema, rosado).
   - La isla negra de arriba del celular NO tapa la cabeza.
   Si la cara queda corrida, renderizar otra vez con `encuadreX` 10 más (si está a la izquierda) o 10 menos (si está a la derecha).
