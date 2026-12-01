---
name: qa-video-entrega
description: Control de calidad final y exportes por plataforma de un video HyperFrames antes de entregarlo al cliente.
---

# QA y entrega

## Checklist (revisar y reportar ✅/❌ con timecode)
- [ ] Hook claro en ≤ 2 s
- [ ] Textos dentro de safe zones
- [ ] Solo colores/fuentes del kit de marca
- [ ] Ortografía de textos en pantalla y subtítulos
- [ ] Sincronía texto–voz (±2 frames)
- [ ] Ningún texto < 1,5 s en pantalla
- [ ] Audio: voz −14 LUFS, sin clipping (`ffmpeg -af loudnorm=print_format=summary`)
- [ ] CTA y logo final presentes
- [ ] Todo el feedback de `06-feedback.md` aplicado

## Exportes
Render por formato pedido (9:16, 1:1, 16:9) con `npx hyperframes render`, adaptando layout (no solo recortar).
Nombre: `<cliente>_<slug>_<formato>_v<N>_FINAL.mp4` + `subtitulos.srt` + 3 frames de portada sugeridos.

## Cierre
- Guardar la composición como plantilla en `templates/` si es reutilizable.
- Sumar prompts útiles al banco del SOP.
