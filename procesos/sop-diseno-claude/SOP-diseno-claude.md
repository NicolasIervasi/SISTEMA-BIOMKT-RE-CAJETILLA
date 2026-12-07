# SOP: carruseles e historias con Claude + HyperFrames

**Agencia:** BIOMKT · **Versión:** 1.0 · **Fecha:** 07/12/2026
**Para qué:** que Claude diseñe **carruseles** e **historias** con las imágenes que le pasa el equipo, con la marca de cada cliente, y que pueda producir todo un período a partir de la estrategia.
Es un kit separado del de video. Funcionan solos; si están los dos instalados, `/produccion-completa` también hace los reels.

> 📌 **Las fotos y los videos los pone el equipo.** Claude no genera imágenes con IA (salvo que se pida): diseña con lo que hay en `fotos/` y `crudos/`.

---

## 1. Cómo funciona

Cada diseño es una página HTML (HyperFrames) con la marca del cliente y **variables** (título, texto, imagen, CTA). Claude completa las variables y exporta:
- **Carrusel:** PNG 1080×1350 por slide.
- **Historia:** PNG 1080×1920, o MP4 de 5–15 s si lleva animación o video.

Igual que en video: la plantilla del cliente se arma **una vez**; después cada pieza es completar textos e imágenes (rápido y gasta pocos créditos).

---

## 2. Instalación (la hace Claude)

1. Instalar Claude (app de escritorio con pestaña **Code**, o Claude Code por terminal).
2. Descomprimir `kit-diseno-biomkt.zip`, abrir Claude Code en esa carpeta y escribir: **"Instalá el kit"**.
3. Claude instala lo que falte (Node, HyperFrames, plugin oficial) y copia las skills. Sirve en Windows y Mac.

Detalle en `LEEME-INSTALACION.md`.

---

## 3. Skills

| Skill | Qué hace | Cuándo |
|---|---|---|
| `/crear-plantilla-diseno` | Kit de marca + 6 plantillas (3 de carrusel, 3 de historias) | Una vez por cliente |
| `/carrusel-desde-imagenes` | Imágenes + tema → carrusel en PNG + descripción | Cada carrusel |
| `/historias-desde-imagenes` | Imágenes/videos + tema → secuencia de historias PNG o MP4 + notas de stickers | Cada secuencia |
| `/ideas-virales` | Investiga el rubro (base propia + web + referencias del equipo) y propone 10 ideas con hook y formato | Al planificar el mes |
| `/produccion-completa` | Estrategia + carpetas de material → todas las piezas del período | Una vez por semana o mes |

### Plantillas por cliente
| Plantilla | Uso |
|---|---|
| Carrusel portada / contenido / cierre | Gancho → 1 idea por slide → CTA |
| Historia foto / texto / oferta | Foto a sangre · frase o dato · producto + precio |

---

## 4. Flujos

### 4.1 Cliente nuevo (una vez)
`/crear-plantilla-diseno` con logo, colores, fuentes y 1–3 capturas de diseños que le gusten. Revisar las 6 plantillas y aprobar.

### 4.2 Un carrusel
Fotos en `fotos/` → `/carrusel-desde-imagenes` → Claude muestra la tabla slide · texto · imagen → OK → PNG + descripción.

### 4.3 Historias
Fotos/videos → `/historias-desde-imagenes` → secuencia → OK → PNG/MP4 + `notas.txt` con qué sticker nativo poner en cada una (encuesta, link, pregunta se agregan a mano en Instagram).

### 4.4 Ideas virales por rubro
`/ideas-virales <rubro> para <cliente>` → 10 ideas (formato, hook, por qué funciona, patrón, material, esfuerzo) con las 3 mejores marcadas.

**De dónde salen:**
1. **Base de la agencia** (`base-ideas/<rubro>.md`): formatos, hooks y tendencias guardadas con fecha y fuente. Se usa primero porque es gratis.
2. **Referencias del equipo** (`referencias/`): capturas o videos de posteos virales que vean. Instagram no deja que Claude lo recorra solo, así que esto es clave: **guardar 3–5 referencias por semana por rubro**.
3. **Búsqueda web** de tendencias actuales (máx. ~5 búsquedas), solo si la base tiene más de 30 días o se pide.

Cada búsqueda actualiza la base, así que con el tiempo busca menos y gasta menos. Cuando un posteo propio funciona, anotarlo en la base con el resultado real: es lo que más la mejora.

### 4.5 Todo el mes (la automatización completa)
1. El equipo arma la carpeta:
   ```
   produccion/<cliente>/<AAAA-MM>/
   ├── estrategia.*     # PDF, doc, planilla o .md
   ├── crudos/          # videos (solo si está el kit de video)
   ├── fotos/
   └── referencias/     # opcional
   ```
2. En Claude: **"/produccion-completa produccion/<cliente>/<AAAA-MM>"** (si la estrategia no trae ideas concretas, primero corre `/ideas-virales`).
3. Claude arma `plan.md` con todas las piezas, textos y material asignado, y lista lo que falta.
4. **Una sola ronda de aprobación:** corregís todo junto en un mensaje.
5. Claude produce todo agrupado por formato y entrega en `entregas/` + `resumen.md` (✅ listo · ⚠️ revisar · ❌ falta material).

---

## 5. Reglas de diseño

- Carrusel: 5–8 slides, título ≤ 8 palabras, cuerpo ≤ 30 palabras por slide.
- Historias: ≤ 15 palabras, legible en 2 s; libres 250 px arriba y 300 px abajo.
- Márgenes de 80 px y contraste legible (texto sobre zona limpia o con degradé).
- Solo colores y fuentes de `marca.json`.
- Imágenes de al menos 1080 px de ancho.
- Revisión humana obligatoria: precios, fechas, nombres, datos.

---

## 6. Gastar pocos créditos

| Regla | Por qué |
|---|---|
| Plantillas con variables | Se paga una vez; después solo se completan textos |
| `/produccion-completa` con una sola aprobación | Una ronda en vez de una por pieza |
| Claude elige fotos por miniatura | Analizar imágenes grandes gasta más |
| Revisás vos los PNG | No pedir capturas de control a Claude |
| Por semana + `/clear` si son muchas piezas | No arrastrar conversación larga |
| Sonnet/Haiku para completar plantillas; Opus para crear plantillas e ideas | `/model` |
| Base de ideas al día | Si tiene menos de 30 días, no busca en internet |

---

## 7. Errores comunes

| Problema | Solución |
|---|---|
| Texto cortado o pegado al borde | Acortar texto o pedir "reducí el tamaño solo en este slide" |
| Foto mal encuadrada | "Mové el encuadre de la foto del slide 3 hacia arriba" (variable de posición) |
| Colores fuera de marca | Recordar `marca.json` |
| Foto pixelada | Pasar una de más resolución |
| Falta material en el mes | Está en `resumen.md` como ❌; subirlo y pedir "terminá las pendientes" |

**Fuentes:** [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) · [doc CLI](https://github.com/heygen-com/hyperframes/blob/main/docs/packages/cli.mdx)
