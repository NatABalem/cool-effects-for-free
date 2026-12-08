# vidrio-roto

Recorte: no (`extra.sh` saca solo `assets/cuadro-impacto.png`, el cuadro de los 2,6 s que se rompe en pedazos)

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500, 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y
   - `caraRadio` = ALTO_CARA × 0.6, redondeado  (zona de la cara donde NO se dibujan grietas)
   - `golpeX` = CARA_X + 10  (punto del golpe: en el pecho, nunca en la cara)
   - `golpeY` = CARA_Y + ALTO_CARA × 1.2, redondeado
   Si el golpe cae cerca de la cara, el efecto lo baja solo al pecho.
   (Calibrado con la toma original: 530, 500, 330 → golpe 540, 896; caraRadio 198.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"golpeX":GX,"golpeY":GY,"caraX":CX,"caraY":CY,"caraRadio":CR}' -o "$P/out.mp4"
   ```
   Con la toma original y con la de la cocina, `check` pasa limpio (solo el aviso informativo «audio_none»: el clip no tiene sonido, es a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1,4 / 1,7 / 2,4 / 2,8 / 3,1 / 3,5 / 5 s, por ejemplo:
   `ffmpeg -v error -y -ss 2.4 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.4s.jpg"` y mirarlos. Controlar:
   - 1,3 s: destello y sacudón en el PECHO; 1,4-2,6 s: telaraña de grietas blancas con borde oscuro bien visible, que sale del pecho.
   - La cara queda SIN grietas encima (zona limpia alrededor).
   - 2,6 s: la pantalla se rompe en pedazos GRANDES (con las grietas dibujadas) que vuelan y caen.
   - Desde ~3,1 s ningún pedazo ni grieta sobre la cara; a los 3,5 s ya no queda ningún pedazo y sigue la toma, un poco más cerca.
   Si alguna grieta toca los ojos o la boca, renderizar otra vez con `caraRadio` 40 más. Si el golpe no cae en el pecho, corregir `golpeY`.
