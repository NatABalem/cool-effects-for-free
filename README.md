# Cool effects for free — 20 efectos de video para tu IA

20 efectos para un video vertical de una persona hablando a cámara: portal, órbita de letras, lupa, cubo, clones, túnel,
vidrio roto y más. Se instalan como **skill** en Claude Code o en Codex. Le pasás tu video, decís qué efecto querés,
y la IA mide tu toma, ajusta el efecto a tu cara y lo renderiza en tu Mac.

Hechos con [HyperFrames](https://github.com/heygen-com/hyperframes) (HTML que se convierte en video).

## Qué necesitás
- **Claude Code** o **Codex** (CLI, extensión del editor o app de escritorio). En el chat web no funciona: tiene que poder correr comandos en tu Mac.
- **Node.js 22.19 o más** y **FFmpeg** instalados.
- Internet al renderizar.
- Para los efectos con recorte (la persona separada del fondo): ~1,5 GB de memoria libre. La primera vez se descarga un modelo local.

## Cómo se instala
Pegale esto a tu IA:

> Instalá como skill lo de este repo: https://github.com/NatABalem/cool-effects-for-free

Si preferís hacerlo a mano, cloná el repo en la carpeta de skills:

| Programa | Carpeta |
|---|---|
| Claude Code | `~/.claude/skills/cool-effects-for-free/` |
| Codex | `~/.agents/skills/cool-effects-for-free/` |

```
git clone https://github.com/NatABalem/cool-effects-for-free ~/.claude/skills/cool-effects-for-free
```

## Cómo se usa
```
/cool-effects-for-free <efecto> <ruta-del-video> ["TEXTO"]
```
En Codex: `$cool-effects-for-free` o elegilo en `/skills`. También podés pedirlo con palabras:
«Ponele el efecto portal a ~/Downloads/mi-video.mp4».

Sale un mp4 de 8 s, 1080×1920, sin audio, en la misma carpeta de tu video.

## Los 20 efectos

| Efecto | Qué hace | Recorte | Texto |
|---|---|---|---|
| `abanico` | Tu video se achica dentro de un celular y detrás se abren 4 más en abanico | — | — |
| `cabeza-sale` | Tu video entra en un panel y tu cabeza sale por arriba del borde, con una etiqueta | sí | etiqueta |
| `chat` | 3 tarjetas de chat con Claude llegan debajo de tu cara y pasan volando | — | 3 mensajes |
| `cinta` | Una cinta con texto da vueltas alrededor de tu cuerpo (pasa por detrás y por delante) | sí | texto |
| `clones` | 4 copias tuyas salen desde atrás, 2 a cada lado | sí | — |
| `cubo` | Tu video se vuelve la cara de un cubo 3D que gira y vuelve a pantalla completa | — | — |
| `editor` | La cámara se aleja y muestra que tu video está dentro de un editor | — | título |
| `grid` | Sos una baldosa en una pared de videos; la cámara entra a la tuya y vuelve a salir | — | — |
| `laptop` | Tu video se achica y queda dentro de la pantalla de una laptop 3D | — | — |
| `lupa` | Una lupa recorre tu video y aumenta lo que pasa por abajo (nunca tapa la cara) | — | — |
| `orbita` | Un anillo de letras gira alrededor de tu cabeza | sí | texto |
| `portal` | Anillos de luz se abren, la cámara los atraviesa y el portal queda girando alrededor de tu cara | — | — |
| `reflector` | Todo queda a oscuras y un círculo de luz busca tu cara | — | — |
| `rompe-el-marco` | Tu video en un marco de foto; el borde de arriba se rompe y tu cabeza sale | sí | — |
| `tunel` | Un túnel de baldosas vuela detrás tuyo y el fondo original se abre en círculo | sí | — |
| `ventanas` | Un chat con Claude, una terminal y una notificación flotan a tu alrededor | sí | pregunta, respuesta, 3 líneas, nota |
| `vertigo` | Efecto vértigo: quedás del mismo tamaño mientras el fondo se aleja | sí | — |
| `vidrio-liquido` | Una gota de vidrio cae y se estira hasta ser una barra de menú con íconos | — | — |
| `vidrio-roto` | Un golpe agrieta la pantalla en telaraña y se rompe en pedazos que caen | — | — |
| `zoom-infinito` | Dentro de tu video hay un cuadrito con tu video, y adentro otro; la cámara entra 4 veces | — | — |

## Ejemplos
```
/cool-effects-for-free portal ~/Downloads/mi-video.mp4
/cool-effects-for-free orbita ~/Downloads/mi-video.mp4 "EFECTOS CON CLAUDE"
/cool-effects-for-free cinta ~/Downloads/mi-video.mp4 "HECHO CON IA"
```

## Cómo funciona por dentro
Cada efecto es un `index.html` de HyperFrames con variables (`data-composition-variables`): posición de la cara,
tamaño, textos. La IA:
1. prepara tu toma (1080×1920, 8 s) y, si hace falta, recorta a la persona;
2. saca 3 cuadros con una grilla y mide dónde está tu cara;
3. calcula las variables con la receta de `efectos/<efecto>/COMO.md`;
4. renderiza con `npx hyperframes render --variables '{...}'`;
5. mira el resultado y corrige si algo quedó mal.

## Créditos y licencias
Ver [NOTICE](NOTICE). El código de este repo está bajo [Apache-2.0](LICENSE).
