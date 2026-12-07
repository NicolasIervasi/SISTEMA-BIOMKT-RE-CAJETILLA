---
name: crear-plantilla-diseno
description: Arma las plantillas de diseño de un cliente para carruseles (1080x1350) e historias (1080x1920) en HyperFrames, con variables, a partir de su marca y de 1-3 diseños de referencia. Usar una vez por cliente; después carruseles e historias salen completando textos e imágenes.
---

# Crear plantillas de diseño (carrusel + historias)

## Inputs
`plantillas/<cliente>/marca.json` (si no existe, crearlo a partir de `plantillas/ejemplo-marca.json` con logo, colores, fuentes y tono que pase el equipo), logo, fuentes locales, 1–3 posteos o historias de referencia (capturas en `referencias/`).

## Qué se crea en `plantillas/<cliente>/diseno/`
| Plantilla | Formato | Uso |
|---|---|---|
| `carrusel-portada` | 1080×1350 | Slide 1: título grande + imagen |
| `carrusel-contenido` | 1080×1350 | Slides intermedios: título corto + texto o lista + imagen opcional |
| `carrusel-cierre` | 1080×1350 | Último slide: CTA + logo + usuario |
| `historia-foto` | 1080×1920 | Foto a sangre + texto + sticker/CTA |
| `historia-texto` | 1080×1920 | Fondo de marca + frase/dato grande |
| `historia-oferta` | 1080×1920 | Producto + precio + CTA |

## Pasos
1. Estilo: leer `marca.json`; si hay referencias, sacar el estilo con `/style-sampling` (solo estilo, nunca copiar diseños de otros).
2. Por plantilla: `npx hyperframes init <nombre> --resolution <portrait|...> --non-interactive` (carrusel: root `data-width="1080" data-height="1350"`).
3. Todo lo que cambia va en `data-composition-variables` (titulo, texto, imagen, cta, numero_slide, total_slides) y se lee con `window.__hyperframes.getVariables()`.
4. Imágenes: `object-fit: cover` con `object-position` como variable (para encuadrar caras/productos). Texto siempre sobre zona limpia o con degradé de contraste.
5. Las historias pueden tener una animación corta opcional (entrada de texto 0,5 s, loop de 5 s) para exportar también en MP4.
6. Probar cada plantilla con 2 juegos de textos (uno corto, uno largo) y verificar que no se rompa.
7. Documentar variables en `plantillas/<cliente>/diseno/README.md`.

## Reglas
- Textos: título ≤ 8 palabras, cuerpo ≤ 30 palabras por slide.
- Márgenes de 80 px; en historias dejar libres 250 px arriba y 300 px abajo (interfaz de Instagram).
- Solo colores y fuentes de `marca.json`, fuentes locales.
