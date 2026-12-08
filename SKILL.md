---
name: cool-effects-for-free
description: 20 efectos de video (portal, órbita, lupa, cubo, clones, túnel, vidrio roto…) sobre cualquier video vertical de una persona hablando a cámara. Usar cuando pidan aplicar uno de estos efectos a un video, o escriban /cool-effects-for-free <efecto> <ruta-del-video>.
license: Apache-2.0
compatibility: Necesita una IA que pueda correr comandos en la computadora (Claude Code, Codex), con Node.js 22.19 o más y FFmpeg instalados. Necesita internet al renderizar (las plantillas cargan GSAP y three.js desde jsdelivr).
---

# Efectos de video — un efecto sobre cualquier toma

Cada efecto es UN archivo `efectos/<efecto>/plantilla/index.html` hecho con HyperFrames (HTML que se convierte en video),
con sus variables declaradas al formato HyperFrames (`data-composition-variables`) y leídas con `window.__hyperframes.getVariables()`.

`<carpeta-de-la-skill>` = la carpeta donde está este SKILL.md. Usar su ruta completa en todos los comandos.

## Qué recibe
- El efecto y la ruta del video. Opcional: un texto (para orbita, cinta, cabeza-sale, editor, chat, ventanas).
- Efectos: abanico, cabeza-sale, chat, cinta, clones, cubo, editor, grid, laptop, lupa, orbita, portal, reflector,
  rompe-el-marco, tunel, ventanas, vertigo, vidrio-liquido, vidrio-roto, zoom-infinito.
- Si falta el efecto o el video: mostrar la lista, pedir lo que falta y no seguir.

## Qué entrega
UN mp4 de 8 s, 1080×1920, sin audio. Si no dicen dónde, va en la misma carpeta del video de entrada, con el nombre
`<nombre-del-video>-<efecto>.mp4`. Si el video dura más de 8 s, se usan los primeros 8.

## Antes de empezar (una sola vez)
- Comprobar que existen `node --version` (22.19 o más) y `ffmpeg -version`. Si falta alguno, decirle a la persona cómo instalarlo y PARAR.
- HyperFrames se usa con `npx --yes hyperframes@0.10.23` (npx lo baja solo la primera vez).
- Los efectos con «Recorte: sí» separan a la persona del fondo con un modelo local de HyperFrames. La primera vez el
  modelo se descarga solo (avisarle a la persona antes). Necesita ~1,5 GB de memoria libre.

## Pasos
1. Leer `<carpeta-de-la-skill>/efectos/<efecto>/COMO.md`: dice si lleva recorte, qué medir, cómo calcular cada variable y qué controlar.
2. Preparar el proyecto en una carpeta temporal nueva:
   ```
   P="${TMPDIR:-/tmp}/<efecto>-$(date +%H%M%S)"
   bash "<carpeta-de-la-skill>/scripts/preparar.sh" <efecto> "<ruta-del-video>" "$P" [recorte]
   ```
   («recorte» solo si el COMO.md lo pide). Si es la primera vez y el modelo de recorte no está, correr antes
   `cd "$P" && npx --yes hyperframes@0.10.23 remove-background assets/toma.mp4 -o assets/recorte.webm` (lo baja) y seguir.
3. Mirar las imágenes `"$P/revision/cuadro-1s.jpg"`, `cuadro-4s.jpg` y `cuadro-7s.jpg` y medir lo que pide el COMO.md.
   La grilla tiene una línea amarilla cada 100 px y líneas ROJAS en x=500, x=1000, y=500, y=1000 e y=1500.
4. Renderizar con las variables:
   ```
   cd "$P" && npx --yes hyperframes@0.10.23 check
   npx --yes hyperframes@0.10.23 render --strict-variables --variables '{...}' -o "$P/out.mp4"
   ```
   En `check` no puede haber errores de «Lint» ni de «Runtime». Los avisos que el COMO.md da por esperables se ignoran.
5. Sacar cuadros del resultado (con ffmpeg), mirarlos y controlar lo que dice el COMO.md. La cara no puede quedar tapada
   (salvo el instante de una transición). Si algo está mal, corregir las variables UNA vez y volver a renderizar.
6. Copiar `"$P/out.mp4"` a la carpeta de entrega. Decir la ruta completa, las variables usadas y si hubo que corregir algo.

## Reglas
- No tocar el video de entrada.
- No instalar nada más que lo dicho arriba sin preguntar.
- Textos en pantalla en MAYÚSCULAS.
