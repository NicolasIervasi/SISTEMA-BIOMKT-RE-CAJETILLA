---
name: video-express
description: Arma un video simple de la agencia con HyperFrames a partir de los crudos del equipo, una plantilla del cliente y el guion: corta, transcribe en español, subtitula, ubica textos clave y CTA. Usar después de brief-a-guion-video.
---

# Video express

Todo el motion graphics (animaciones, transiciones, textos animados) se hace con las skills oficiales: `/hyperframes` para animar, `/hyperframes-registry` para bloques del catálogo, `/style-sampling` o `/reverse-any-video` si hay una referencia, `/media-use` para efectos de sonido y `/hyperframes-cli` para comandos. Esta skill solo define qué va y con qué reglas.

## Inputs
`crudo/` (del equipo), `guion.md`, `plantillas/<cliente>/` (marca.json + plantilla si existe).

## Pasos
1. Si hay varias tomas, elegir la mejor por bloque del guion y unirlas con ffmpeg en `crudo/base.mp4`.
2. `npx hyperframes init <cliente>-<fecha>-<slug> --video crudo/base.mp4 --resolution portrait --non-interactive --language es --model small`
3. Si existe plantilla del cliente: copiarla, cargar los textos del guion en `vars.json` y renderizar con `--variables-file vars.json`. Si no: elegir bloques con `npx hyperframes catalog --tag social` / `--tag captions`, instalarlos con `add` y aplicar `marca.json`.
4. Con los timestamps de la transcripción:
   - cortar silencios > 0,4 s y muletillas ("eh", "este", "bueno");
   - ubicar cada texto del guion cuando se dice la palabra;
   - `**palabra**` → resaltado en color acento.
5. CTA final 2–3 s con `cta_default` o el del guion. Logo solo al final.
6. Corregir en los subtítulos nombres propios, precios y fechas contra el guion.
7. `npx hyperframes lint` y `npx hyperframes check --safe-zone reels`. Arreglar lo que falle.
8. `npx hyperframes preview` y render borrador `--quality draft`.

## Reglas
- Solo material de `crudo/`. Si falta una toma, avisar; nunca inventarla.
- Solo colores y fuentes de `marca.json`, fuentes locales.
- En ajustes: cambiar solo lo pedido y listar qué se cambió.
- Si la pieza quedó aprobada y es reutilizable, ofrecer guardarla en `plantillas/<cliente>/`.
