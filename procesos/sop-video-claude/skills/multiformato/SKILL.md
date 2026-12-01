---
name: multiformato
description: Adapta un video HyperFrames terminado a otros formatos (9:16 reels/TikTok/historias, 1:1 o 4:5 feed, 16:9 YouTube) reacomodando el diseño, no recortando. Usar al final cuando el cliente pide la pieza para varias redes.
---

# Multiformato

## Pasos
1. Duplicar la composición aprobada: `index.html` → `index-1x1.html`, `index-4x5.html`, `index-16x9.html` según lo pedido.
2. Cambiar `data-width`/`data-height` del root (1080×1080, 1080×1350, 1920×1080).
3. Reacomodar con `/hyperframes`:
   - video base: encuadrar a la cara/producto (object-position), no deformar;
   - textos y subtítulos: reposicionar y ajustar tamaño para el nuevo lienzo;
   - en 16:9 usar el espacio lateral para textos/gráficos.
4. `npx hyperframes check --safe-zone standard` (o `reels` para 9:16).
5. Render de cada uno: `npx hyperframes render -c index-1x1.html --quality high --output renders/<cliente>_<slug>_1x1_v1.mp4`.

## Reglas
- Mismos tiempos y textos que la versión aprobada. No cambiar contenido.
