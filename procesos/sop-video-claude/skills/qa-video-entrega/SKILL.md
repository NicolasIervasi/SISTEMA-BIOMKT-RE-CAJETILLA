---
name: qa-video-entrega
description: Control de calidad final y entrega de un video simple hecho con HyperFrames: chequeos automáticos, revisión de textos, render final y SRT.
---

# QA y entrega

## Automático
```bash
npx hyperframes lint
npx hyperframes check --safe-zone reels
```

## Revisar y reportar ✅/❌ con tiempo
- [ ] Mensaje claro en los primeros 2 s
- [ ] Textos ≤ 6 palabras y ≥ 1,5 s
- [ ] Nombres, precios y fechas bien escritos en subtítulos
- [ ] Solo colores/fuentes de `marca.json`
- [ ] CTA y logo al final
- [ ] Voz pareja, sin saturar; música debajo
- [ ] Todos los ajustes pedidos aplicados

## Entrega
```bash
npx hyperframes render --quality high --output renders/<cliente>_<slug>_9x16_v<N>.mp4
npx hyperframes transcribe crudo/base.mp4 --language es --to srt -o renders/<cliente>_<slug>.srt
```
Si se pide 1:1 o 16:9: duplicar la composición con otro tamaño y reacomodar (no recortar).

## Portada y descripción (listo para publicar)
- **Portada:** `npx hyperframes snapshot --at <segundo del hook>` o un frame con el texto del hook grande, exportado a PNG 1080×1920 (`renders/<cliente>_<slug>_portada.png`). Texto legible dentro del recorte 1:1 del feed.
- **Descripción** (`renders/<cliente>_<slug>_descripcion.txt`): primera línea = gancho, 2–4 líneas de valor, CTA, 3–5 hashtags relevantes. Tono de `marca.json`. Sin promesas que el cliente no pueda sostener.

## Cierre
Ofrecer guardar como plantilla y anotar el tiempo total de la pieza.
