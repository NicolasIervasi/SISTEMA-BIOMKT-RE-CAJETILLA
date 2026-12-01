---
name: brief-a-guion-video
description: Convierte un brief de cliente (y guion hablado si existe) en un guion de edición por beats listo para motion graphics en HyperFrames. Usar al iniciar cualquier pieza de video de la agencia.
---

# Brief → Guion de edición

## Inputs que pedir si faltan
cliente, objetivo (alcance / leads / venta), plataforma, duración, CTA, guion hablado o crudo.

## Proceso
1. Leer `brand/<cliente>.json` (tono, colores).
2. Definir el **hook** (≤ 2 s): pregunta, dato o contradicción.
3. Dividir en beats de 2–5 s. Estructura: Hook → Problema → Valor (2–3 puntos) → Prueba → CTA.
4. Para cada beat completar la tabla.

## Output: `01-guion.md`
| TC | Voz | Texto en pantalla (≤6 palabras) | Gráfico / animación | Transición | Audio/SFX |
|---|---|---|---|---|---|

Al final: 3 variantes alternativas de hook y la **lista de tomas a grabar** (los crudos y el B-roll los graba el equipo; Claude no los genera).

## Reglas
- Nada de jerga de marketing en pantalla.
- Marcar énfasis con `**palabra**` (la skill de motion los usa para punch-ins).
