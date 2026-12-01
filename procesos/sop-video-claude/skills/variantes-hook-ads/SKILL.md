---
name: variantes-hook-ads
description: Hace 3 a 5 versiones de un mismo ad cambiando solo el hook (primeros 2-3 segundos: texto, toma o primera frase) para testear en Meta/TikTok Ads. Usar con una pieza aprobada.
---

# Variantes de hook para ads

## Pasos
1. Proponer 5 hooks distintos por ángulo: pregunta, dato, error común, resultado, contradicción. ≤ 6 palabras cada uno.
2. Si hay tomas alternativas del hook en `crudo/` (ej. `hook_t1`, `hook_t2`), combinarlas; si no, variar solo texto y animación.
3. Volver `hook` (y `hook_video` si aplica) variables de la composición y armar `lote.json`.
4. Render en lote (ver `video-en-lote`). Nombrar `<cliente>_<slug>_H1..H5_9x16.mp4`.
5. Entregar tabla: variante · hook · ángulo · archivo, para cargar en el administrador de anuncios.

## Reglas
- Todo lo que no es hook queda idéntico (si no, el test no sirve).
- Respetar políticas de anuncios: sin promesas de resultados de salud/dinero no comprobables.
