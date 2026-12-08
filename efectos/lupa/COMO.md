# lupa

Recorte: no

Una lupa de vidrio (aro claro, brillo que cruza y mango) recorre la toma: laptop → manos → pecho u objeto → laptop.
Dentro del vidrio se ve NÍTIDO y AUMENTADO (`extra.sh` arma solo `assets/lupa.mp4`, una copia más nítida y un poco
más clara de la toma); el resto queda un poco oscurecido. La lupa NUNCA pasa por la cara: si un punto (o el camino entre
dos) queda a menos de `altoCara × 0.6 + radio` del centro de la cara, el efecto lo empuja hacia afuera solo.

2. **Medir.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
   Contando líneas desde la roja más cercana, anotar en píxeles:
   - `CARA_X`, `CARA_Y`: centro de la cara (la nariz; entre los ojos y la boca).
   - `ALTO_CARA`: del nacimiento del pelo al mentón.
   - `LAPTOP_X`, `LAPTOP_Y`: un punto CON DETALLE de la laptop (teclado, borde, logo). Si la laptop se ve de atrás
     (tapa lisa), elegir el borde de arriba de la tapa, donde se ve lo que hay detrás. Sin laptop: cualquier objeto de la mesa.
   - `MANOS_X`, `MANOS_Y`: donde están las manos la mayor parte del tiempo (promedio de los 3 cuadros).
   - `PECHO_X`, `PECHO_Y`: algo con detalle debajo del mentón (botones, collar, estampado). Si la ropa es lisa
     (una remera negra se ve como una mancha oscura dentro de la lupa), elegir otro objeto: una taza, un micrófono, un libro.
   Si no hay una cara visible, PARAR y avisar.
   Referencia de la toma original (av1): cara 530, 500, 330 · laptop 540, 1440 (borde de la tapa) · manos 750, 880 · pecho 530, 1080 (botones).

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `caraX` = CARA_X, `caraY` = CARA_Y, `altoCara` = ALTO_CARA
   - `laptopX/laptopY`, `manosX/manosY`, `pechoX/pechoY` = los puntos medidos, tal cual.
   - `radio` = 200 (180 si la persona ocupa menos de la mitad del ancho del cuadro).
   - `aumento` = 2 (mínimo 1.8; el efecto no baja de 1.8 aunque se pida menos).
   (Calibrado con la toma original: los valores de referencia de arriba, radio 200, aumento 2.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"caraX":CARA_X,"caraY":CARA_Y,"altoCara":ALTO_CARA,"laptopX":LX,"laptopY":LY,"manosX":MX,"manosY":MY,"pechoX":PX,"pechoY":PY,"radio":200,"aumento":2}' -o "$P/out.mp4"
   ```
   Avisos esperables en `check` (Layout): `escaped_container` y `container_overflow` de `#lu-mag` y `#lu-glint` dentro de
   `#lu-glass`: son la copia agrandada del video y el brillo, más grandes que el vidrio a propósito (el vidrio los recorta).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 1,5 / 3 / 5,5 / 7 s:
   `ffmpeg -v error -y -ss 3 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-3s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - Dentro del vidrio se ve NÍTIDO y más grande que afuera (teclas, anillo, botones, textura de la taza).
     Si dentro se ve una mancha lisa u oscura, cambiar ese punto por uno con más detalle y renderizar otra vez.
   - El aro blanco, el filo menta y el mango se ven; el resto de la toma un poco más oscuro.
   - La lupa NO tapa ojos, nariz ni boca en ningún cuadro. Si los roza, renderizar otra vez con `altoCara` 40 px más.
