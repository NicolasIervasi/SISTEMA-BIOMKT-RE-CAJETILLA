---
name: carrusel-desde-imagenes
description: Diseña un carrusel de Instagram/LinkedIn (PNG 1080x1350) a partir de las imágenes que pasa el equipo y un tema o texto, usando las plantillas de diseño del cliente. Escribe los textos de cada slide y la descripción del posteo.
---

# Carrusel desde imágenes

## Input
Carpeta de imágenes del equipo (`fotos/`), tema u objetivo (o la línea de la estrategia), cliente. Opcional: textos ya escritos.

## Pasos
1. **Guion del carrusel** (5–8 slides): portada con gancho → desarrollo (1 idea por slide) → cierre con CTA. Asignar a cada slide la imagen que mejor va (mirar las fotos solo en miniatura para elegir; no hace falta analizarlas en detalle). Mostrar la tabla slide · texto · imagen y esperar OK (si se corre dentro de `produccion-completa` con aprobación por lote, seguir).
2. **Composición:** un archivo por carrusel con un slide por segundo (slide 1 = 0–1 s, slide 2 = 1–2 s, …) usando las plantillas `carrusel-portada/contenido/cierre` del cliente; numeración "2/7" si la plantilla la tiene.
3. **Exportar PNG:** `npx hyperframes snapshot <proyecto> --at 0.5,1.5,2.5,...` y copiar los PNG de `.hyperframes/artifacts/snapshots/<id>/` a `entregas/<pieza>/slide-01.png`, `slide-02.png`…
4. **Chequear:** texto dentro de márgenes, contraste legible, ningún texto cortado (`npx hyperframes check`).
5. **Descripción** (`descripcion.txt`): gancho en la primera línea, 2–4 líneas de valor, CTA, 3–5 hashtags, tono de `marca.json`.

## Reglas
- Solo imágenes del equipo o con licencia; no generar imágenes con IA salvo que se pida.
- No inventar datos, precios ni testimonios.
- Si una imagen tiene baja resolución (< 1080 px de ancho) avisar.
