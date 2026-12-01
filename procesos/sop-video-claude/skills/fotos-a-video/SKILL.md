---
name: fotos-a-video
description: Convierte fotos del cliente, un carrusel o un diseño (Figma/Canva exportado) en un reel animado con textos, transiciones y música con licencia. Para cuando no hay crudo grabado.
---

# Fotos a video

## Pasos
1. Recibir imágenes en `fotos/` (o diseño en Figma: usar `/figma`; carrusel en slides: `/slideshow`).
2. Ordenar según el guion; 1,5–3 s por imagen.
3. Animar con `/hyperframes`: zoom lento (Ken Burns), paneos, textos por imagen, transiciones de catálogo (`/hyperframes-registry`).
4. Música/SFX con licencia (`/media-use`). Opcional voz en off borrador: `npx hyperframes tts guion.txt --output voz.wav` (verificar voces en español con `--list`; para entrega final preferir locución real).
5. Si el ritmo va con música: `npx hyperframes beats` y cortar en los golpes.
6. CTA + logo final, `check --safe-zone reels`, render.

## Reglas
- Solo fotos del cliente o con licencia.
