# grid

Recorte: no

La persona es una baldosa en una pared de videos (las baldosas chicas salen de la misma toma: `extra.sh` arma
`assets/tile.mp4` solo, al preparar). La cámara recorre la pared ~3 s, entra despacio en su baldosa hasta pantalla
completa, se acerca un poco a la cara y al final sale de la baldosa y vuelve a la pared. La baldosa es la toma entera
achicada, así que entra bien con cualquier toma vertical; lo único a medir es la cara, para el acercamiento.

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original (av1): 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y
   - `acercar` = 1.15. Si ALTO_CARA pasa de 450 px (cara muy grande en cuadro), usar 1.05.
   (Calibrado con la toma original: 530, 500, 330 → acercar 1.15.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y,"acercar":ACERCAR}' -o "$P/out.mp4"
   ```
   Avisos esperables en `check` (la toma original da los mismos): en Lint `duplicate_media_discovery_risk` (las 62
   baldosas usan el mismo video, a propósito) y en Layout muchos avisos de baldosas fuera del cuadro (la pared es más
   grande que la pantalla, a propósito). Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1 / 2,5 / 4 / 5,5 / 6,2 / 7,9 s:
   `ffmpeg -v error -y -ss 5.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-5.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - 1 y 2,5 s: pared de baldosas llenando la pantalla, inclinada; a los 2,5 s la baldosa del centro con borde menta.
   - 4 s: la baldosa de la persona agrandándose en el centro, con las vecinas alejándose.
   - 5,5 y 6,2 s: pantalla completa; a los 6,2 s acercada a la cara, con la cabeza entera adentro (pelo y mentón visibles).
     Si la cabeza queda cortada, renderizar otra vez (paso 4) con `acercar` 0.1 menos.
   - 7,9 s: de vuelta en la pared, la baldosa del centro otra vez con borde menta.
