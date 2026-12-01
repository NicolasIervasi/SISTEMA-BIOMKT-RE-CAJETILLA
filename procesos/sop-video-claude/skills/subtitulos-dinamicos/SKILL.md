---
name: subtitulos-dinamicos
description: Crea la capa de subtítulos animados palabra por palabra en HyperFrames desde una transcripción con timestamps, resaltando palabras clave en el color de acento de la marca.
---

# Subtítulos dinámicos

## Proceso
1. Leer `03-transcripcion.json` (palabra, inicio, fin).
2. Agrupar en bloques de 2–4 palabras (cortar en pausas > 0,3 s o puntuación).
3. Corregir ortografía y nombres propios contra el guion; no cambiar el sentido.
4. Generar la capa `subtitulos` en la composición:
   - Fuente de cuerpo de la marca, 64–80 px, peso 800, borde/sombra para contraste.
   - Palabra activa: color acento + scale 1.08.
   - Keywords (sustantivos de valor, números, `**énfasis**`): color acento fijo.
   - Posición: centro-bajo, por encima de la safe zone inferior.
5. Exportar también `subtitulos.srt` para subir nativo a la plataforma.

## Reglas
- Nunca más de 2 líneas.
- Sin emojis salvo que el tono del cliente lo permita.
