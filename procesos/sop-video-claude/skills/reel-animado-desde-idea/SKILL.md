---
name: reel-animado-desde-idea
description: Crea un reel 100 % animado (motion graphics, íconos, personajes simples, tarjetas, gráficos) a partir de una idea escrita, sin crudo ni generador de video con IA. Incluye guion con hook, escenas en HyperFrames, portada y descripción. Ej. "hacé un reel sobre mi curso de pastelería".
---

# Reel animado desde una idea

## Input
Idea en una frase + cliente (`plantillas/<cliente>/marca.json`). Opcional: plantilla animada del cliente (`plantillas/<cliente>/animado/`).

## Pasos
1. **Guion** (≤ 7 escenas, 15–30 s): hook fuerte en 2 s → problema → 2–3 puntos → CTA. Una idea por escena, texto ≤ 6 palabras. Mostrar el guion y esperar OK.
2. **Escenas en HyperFrames** con `/hyperframes`:
   - si existe la plantilla animada del cliente, completarla con variables (mucho más barato);
   - si no, una sub-composición por escena; usar bloques del catálogo (`/hyperframes-registry`) antes que dibujar desde cero;
   - estilo de marca: fondo, color acento en palabras clave, íconos simples SVG, movimiento suave (entrada 0,4–0,6 s).
3. Música/SFX con licencia (`/media-use`); cortes en los golpes si hay música (`npx hyperframes beats`).
4. `lint`, `check --safe-zone reels`, render `--quality draft`.
5. Con OK → `/qa-video-entrega` (render final + portada + descripción).
6. Ofrecer guardarlo como `plantillas/<cliente>/animado/` con variables para los próximos.

## Reglas
- No usar generadores de video con IA ni imágenes de terceros sin licencia.
- No inventar datos del cliente; si falta info (precio, fechas), preguntar.
- Para ahorrar créditos: sin capturas, cambios juntos en un mensaje.
