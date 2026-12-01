---
name: idea-desde-referencia
description: Toma un video de referencia (reel, TikTok, ad, animación) que el equipo encontró en internet y lo convierte en una plantilla propia de la agencia con HyperFrames, usando /reverse-any-video. Copia la idea de edición y animación, no el contenido. Usar cuando alguien dice "quiero algo como este video".
---

# Idea desde referencia

## Input
- El video de referencia **descargado** en `referencias/` (Claude no lo baja de Instagram/TikTok: lo guarda el equipo, o se graba la pantalla).
- Cliente (`plantillas/<cliente>/marca.json`) y qué crudos hay en `crudo/`.

## Pasos
1. **Analizar** la referencia y devolver una ficha corta:
   - qué la hace funcionar (hook, ritmo, cortes por segundo, tipo de textos, transiciones, sonido);
   - estructura por bloques con tiempos;
   - qué se puede replicar con HyperFrames y qué no (3D complejo, VFX pesado, rotoscopia).
2. **Reconstruir** con `/reverse-any-video` como composición editable.
3. **Adaptar a la agencia:**
   - reemplazar todo el material de la referencia por crudos de `crudo/` (o listar las tomas que faltan grabar);
   - colores y fuentes de `marca.json`;
   - textos nuevos del cliente;
   - música/sonidos propios o con licencia (`/media-use`), nunca los de la referencia.
4. `lint`, `check --safe-zone reels`, preview y render borrador.
5. Si sirve, guardarla en `plantillas/<cliente>/` como plantilla nueva.

## Reglas
- Se copia la **idea** (estructura, ritmo, estilo de animación). No se copian imágenes, video, música, logos, personajes ni textos de otro.
- Si el resultado queda casi idéntico a la pieza de otra marca, cambiarlo hasta que sea claramente propio.
