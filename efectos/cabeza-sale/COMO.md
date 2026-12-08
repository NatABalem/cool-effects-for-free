# cabeza-sale

Recorte: sí

2. **Medir la cabeza.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CABEZA_X`: centro de la cabeza, de izquierda a derecha.
   - `MENTON`: altura del mentón (punto más bajo de la cara).
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cabeza visible, PARAR y avisar.
   Referencia de la toma original (av1): CABEZA_X 527, MENTON 610.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `etiqueta` = texto de la etiqueta rosada que cuelga debajo del panel, en MAYÚSCULAS (si es largo, se ensancha sola).
   - `panelX` = CABEZA_X + 13 (centro del panel; queda entre 430 y 650)
   - `panelY` = MENTON + 100, redondeado (borde de ARRIBA del panel). El efecto sube a la persona 50 px después del
     golpe, así que el mentón queda ~50 px por encima del borde y la cabeza entera sale del panel.
   (Calibrado con la toma original: 527, 610 → panelX 540, panelY 710.)
   Probado en la toma de la cocina: 560, 690 → panelX 573, panelY 790.
   El panel mide siempre 860 × 580. Si `panelY` da más de 1250, el panel se saldría por abajo: PARAR y avisar
   (la persona está demasiado abajo en la toma para este efecto).

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"etiqueta":"TEXTO","panelX":X,"panelY":Y}' -o "$P/out.mp4"
   ```
   Avisos esperables (la toma original da los mismos): `escaped_container #e20-in` (el video de adentro del panel se
   dibuja en coordenadas de pantalla a propósito) y `outside_safe_zone` de la etiqueta.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,4 / 1,4 / 2,5 / 5,5 / 7,5 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Desde ~1,5 s la cabeza ENTERA (pelo, cara y mentón) está por ENCIMA del borde rosado del panel, sin cortes raros en el pelo.
   - El borde del panel cruza el cuello o los hombros, nunca la boca ni los ojos.
   - Las cintas menta están en las esquinas del panel y la etiqueta cuelga abajo, centrada, con el texto entero.
   Si el borde corta la cara, renderizar otra vez (paso 4) con `panelY` 60 px más. Si sobra mucho cuello, 40 px menos.
