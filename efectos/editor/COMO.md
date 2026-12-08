# editor

Recorte: no

El efecto no depende de la cara: el video entra ENTERO en el visor del editor. `extra.sh` saca solo las 10 miniaturas
de la pista «Video» (`assets/thumbs/t0..t9.jpg`) de la toma; no hay que hacer nada a mano.

2. **Mirar la toma.** Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg`.
   No hay nada que medir. Solo confirmar que la persona se ve (si la toma está negra o vacía, PARAR y avisar).

3. **Calcular las variables** (formato HyperFrames, declaradas en `plantilla/index.html` → `data-composition-variables`):
   - `titulo` = título del proyecto que se lee arriba del editor, en MAYÚSCULAS. La ÚLTIMA palabra sale en rosado
     #ffb9cb. Máximo ~22 letras para que no choque con los puntos y el «100%».
   (Toma original: «Reel de Natalie», que es el default; sin variables sale igual al efecto 17.)

4. **Controlar y renderizar** pasando las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{"titulo":"TÍTULO DEL PROYECTO"}' -o "$P/out.mp4"
   ```
   Avisos esperables (la toma original da los mismos): `container_overflow #pbr-world` (la cámara agranda el editor a
   propósito), `outside_safe_zone` de los textos de la barra y de la línea de tiempo, `canvas_overflow` en el primer
   segundo (el editor está agrandado ×1.8) y `first_frame_empty` (el editor tapa todo el cuadro, a propósito).
   Lo único que NO puede aparecer es un error en «Lint» o en «Runtime».

5. **Mirar el resultado.** Sacar cuadros a los 0,5 / 1,8 / 2,5 / 3,5 / 5 / 7,5 s:
   `ffmpeg -v error -y -ss 2.5 -i "$P/out.mp4" -frames:v 1 "$P/revision/final-2.5s.jpg"` (y así con cada uno) y mirarlos.
   Controlar:
   - A los 0,5 s el video llena el cuadro (como la toma sola).
   - Desde ~2,6 s se ve el editor entero: título arriba con la última palabra en rosado, video en el visor con borde
     rosado, miniaturas de ESTA toma en la pista «Video» y el cabezal avanzando.
   - El título no se corta ni choca con los puntos o el «100%». Si choca, acortar el `titulo` y renderizar otra vez.
