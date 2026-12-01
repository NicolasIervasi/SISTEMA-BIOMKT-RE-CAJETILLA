# SOP — Edición de video con Claude (Motion Graphics + HyperFrames)

**Agencia:** BIOMKT · **Versión:** 1.0 · **Fecha:** 01/12/2026
**Dueño del proceso:** Dirección audiovisual · **Aplica a:** reels, shorts, TikTok, ads, piezas de marca

---

## 1. Objetivo

Estandarizar cómo el equipo usa Claude (Claude Code) para pasar de **material crudo (grabado por la agencia) + brief** a **video final con motion graphics**, usando **HyperFrames** como motor: las piezas se escriben como composiciones HTML/CSS/JS (animadas con GSAP) y se renderizan a MP4. Claude escribe y corrige el código; el editor dirige, revisa y aprueba.

> 📌 **Los crudos los graba y aporta el equipo.** Claude no genera ni inventa material de cámara: trabaja siempre sobre los archivos que le damos (corta, ordena, anima encima y subtitula).

**Por qué HyperFrames:** todo es texto (HTML), así que Claude lo edita directo, se versiona en git, se reutiliza como plantilla de marca y se renderiza igual siempre.

> ⚠️ Los comandos de HyperFrames de este SOP siguen la doc pública al momento de escribirlo. Antes del primer uso, correr `npx hyperframes --help` y ajustar si cambió algo.

---

## 2. Roles

| Rol | Responsabilidad |
|---|---|
| **Estratega / CM** | Brief, objetivo, CTA, aprobación de guion |
| **Filmmaker / productor** | Graba los crudos y los sube a `02-crudo/` con nombres ordenados |
| **Editor (operador de Claude)** | Corre las skills, dirige a Claude, corte de crudo, revisión visual |
| **Diseñador** | Kit de marca (colores, tipografías, logos, lower thirds base) |
| **Cliente** | Aprobación en 2 rondas máximo |

---

## 3. Stack y setup (una sola vez)

1. **Node 22+**, **FFmpeg** y **Claude Code** instalados.
2. Crear proyecto base de la agencia:
   ```bash
   npx hyperframes init biomkt-video
   cd biomkt-video
   ```
3. Copiar las skills de esta carpeta a `.claude/skills/` del proyecto:
   ```bash
   cp -r ../procesos/sop-video-claude/skills/* .claude/skills/
   ```
4. Crear `brand/` con un archivo por cliente: `brand/<cliente>.json` (colores, tipografías, logo, tono, safe zones). Ejemplo:
   ```json
   {
     "cliente": "pau-nutri",
     "colores": { "primario": "#635BA7", "acento": "#F2C14E", "fondo": "#0E0E12", "texto": "#FFFFFF" },
     "tipografias": { "titulo": "Garet", "cuerpo": "Inter" },
     "logo": "brand/assets/pau-logo.svg",
     "tono": "cercano, sin jerga, con humor suave",
     "formato_default": "1080x1920"
   }
   ```
5. Agregar un `CLAUDE.md` en la raíz con: "Usar siempre `brand/<cliente>.json`. Nunca inventar colores ni tipografías. Respetar safe zones 9:16 (arriba 220px, abajo 380px)."

### Estructura de carpetas por pieza
```
proyectos/<cliente>/<AAAA-MM-DD>-<slug>/
├── 00-brief.md
├── 01-guion.md
├── 02-crudo/          # crudos que graba la agencia (no va a git si es pesado)
├── 03-transcripcion.json
├── 04-composicion/    # index.html + escenas HyperFrames
├── 05-render/         # MP4 de revisión y final
└── 06-feedback.md
```

---

## 4. Flujo paso a paso

### Paso 1 — Brief → guion de edición  ·  skill `brief-a-guion-video`
- Input: brief del cliente, guion (si ya existe en `guiones/`), duración y plataforma.
- Output: `01-guion.md` con tabla de beats: timecode · texto hablado · texto en pantalla · gráfico · transición · música/SFX.
- ✅ **Gate:** estratega aprueba el guion antes de tocar motion.

### Paso 2 — Ingesta y corte de crudo
- El filmmaker deja los crudos en `02-crudo/` (nombre: `<beat>_<toma>.mp4`, ej. `hook_t2.mp4`). Claude no crea material: solo usa estos archivos.
- Transcribir el crudo (Whisper local o la herramienta de la agencia) → `03-transcripcion.json` con timestamps por palabra.
- Pedirle a Claude el corte:
  > *"Con la transcripción y el guion aprobado, armá la lista de cortes (EDL) quitando silencios >0,4 s, muletillas y tomas repetidas. Quedate con la mejor toma de cada beat. Devolvé los comandos ffmpeg para generar `base.mp4`."*
- Editor revisa `base.mp4` (ritmo, que no se corten palabras).

### Paso 3 — Motion graphics en HyperFrames  ·  skill `motion-graphics-hyperframes`
- Claude genera `04-composicion/index.html` con el video base como capa y encima: hook animado, textos clave, lower thirds, iconos, B-roll, CTA y logo final.
- Preview en vivo:
  ```bash
  npx hyperframes preview
  ```
- Iterar con prompts cortos y concretos (ver §6).

### Paso 4 — Subtítulos dinámicos  ·  skill `subtitulos-dinamicos`
- Desde `03-transcripcion.json`, Claude crea la capa de subtítulos palabra por palabra con resaltado de keywords en color acento.

### Paso 5 — Render de revisión
```bash
npx hyperframes render --output 05-render/v1-revision.mp4
```
- Enviar al cliente (ronda 1). Anotar feedback en `06-feedback.md` con timecodes.

### Paso 6 — Correcciones
> *"Aplicá los cambios de `06-feedback.md` uno por uno. No toques nada que no esté listado. Al final listá qué cambiaste y en qué escena."*

### Paso 7 — QA y entrega  ·  skill `qa-video-entrega`
- Checklist automático + revisión humana. Render final por plataforma (9:16, 1:1, 16:9 si aplica).
- Nombrar: `<cliente>_<slug>_<formato>_v<N>_FINAL.mp4`.
- Commit de la composición (no del MP4 pesado) para reutilizar como plantilla.

---

## 5. Biblioteca de skills

| Skill | Cuándo | Entrega |
|---|---|---|
| `brief-a-guion-video` | Inicio de pieza | Guion de edición por beats |
| `motion-graphics-hyperframes` | Paso 3 | Composición HTML animada |
| `subtitulos-dinamicos` | Paso 4 | Capa de subtítulos |
| `qa-video-entrega` | Antes de enviar | Checklist + renders finales |

Cómo invocar en Claude Code: `/motion-graphics-hyperframes cliente=pau-nutri pieza=2026-12-03-batido`.

Las skills completas están en [`skills/`](skills/).

---

## 6. Banco de prompts

### Hooks (primeros 2 s)
- *"Hacé que la primera frase entre palabra por palabra con scale 1.4→1 y un shake leve en la palabra clave. Fondo con zoom lento 1→1.08."*
- *"Agregá un contador numérico que vaya de 0 a {N} en 0,8 s con el número en color acento."*

### Textos y lower thirds
- *"Lower third con nombre y rol, entra desde la izquierda con máscara, dura 3 s, sale con fade. Usá el template de marca."*
- *"Cada vez que diga un dato, mostralo en una tarjeta grande centrada arriba, con pop-in y sombra suave."*

### Ritmo y transiciones
- *"Sincronizá los cortes de B-roll con los beats de la música (BPM {X}). Transiciones tipo whip pan de 6 frames."*
- *"Poné un punch-in de zoom 1.15 en cada énfasis marcado con ** en el guion."*

### CTA y cierre
- *"Últimos 2 s: CTA '{texto}' con flecha animada hacia abajo y logo que entra con draw-on."*

### Corrección
- *"La escena 3 está muy cargada. Dejá un solo elemento en pantalla a la vez y alargá cada uno 10 frames."*
- *"Verificá que ningún texto quede fuera de las safe zones 9:16. Listá los que lo violan y corregilos."*

### Reutilización
- *"Convertí esta composición en plantilla: extraé textos, colores y duraciones a variables en `template.json` para cambiar de cliente sin tocar el HTML."*

---

## 7. Estándares de calidad

- **Hook:** mensaje claro en ≤ 2 s, sin logo al inicio.
- **Texto en pantalla:** máx. 6 palabras por bloque, legible 1,5 s mínimo.
- **Safe zones 9:16:** nada importante en los 220 px superiores ni en los 380 px inferiores.
- **Audio:** voz a −14 LUFS integrados, música −20 a −24 bajo voz.
- **Marca:** solo colores/tipos del `brand/<cliente>.json`.
- **Accesibilidad:** subtítulos siempre (80 % se ve sin sonido).
- **Duración:** reels 15–45 s; ads 6/15/30 s.

---

## 8. Tiempos objetivo (SLA interno)

| Etapa | Tiempo |
|---|---|
| Guion de edición | 30 min |
| Corte de crudo | 30–45 min |
| Motion + subtítulos | 1–2 h |
| Ronda de correcciones | 30 min |
| QA + exportes | 20 min |
| **Total por reel** | **≈ 3–4 h** |

---

## 9. Errores comunes

| Problema | Solución |
|---|---|
| Claude propone B-roll o tomas que no existen | Indicarle que use solo lo que está en `02-crudo/` y que liste lo que falta para que el equipo lo grabe |
| Claude inventa colores/tipos | Recordarle `brand/<cliente>.json`; está en `CLAUDE.md` |
| Animaciones desfasadas del audio | Usar timestamps de la transcripción, no estimaciones |
| Render lento | Bajar a preview 540p para revisión; render full solo al final |
| Cambios "de más" en correcciones | Pedir siempre "no toques nada que no esté listado" |
| Fuentes no cargan en render | Fuentes locales en `brand/fonts/` con `@font-face` |

---

## 10. Mejora continua

- Cada pieza aprobada se guarda como plantilla en `templates/<tipo>/`.
- Los prompts que funcionaron bien se suman a §6.
- Revisión mensual del SOP con el equipo.
