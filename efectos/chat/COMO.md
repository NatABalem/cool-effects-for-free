# chat

Recorte: no

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original (av1): CARA_Y 500, ALTO_CARA 330.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `mensaje1` = lo que escribe la persona; `mensaje2` y `mensaje3` = las dos respuestas de Claude.
     Textos en MAYÚSCULAS, cortos (hasta ~45 letras). UNA palabra entre asteriscos (`*GUION*`) sale en negrita rosada.
   - `tarjetasY` = CARA_Y + ALTO_CARA × 1.64, redondeado (borde de arriba de las tarjetas: queda debajo del mentón).
   (Calibrado con la toma original: 500, 330 → tarjetasY 1040.)
   Probado en la toma de la cocina: 565, 265 → tarjetasY 1000.
   Las tarjetas van siempre centradas (x 160..920). Si una tarjeta larga se saldría por abajo, el efecto la sube sola.

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"mensaje1":"...","mensaje2":"...","mensaje3":"...","tarjetasY":Y}' -o "$P/out.mp4"
   ```
   Avisos esperables (la toma original da los mismos): `container_overflow #e19-fx` (el barrido de luz sale del
   cuadro a propósito), `outside_safe_zone` de las tarjetas (borde derecho de TikTok), avisos de contraste mientras
   la tarjeta está borrosa/transparente, `first_frame_empty` y `line_unread`.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1,6 / 3,4 / 4,4 / 5,7 / 6,6 s:
   `ffmpeg -v error -y -ss 3.4 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3.4s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Cada tarjeta, quieta, queda DEBAJO del mentón: no tapa ojos, nariz ni boca.
     (Solo en el instante en que vuela hacia la cámara, ~0,5 s, puede pasar por encima: es la transición.)
   - El texto entra entero en la tarjeta y la palabra entre asteriscos sale rosada.
   Si una tarjeta quieta toca el mentón, renderizar otra vez (paso 4) con `tarjetasY` 60 px más.
