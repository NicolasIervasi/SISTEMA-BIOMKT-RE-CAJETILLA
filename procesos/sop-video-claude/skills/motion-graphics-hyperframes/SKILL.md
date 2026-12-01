---
name: motion-graphics-hyperframes
description: Genera o edita la composición HyperFrames (HTML + GSAP) de un video a partir del guion de edición, el video base y el kit de marca del cliente. Usar en el paso de motion graphics.
---

# Motion graphics con HyperFrames

## Inputs
- `01-guion.md` (beats con timecodes), `base.mp4`, `03-transcripcion.json`, `brand/<cliente>.json`.

## Proceso
1. Leer el kit de marca. No usar colores ni fuentes fuera de él.
2. Crear `04-composicion/index.html`:
   - Root con dimensiones del formato (default 1080x1920).
   - Capa 1: `base.mp4`. Capas superiores: un elemento por gráfico, con su inicio/duración según el beat (atributos de timing de HyperFrames).
   - Animaciones con una timeline GSAP por escena; easing `power3.out` entrada, `power2.in` salida.
3. Usar timestamps de la transcripción para sincronizar textos con la voz (±2 frames).
4. Énfasis `**x**` del guion → punch-in de zoom 1.1–1.15, 8 frames.
5. Respetar safe zones (arriba 220 px, abajo 380 px en 9:16).
6. Correr `npx hyperframes preview` y avisar al editor qué revisar.

## Componentes estándar (reusar de `templates/` si existen)
hook-kinetic · data-card · lower-third · icon-pop · progress-bar · cta-end · logo-draw.

## Reglas
- Usar solo crudos/B-roll que existan en `02-crudo/`. Si falta una toma, avisar en vez de inventarla.
- Un mensaje en pantalla a la vez.
- Mínimo 1,5 s de lectura por bloque de texto.
- Al editar: cambiar solo lo pedido y listar los cambios por escena.
