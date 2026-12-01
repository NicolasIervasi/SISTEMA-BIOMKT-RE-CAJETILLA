# SOP: edición de video con Claude + HyperFrames

**Agencia:** BIOMKT · **Versión:** 3.0 · **Fecha:** 01/12/2026
**Para qué:** piezas **simples** y repetibles (reels, historias, ads cortos, ofertas, testimonios, clips). Velocidad antes que piezas de autor. Lo complejo se sigue editando a mano.

> 📌 **Los crudos los graba el equipo.** Claude no genera material de cámara: corta, transcribe, anima encima, subtitula y exporta lo que está en `crudo/`.

**Índice:** 1. Qué ya existe · 2. Setup · 3. Mapa de skills · 3b. Agentes y recetas · 4. Flujos · 5. Cómo pedir · 6. Calidad · 7. Errores · 8. Mejora continua
Banco completo de prompts: [`PROMPTS.md`](PROMPTS.md)

---

## 1. Qué ya existe (para no testear de cero)

Se revisó qué hay publicado al 01/12/2026:

| Herramienta | Qué resuelve | ¿La usamos? |
|---|---|---|
| **HyperFrames** (HeyGen, Apache 2.0, gratis) + sus **skills oficiales** | Motion graphics, subtítulos con transcripción local, catálogo de ~450 bloques, chequeo de safe zones, plantillas con variables, render en lote | **Sí, es la base** |
| **video-use** (Browser Use, MIT) | Armar un video desde muchas tomas crudas: corta muletillas y silencios, colorea, subtitula | Opcional, para crudos con muchas tomas. Necesita API key de ElevenLabs (pago) |
| **Remotion skills** | Lo mismo que HyperFrames pero en React | **No**: la licencia es paga para empresas, chequear antes |
| **vibe-editing** (MIT) | Método/scripts para aftermovies y lanzamientos con ElevenLabs | Solo como referencia |

**Lo que no existe armado** (y por eso lo hacemos nosotros, arriba de HyperFrames): video en lote desde una planilla con nuestras plantillas, clips de videos largos en español, variantes de hook para ads, multiformato con reacomodo, y el flujo de agencia (marca por cliente, calendario, QA). Nuestras skills solo **orquestan**: la parte técnica la hacen las oficiales, que ya están probadas por HeyGen y la comunidad. Lo que hay que probar nosotros es poco: el primer video de cada plantilla.

---

## 2. Setup

### Una vez por compu (~20 min)
1. Instalar **Node 22.19+**, **FFmpeg** y **Claude Code**.
2. Desde la raíz del repo: `bash procesos/sop-video-claude/instalar.sh`
   (instala el plugin oficial de HyperFrames y copia nuestras skills).
3. Opcional, transcripción más rápida: `npx hyperframes models install parakeet`.

### Una vez por cliente (~1–2 h) → skill `/crear-plantilla-cliente`
Deja en `plantillas/<cliente>/`: `marca.json`, fuentes locales, y las plantillas con variables:

| Plantilla | Qué es | Duración |
|---|---|---|
| **A · Talking head** | Persona a cámara + subtítulos + 2–3 textos clave + CTA | 15–45 s |
| **B · Tips / lista** | Talking head + "1/3, 2/3, 3/3" en pantalla | 20–40 s |
| **C · Promo / oferta** | B-roll o fotos + precio/oferta grande + CTA | 6–15 s |
| **D · Testimonio** | Cliente hablando + nombre + estrellas + logo | 15–30 s |

Fijar la versión de HyperFrames de cada plantilla aprobada (`npx hyperframes@X.Y.Z`): una versión nueva puede cambiar el render.

### Estructura de carpetas
```
proyectos/<cliente>/<AAAA-MM-DD>-<slug>/
├── guion.md
├── crudo/        # lo que graba el equipo (no va a git)
├── referencias/  # videos de inspiración
├── fotos/
├── index.html    # composición HyperFrames
└── renders/      # MP4 + SRT
```

---

## 3. Mapa de skills

### Nuestras (orquestan el trabajo de agencia)

| Skill | Cuándo | Tiempo estimado |
|---|---|---|
| `/calendario-a-produccion` | Inicio de mes: del calendario al plan de rodaje | 20 min/mes |
| `/crear-plantilla-cliente` | Cliente nuevo o tipo de pieza nuevo | 1–2 h, una vez |
| `/brief-a-guion-video` | Cada pieza: brief → guion por bloques | 5 min |
| `/video-express` | Pieza simple con plantilla | 15–30 min |
| `/video-en-lote` | Muchas piezas iguales desde una planilla | 10 min + render |
| `/clips-de-video-largo` | Vivo/podcast/charla → 3–8 reels | 30–60 min |
| `/variantes-hook-ads` | 3–5 versiones de un ad para testear | 15 min |
| `/multiformato` | 9:16 → 1:1, 4:5, 16:9 | 10 min por formato |
| `/fotos-a-video` | Sin crudo: fotos, carrusel o Figma → reel | 20–30 min |
| `/numeros-animados` | Resultados, precios, casos de éxito | 15–20 min |
| `/idea-desde-referencia` | "Quiero algo como este video" | 30–60 min |
| `/qa-video-entrega` | Siempre, antes de mandar | 5–10 min |

Los tiempos son estimados. Medir las primeras 10 piezas y corregir esta tabla.

### Oficiales de HyperFrames (hacen el trabajo técnico)

| Skill | Para qué |
|---|---|
| `/hyperframes` | Animar: textos, zooms, transiciones, CTA |
| `/hyperframes-registry` | Bloques del catálogo (subtítulos, lower thirds, overlays de redes, gráficos) |
| `/hyperframes-cli` | Preview, chequeos, render |
| `/style-sampling` | Sacar el estilo de una referencia |
| `/reverse-any-video` | Reconstruir un video de referencia como composición editable |
| `/media-use` | Efectos de sonido y recursos |
| `/slideshow`, `/figma` | Fotos/slides o diseños de Figma a video (se instalan aparte: `npx skills add heygen-com/hyperframes --skill <nombre>`) |

Si algún nombre cambió, `/plugin` en Claude Code muestra las instaladas.

---

## 3b. Agentes y recetas

Las skills son **piezas chicas que se combinan**. No hace falta usarlas todas: cada pedido arma su receta. Para no tener que acordarse cuál va, hay **5 agentes** (en [`agentes/`](agentes/)) que se reparten el trabajo:

```
                 director-video  (recibe el pedido, elige receta, delega)
                /       |        \              \
   guionista-video  editor-motion  productor-escala  control-calidad
   brief-a-guion    video-express   video-en-lote     qa-video-entrega
   calendario       clips           variantes-hook
   idea (ficha)     fotos-a-video   multiformato
                    numeros
                    idea (reconstrucción)
                    crear-plantilla
                    + skills oficiales HyperFrames
```

| Agente | Hace | No hace |
|---|---|---|
| `director-video` | Entiende el pedido, elige receta, delega, frena en aprobaciones | No edita |
| `guionista-video` | Guiones, hooks, plan de rodaje, ficha de referencias | No toca video |
| `editor-motion` | Corta, anima, subtitula, plantillas | No multiplica ni entrega |
| `productor-escala` | Lotes, variantes de ads, otros formatos | No cambia diseño |
| `control-calidad` | Chequeos, render final, SRT | No corrige diseño, devuelve la lista |

### Recetas (combinaciones de skills)

| Pedido | Receta |
|---|---|
| Reel simple | `brief-a-guion-video` → `video-express` → `qa-video-entrega` |
| Ofertas / productos en serie | `brief-a-guion-video` → `video-en-lote` → `qa-video-entrega` |
| Vivo o podcast | `clips-de-video-largo` → `qa-video-entrega` |
| Campaña de ads | `video-express` → `variantes-hook-ads` → `multiformato` → `qa-video-entrega` |
| Sin crudo | `brief-a-guion-video` → `fotos-a-video` o `numeros-animados` → `qa-video-entrega` |
| "Como este video" | `idea-desde-referencia` → `video-express` → `qa-video-entrega` |
| Cliente nuevo | `crear-plantilla-cliente` (una vez) |
| Mes completo | `calendario-a-produccion` → una receta por pieza |

### Cómo se usa
- **Con agentes (recomendado):** *"Usá el agente director-video: 3 reels de <cliente> con los crudos de proyectos/<cliente>/2026-12-05/crudo y una campaña de ads con el mejor."*
- **Skill suelta (si ya sabés qué querés):** `/multiformato pasá este reel a 4:5`.
- **Agente directo:** *"Usá el agente control-calidad sobre proyectos/<cliente>/<pieza>."*

---

## 4. Flujos

### 4.1 Mes típico
1. `/calendario-a-produccion` → plan del mes + lista de rodaje para el filmmaker.
2. Día de rodaje: el filmmaker graba todo agrupado y sube a `crudo/` con los nombres de la lista.
3. Producción por pieza según tipo (abajo).
4. `/qa-video-entrega` → entrega.

### 4.2 Pieza simple (la más común)
`/brief-a-guion-video` → `/video-express` → revisión en preview → 1–2 ajustes → `/qa-video-entrega` (→ `/multiformato` si piden otras redes). **≈ 30–45 min.**

### 4.3 Muchas piezas iguales (ofertas, menú, propiedades, fechas)
Planilla con una fila por video → `/video-en-lote` → prueba de la fila 1 → render de todas → revisión al azar. **10 videos ≈ lo que lleva 1.**

### 4.4 Video largo → reels
`/clips-de-video-largo` → elegir momentos de la tabla → render. **1 vivo de 40 min → 5 reels en ≈ 1 h.**

### 4.5 Ads
Pieza aprobada → `/variantes-hook-ads` → `/multiformato` (9:16 + 4:5 + 1:1).

### 4.6 Sin crudo
`/fotos-a-video` o `/numeros-animados`.

### 4.7 Idea de internet
Bajar el video a `referencias/` → `/idea-desde-referencia`. Se copia la idea, el estilo y el ritmo; nunca imágenes, música, logos ni textos de otro.

### Comandos que hay que conocer (los corren las skills)
```bash
npx hyperframes init <nombre> --video crudo/base.mp4 --resolution portrait --non-interactive --language es --model small
npx hyperframes preview
npx hyperframes lint && npx hyperframes check --safe-zone reels
npx hyperframes render --quality draft --output renders/revision.mp4
npx hyperframes render --quality high  --output renders/<cliente>_<slug>_9x16_v1.mp4
npx hyperframes render --variables-file vars.json        # una pieza con variables
npx hyperframes render --batch lote.json --strict-variables  # una pieza por fila
npx hyperframes transcribe crudo/base.mp4 --language es --to srt -o renders/<slug>.srt
```
> Transcripción en español: siempre `--language es` y un modelo **sin** `.en` (`small`, `medium`, `large-v3`).

---

## 5. Cómo pedirle cosas a Claude

- **Un cambio por línea, con tiempo:** *"En 0:04 el texto '3 errores' más grande y con rebote."*
- **Cerrar siempre con:** *"Cambiá solo esto y decime qué cambiaste."*
- **Referirse a la marca, no a colores sueltos:** *"usá el acento de `marca.json`"*.
- **Pedir borrador antes del final.**

Todos los prompts por situación: [`PROMPTS.md`](PROMPTS.md).

---

## 6. Calidad (la chequea `/qa-video-entrega`)

- Mensaje claro en los primeros **2 s**; sin logo al inicio.
- Máx. **6 palabras** por texto, mínimo **1,5 s** en pantalla.
- Safe zones: `check --safe-zone reels` (o `tiktok`, `shorts`).
- Solo colores y fuentes de `marca.json`.
- Subtítulos siempre + SRT para subir nativo.
- Voz pareja, sin saturar; música debajo de la voz.
- **Revisión humana obligatoria:** nombres propios, precios, fechas y cifras.
- Música y fotos propias o con licencia.

---

## 7. Errores comunes

| Problema | Solución |
|---|---|
| Subtítulos con palabras raras o en inglés | Faltó `--language es` o se usó un modelo `.en` |
| Claude inventa tomas o B-roll | Solo lo de `crudo/`; que liste lo que falta |
| Colores/fuentes fuera de marca | `marca.json` + fuentes locales |
| Cambios de más | "Cambiá solo esto y decime qué cambiaste" |
| Render lento | Revisar en `--quality draft`; final una sola vez |
| Lote con errores | Siempre probar la fila 1; `--strict-variables` |
| Un render sale distinto que antes | Fijar la versión de HyperFrames de la plantilla |
| Fuente no carga | Archivo local en `fonts/` con `@font-face` |

---

## 8. Mejora continua
- Pieza aprobada reutilizable → `plantillas/<cliente>/`.
- Prompt que funcionó → `PROMPTS.md`.
- Medir tiempos de las primeras 10 piezas y ajustar §3.
- Revisión mensual del SOP.

**Fuentes:** [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) · [doc CLI](https://github.com/heygen-com/hyperframes/blob/main/docs/packages/cli.mdx) · [HyperFrames x HeyGen](https://help.heygen.com/en/articles/15001510-hyperframes-x-heygen) · [browser-use/video-use](https://github.com/browser-use/video-use) · [vibe-editing](https://github.com/davidcervinka/vibe-editing)
