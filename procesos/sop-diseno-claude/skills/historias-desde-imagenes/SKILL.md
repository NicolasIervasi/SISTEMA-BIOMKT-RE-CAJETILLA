---
name: historias-desde-imagenes
description: Diseña historias de Instagram (1080x1920, PNG o MP4 animado de 5-15 s) a partir de las imágenes o videos que pasa el equipo, con textos, stickers de CTA y la marca del cliente. Para secuencias de historias diarias, ofertas, avisos y detrás de escena.
---

# Historias desde imágenes

## Input
Fotos o videos cortos del equipo (`fotos/`, `crudo/`), tema u objetivo, cantidad de historias, cliente.

## Pasos
1. **Secuencia** (3–7 historias): apertura que llame la atención → contenido → acción (encuesta, pregunta, link, "escribinos"). Tabla historia · plantilla (`historia-foto/texto/oferta`) · texto · imagen. Esperar OK salvo aprobación por lote.
2. **Composición** con las plantillas del cliente y variables; una historia por archivo o una composición con una historia cada 5 s.
3. **Formato de salida:**
   - estática → PNG con `npx hyperframes snapshot --at ...`;
   - animada o con video → MP4 de 5–15 s con `npx hyperframes render --quality high`.
4. **Zonas libres:** nada importante en los 250 px de arriba ni en los 300 px de abajo; dejar lugar marcado (recuadro en el borrador, no en el final) donde se van a poner stickers nativos de Instagram (encuesta, link, pregunta).
5. Guardar en `entregas/<pieza>/historia-01.png|mp4`… y un `notas.txt` con qué sticker nativo va en cada una (los stickers interactivos se agregan a mano al publicar).

## Reglas
- Texto ≤ 15 palabras por historia, legible en 2 s.
- Solo material del equipo o con licencia.
