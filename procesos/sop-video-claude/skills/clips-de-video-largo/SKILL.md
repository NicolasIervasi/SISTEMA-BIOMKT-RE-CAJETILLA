---
name: clips-de-video-largo
description: Saca 3 a 8 reels cortos de un video largo grabado por el equipo (vivo, podcast, charla, entrevista, clase): transcribe en español, elige los mejores momentos, los corta y les pone hook, subtítulos y CTA con la plantilla del cliente.
---

# Clips de video largo

## Pasos
1. Transcribir: `npx hyperframes transcribe crudo/largo.mp4 --language es --model small -o transcripcion.json`.
2. Proponer los mejores momentos (tabla: inicio · fin · duración · por qué funciona · hook sugerido). Criterios: idea completa en 15–60 s, frase fuerte al inicio, dato/opinión/historia, sin depender de contexto previo.
3. Esperar que el editor elija.
4. Por cada clip: cortar con ffmpeg (`-ss` inicio `-to` fin) a `crudo/clip-NN.mp4`, aplicar la plantilla A del cliente (o `video-express`), cortar silencios internos, sumar hook escrito en los primeros 2 s y CTA final.
5. Si el original es horizontal: encuadrar la cara en 9:16; si hay dos personas, alternar encuadre según quién habla.
6. `lint`, `check --safe-zone reels`, render borrador de todos → revisión → render final.

## Reglas
- No sacar frases de contexto que cambien lo que la persona quiso decir.
- Corregir nombres propios y cifras en subtítulos.
