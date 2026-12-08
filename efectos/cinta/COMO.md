# cinta

Recorte: sí

2. **Medir el cuerpo.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `HOMBROS_Y`: altura de la parte de ARRIBA de los hombros (donde la línea del hombro se junta con el cuello/manga).
   - `HOMBRO_IZQ` y `HOMBRO_DER`: borde de afuera de cada hombro/manga, a la altura de las axilas.
   - `ANCHO_HOMBROS` = HOMBRO_DER − HOMBRO_IZQ.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no se ven los hombros, PARAR y avisar.
   Referencia de la toma original (av1): HOMBROS_Y 700, HOMBRO_IZQ 225, HOMBRO_DER 860 → ANCHO_HOMBROS 635.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `texto` = el texto de la cinta en MAYÚSCULAS (la palabra CLAUDE, si está, sale en #D97757). Se repite solo, con ✦ entre cada vuelta.
   - `cuerpoX` = (HOMBRO_IZQ + HOMBRO_DER) / 2, redondeado
   - `cintaY` = HOMBROS_Y + ANCHO_HOMBROS × 0.475, redondeado (altura del centro de la cinta: el pecho)
   - `ancho` = ANCHO_HOMBROS × 0.693, redondeado (medio ancho de la cinta; el alto de la elipse se ajusta solo)
   (Calibrado con la toma original: 700, 225, 860 → cuerpoX 540 (542), cintaY 1000, ancho 440.)
   Probado en la toma de la cocina: 740, 222, 822 → cuerpoX 522, cintaY 1025, ancho 416.

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"texto":"TEXTO","cuerpoX":X,"cintaY":Y,"ancho":A}' -o "$P/out.mp4"
   ```
   Avisos esperables (la toma original da los mismos): `container_overflow` de los dos grupos SVG (la cinta está girada
   −6°), `outside_safe_zone` del texto de la cinta y `line_unread` (el texto de la cinta es largo a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1 / 2,5 / 4,5 / 6,5 s, por ejemplo:
   `ffmpeg -v error -y -ss 4.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-4.5s.jpg"`
   Mirarlos y controlar:
   - La cinta rodea el TORSO (a la altura del pecho), centrada en el cuerpo; nunca toca la cara ni el mentón.
   - La mitad de atrás pasa por DETRÁS del cuerpo (se corta contra los brazos/remera) y la de adelante por DELANTE.
   - Los dos extremos de la cinta no se salen del cuadro (x entre 0 y 1080).
   Si la cinta toca el mentón, renderizar otra vez (paso 4) con `cintaY` 60 px más.
   Si queda floja o se pega al cuerpo, corregir `ancho` (± 40 px).
