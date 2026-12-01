---
name: crear-plantilla-cliente
description: Onboarding de video de un cliente nuevo: arma su kit de marca (marca.json) y sus plantillas HyperFrames con variables (talking head, tips, promo, testimonio) para que las piezas siguientes salgan en minutos. Usar una sola vez por cliente o al agregar un tipo de pieza.
---

# Crear plantilla de cliente

## Inputs
Logo (SVG/PNG), colores, fuentes (.woff2/.ttf locales), 1–3 reels de referencia que le gusten (en `referencias/`), tono, CTA habitual.

## Pasos
1. Crear `plantillas/<cliente>/marca.json` (ver `plantillas/ejemplo-marca.json`). Copiar fuentes a `plantillas/<cliente>/fonts/`.
2. Si hay referencias: `/style-sampling` para sacar el estilo, o `/reverse-any-video` para reconstruir una referencia como base.
3. Por cada tipo pedido (A talking head · B tips · C promo · D testimonio) crear `plantillas/<cliente>/<tipo>/` con `npx hyperframes init <tipo> --resolution portrait --non-interactive` y armar la composición con `/hyperframes` y bloques de `/hyperframes-registry`.
4. **Todo lo que cambia entre piezas va como variable** en el root:
   ```html
   <div id="stage" data-composition-id="main" data-width="1080" data-height="1920"
     data-composition-variables='[
       {"id":"hook","label":"Hook","type":"string","default":"Texto del hook"},
       {"id":"punto1","label":"Punto 1","type":"string","default":""},
       {"id":"cta","label":"CTA","type":"string","default":"Escribinos por WhatsApp"},
       {"id":"video","label":"Video base","type":"string","default":"crudo/base.mp4"}
     ]'>
   ```
   y se leen con `const vars = window.__hyperframes.getVariables();`.
5. Probar con 2 juegos de variables: `npx hyperframes render --variables-file prueba.json --quality draft`.
6. `lint` + `check --safe-zone reels`. Anotar en `plantillas/<cliente>/README.md` qué variables tiene cada plantilla y la versión de HyperFrames usada (fijarla).

## Reglas
- Colores y fuentes solo de `marca.json`; fuentes locales.
- No copiar logos, música ni material de las referencias, solo el estilo.
