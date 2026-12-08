# laptop

Recorte: no
Paso propio: sí, `extra.sh` (lo corre preparar.sh solo). Saca los 240 cuadros enteros de la toma a `assets/pantalla/f001.jpg … f240.jpg`:
son la textura de la pantalla de la MacBook 3D. Controlar que el log de preparar diga «Cuadros para la pantalla: 240».

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 500.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraY` = CARA_Y
   En la pantalla apaisada de la laptop entra una franja de 1080 × 675 px de la toma, de `caraY − 380` a `caraY + 295`
   (el efecto la mantiene adentro de la toma solo). La cara queda un poco abajo del centro de la pantalla, con lugar para el pelo.
   La franja usa todo el ancho de la toma: no hace falta medir X.
   (Calibrado con la toma original: cara en y=500 → franja de 120 a 795, igual que el efecto 09.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraY":CARA_Y}' -o "$P/out.mp4"
   ```
   Avisos esperables de `check` (la toma original da los mismos): en «Layout», `canvas_content_at_edge #pp-theater` (la escena 3D ocupa todo el cuadro)
   y `container_overflow #pp-full` (el video que se achica hacia la laptop). En «Audio», `audio_none`.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».
   Necesita internet al renderizar (three.js y el decodificador Draco se cargan de la web, como en el bloque original).

5. **Mirar el resultado.** Sacar cuadros a los 0,3 / 1,2 / 1,6 / 2,5 / 4 / 5,5 / 7,5 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Entre 0,6 y 1,8 s el video se achica a una franja apaisada y cae justo sobre la pantalla de la laptop.
   - Desde los 2 s la laptop entera se ve con la persona ADENTRO de la pantalla, con la cara completa (pelo y mentón adentro).
   - La pantalla se mueve: es el video, no una foto quieta (comparar la boca entre dos cuadros).
   Si la cabeza queda cortada arriba, renderizar otra vez (paso 4) con `caraY` 60 menos (la franja sube); si queda cortado el mentón, con `caraY` 60 más (la franja baja).
