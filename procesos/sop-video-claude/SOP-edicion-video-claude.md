# SOP: edición de video con Claude + HyperFrames (piezas simples)

**Agencia:** BIOMKT · **Versión:** 2.0 · **Fecha:** 01/12/2026
**Para qué:** reels, historias y ads cortos **simples** (persona a cámara + textos + subtítulos + CTA). Se busca velocidad, no piezas de autor. Las piezas complejas se siguen editando a mano.

> 📌 **Los crudos los graba el equipo.** Claude no genera material de cámara. Trabaja sobre lo que está en `crudo/`: lo corta, lo transcribe, le pone gráficos encima y lo subtitula.

---

## 0. Por qué esto acorta tiempos

HyperFrames (open source, de HeyGen) arma el video como una página HTML y lo renderiza a MP4. Ya trae casi todo lo que antes hacíamos a mano:

| Antes (a mano) | Con HyperFrames |
|---|---|
| Transcribir y pasar subtítulos | `init --video` transcribe con Whisper y **pone los subtítulos solo** |
| Armar textos animados desde cero | Biblioteca de ~450 bloques listos (`catalog` / `add`) |
| Revisar safe zones a ojo | `check --safe-zone reels` lo revisa automático |
| Exportar SRT aparte | `transcribe --to srt` |
| Rehacer la pieza para otro cliente | Plantilla + archivo de variables (`--variables-file`) |

**La regla que más tiempo ahorra:** no hacer piezas nuevas. Hacer **3–4 plantillas por cliente** y que Claude solo cambie textos, crudo y colores.

---

## 1. Setup (una vez por compu, ~20 min)

```bash
# Requisitos: Node 22.19+ y FFmpeg
node -v && ffmpeg -version

# Skills oficiales de HyperFrames dentro de Claude Code
claude plugin marketplace add heygen-com/hyperframes
claude plugin install hyperframes@hyperframes

# Motor de transcripción más rápido (opcional)
npx hyperframes models install parakeet

# Diagnóstico
npx hyperframes doctor
```

Después copiar nuestras skills a la carpeta de skills de Claude:
```bash
cp -r procesos/sop-video-claude/skills/* ~/.claude/skills/
```

> Fijar la versión cuando una plantilla quede aprobada (`npx hyperframes@X.Y.Z ...`): una versión nueva puede cambiar cómo se renderiza.

### Kit de marca por cliente (una vez por cliente, ~30 min)
`plantillas/<cliente>/marca.json` — ver ejemplo en [`plantillas/ejemplo-marca.json`](plantillas/ejemplo-marca.json). Fuentes en archivo local (`.woff2`), nunca de internet: el render no tiene que depender de la red.

---

## 2. Las 4 plantillas base (cubren ~80 % de lo simple)

| Plantilla | Qué es | Duración |
|---|---|---|
| **A · Talking head** | Persona a cámara + subtítulos + 2–3 textos clave + CTA | 15–45 s |
| **B · Tips / lista** | Talking head + numeración "1/3, 2/3, 3/3" en pantalla | 20–40 s |
| **C · Promo / oferta** | B-roll del cliente + precio/oferta grande + CTA | 6–15 s |
| **D · Testimonio** | Cliente hablando + nombre (lower third) + estrellas + logo | 15–30 s |

La primera pieza de cada tipo y cliente se hace completa con Claude (~2 h). Desde ahí se guarda como plantilla y las siguientes salen en **30–45 min**.

---

## 2b. Motion graphics: skills oficiales de HyperFrames

No hacemos una skill propia de motion. Los gráficos animados los arman las **skills oficiales**, que vienen con el plugin del setup:

| Skill oficial | Para qué la usamos |
|---|---|
| `/hyperframes` | Crear y editar la animación: textos que entran, zooms, transiciones, números que suben, CTA |
| `/hyperframes-registry` | Buscar e instalar bloques listos del catálogo (subtítulos, lower thirds, overlays de redes, gráficos) |
| `/style-sampling` | Copiar el estilo visual de una referencia (colores, tipografía, ritmo) para armar la plantilla del cliente |
| `/reverse-any-video` | Pasarle un reel de referencia y que lo reconstruya como composición editable |
| `/media-use` | Conseguir efectos de sonido (whoosh, pop) y otros recursos para la pieza |
| `/hyperframes-cli` | Correr preview, chequeos y render |

**Cómo se reparte el trabajo:**
- Nuestras skills (`brief-a-guion-video`, `video-express`, `qa-video-entrega`) dicen **qué** va: guion, plantilla, marca, crudos, reglas de calidad.
- Las oficiales resuelven **cómo** se anima.

Ejemplos de pedidos:
- *"/hyperframes en 0:03 hacé entrar '3 errores' palabra por palabra con rebote, color acento de `marca.json`."*
- *"/hyperframes-registry buscame 5 lower thirds para reels y aplicá el que mejor vaya con la marca."*
- *"/reverse-any-video `referencias/reel-que-gusto.mp4`: armalo como plantilla con nuestros colores y fuentes."*

> Los nombres de las skills son los que figuran en el repo oficial al 01/12/2026. Si alguna cambia de nombre, `/plugin` en Claude Code muestra las instaladas.

---

## 2c. "Quiero algo como este video" (referencias de internet)

Sí: cualquier video de internet que les guste (animado o una idea de edición) se puede usar como punto de partida, con la skill `idea-desde-referencia`, que usa `/reverse-any-video` por dentro.

**Cómo:**
1. Descargar el video y guardarlo en `referencias/`. Si la red no deja descargar, grabar la pantalla. Claude no baja videos de Instagram o TikTok.
2. Correr `/idea-desde-referencia referencias/<video>.mp4 cliente=<cliente>`.
3. Claude devuelve una ficha (por qué funciona, estructura, qué se puede y qué no), la reconstruye editable y la adapta con nuestros crudos, marca, textos y música.

**Qué sale bien:** textos animados, ritmo de cortes, zooms, transiciones, subtítulos estilo trend, overlays, gráficos, animación 2D tipo motion.
**Qué no o a medias:** 3D complejo, efectos visuales pesados, recortes de personas cuadro a cuadro, y obviamente el material grabado del otro (eso lo reemplazan nuestros crudos).

**Límite legal y de marca:** se toma la idea, el estilo y el ritmo. No se usan imágenes, música, logos, personajes ni textos de la referencia, y el resultado no tiene que parecer la pieza de otra marca.

---

## 3. Flujo express (pieza con plantilla existente)

| # | Paso | Quién | Tiempo |
|---|---|---|---|
| 1 | Grabar y subir crudos a `crudo/` (nombre `beat_toma`, ej. `hook_t2.mp4`) | Filmmaker | — |
| 2 | Brief en 5 líneas → `/brief-a-guion-video` | CM | 5 min |
| 3 | `/video-express` (corte + subtítulos + textos + CTA) | Editor | 10–15 min |
| 4 | Revisión en el preview y 1–2 pedidos de ajuste | Editor | 10 min |
| 5 | `/qa-video-entrega` (chequeos + render final + SRT) | Editor | 5–10 min |
| | **Total** | | **≈ 30–45 min** |

### Paso 3 en detalle (lo hace la skill, para entender qué pasa)
```bash
# Crea el proyecto, transcribe y pone los subtítulos
npx hyperframes init <cliente>-<fecha>-<slug> --video crudo/base.mp4 --resolution portrait --non-interactive --language es --model small
cd <cliente>-<fecha>-<slug>
npx hyperframes preview
```
Claude aplica la plantilla del cliente, corta silencios y muletillas usando la transcripción, ubica los textos clave en los momentos exactos en que se dicen y agrega el CTA final.

> El idioma va siempre en `--language es` con un modelo multilenguaje (`small`, `medium`, `large-v3`). Los que terminan en `.en` son solo para inglés.

### Revisión rápida (borrador)
```bash
npx hyperframes render --quality draft --output renders/revision.mp4
```

### Render final
```bash
npx hyperframes lint && npx hyperframes check --safe-zone reels
npx hyperframes render --quality high --output renders/<cliente>_<slug>_9x16_v1.mp4
npx hyperframes transcribe crudo/base.mp4 --language es --to srt -o renders/<cliente>_<slug>.srt
```

---

## 4. Cómo pedirle cambios a Claude (prompts que funcionan)

Cortos, con tiempo y un solo cambio por línea:

- *"En 0:04 el texto '3 errores' que entre más grande y con rebote."*
- *"Subí los subtítulos 100 px, tapan el logo de la remera."*
- *"Sacá el segundo 0:12 a 0:15, se repite la idea."*
- *"El CTA que diga 'Reservá por WhatsApp' y dure 3 s."*
- *"Cambiá solo esto. No toques nada más y decime qué cambiaste."*

Para armar la plantilla la primera vez (con las skills oficiales del §2b):
- *"Mostrame del catálogo 5 bloques de captions y 5 de lower thirds que sirvan para reels. Elegí los que mejor vayan con `marca.json`."*
- *"Pasá todos los textos, colores y tiempos a un archivo de variables así la próxima pieza solo cambio eso."*

---

## 5. Reglas de calidad (las chequea `/qa-video-entrega`)

- Mensaje claro en los primeros **2 s**. Sin logo al inicio.
- Máx. **6 palabras** por texto, mínimo **1,5 s** en pantalla.
- Nada importante fuera de la safe zone (`check --safe-zone reels`).
- Solo colores y fuentes de `marca.json`.
- Subtítulos siempre (la mayoría mira sin sonido) + SRT para subir nativo.
- Volumen de voz parejo y sin saturar. Música bien debajo de la voz.
- Revisar a mano: **nombres propios, precios y fechas** en subtítulos. Whisper se equivoca justo ahí.

---

## 6. Cuándo NO usar este flujo

- Piezas con mucho montaje creativo, colorimetría o sincronía musical fina.
- Material en HEVC/ProRes muy pesado sin tiempo para el proxy.
- Cuando el cliente pide algo que no entra en ninguna de las 4 plantillas: se hace a mano o se crea una plantilla nueva si se va a repetir.

---

## 7. Errores comunes

| Problema | Solución |
|---|---|
| Subtítulos con palabras en inglés o raras | Faltó `--language es` o se usó modelo `.en` |
| Claude inventa tomas o B-roll | Recordar: solo lo que está en `crudo/`; que liste lo que falta |
| Colores o fuentes distintos a la marca | Pedir que use `marca.json`; fuentes locales |
| Cambios de más en correcciones | Siempre "cambiá solo esto y decime qué cambiaste" |
| El render tarda mucho | Revisar con `--quality draft`; final solo una vez |
| Otro render sale distinto | Fijar versión de HyperFrames en la plantilla |

---

## 8. Mejora continua

- Cada pieza aprobada que sirva → se guarda en `plantillas/<cliente>/`.
- Prompts que funcionaron → se suman a §4.
- Medir el tiempo real de las primeras 10 piezas y ajustar la tabla del §3.

**Fuentes:** [repo oficial heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) · [HyperFrames x HeyGen](https://help.heygen.com/en/articles/15001510-hyperframes-x-heygen)
