# ventanas

Recorte: sí

2. **Ubicar la cara.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`: centro de la cara, de izquierda a derecha (la nariz).
   - `CARA_Y`: centro de la cara, de arriba abajo (entre los ojos y la boca).
   Si la persona se mueve entre los 3 cuadros, usar el promedio. Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original: 530, 500.

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y. Desde ahí el efecto ubica las 3 ventanas (y las mantiene adentro del cuadro):
     - chat de Claude (DETRÁS de la persona): izquierda `caraX − 530`, arriba `caraY − 200`, 600 px de ancho
     - notificación (delante, sobre el pecho): izquierda `caraX − 200`, arriba `caraY + 250`, 600 px de ancho
     - terminal (delante, más abajo): izquierda `caraX − 450`, arriba `caraY + 450`, 700 px de ancho
   - Textos (si la persona no da otros, quedan los del efecto 12). La palabra clave va en MAYÚSCULAS, como en el original:
     - `pregunta` (globo rosado del chat) — «Armame el REEL con 4 efectos»
     - `respuesta` (respuesta de Claude) — «Dale, ya lo ARMO.»
     - `linea1` (terminal, va después del «$») — «claude render»
     - `linea2` (terminal) — «4 efectos · 1080×1920»
     - `linea3` (terminal en menta, va después del «✓») — «Render LISTO»
     - `notaTitulo` — «Reel LISTO» · `notaTexto` — «Exportado en 1080×1920»
     Textos cortos: el globo tiene unos 11 caracteres por renglón y la respuesta unos 8, la terminal unos 26.
     Prohibido «vos», «tú», «compu», «arrancar».
   (Calibrado con la toma original: cara en 530, 500. Letras más grandes que en el efecto 12 —chat 44 px, terminal 42 px,
   notificación 52/40 px— porque las del original eran chicas para celular.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y}' -o "$P/out.mp4"
   ```
   (sumar al JSON los textos que se cambien, por ejemplo `"pregunta":"Armame el GUION"`).
   Avisos esperables de `check`: en «Layout», `outside_safe_zone … TikTok (left edge)` (chat y terminal van a la izquierda a propósito,
   para no tapar la cara), `text_occluded #vf-ans` de 1-2 % (la punta de la respuesta roza el pelo) y `container_overflow #vf-back`
   (el flotado del chat); `audio_none`.
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,7 / 1,5 / 2,5 / 3,5 / 5 / 6,5 / 7,8 s:
   `ffmpeg -v error -y -ss 3.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Ninguna ventana tapa ojos, nariz ni boca. El chat pasa POR DETRÁS de la persona (la tapa el pelo o el hombro).
   - Se lee el texto del globo del chat entero (no queda escondido detrás de la cabeza).
   - Notificación y terminal quedan sobre el cuerpo, debajo del mentón, y no se salen del cuadro.
   Si la notificación toca el mentón, renderizar otra vez (paso 4) con `caraY` 60 más.
   Si el globo del chat queda tapado por la cabeza, con `caraX` 60 menos (todo se corre a la izquierda).
