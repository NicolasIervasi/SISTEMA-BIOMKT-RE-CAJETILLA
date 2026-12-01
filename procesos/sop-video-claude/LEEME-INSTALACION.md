# Kit de video BIOMKT — Instalación

Qué hay en este zip:

| Archivo | Para qué |
|---|---|
| `SOP-edicion-video-claude.pdf` | El SOP completo para leer (incluye prompts y lista de skills) |
| `SOP-edicion-video-claude.md` / `PROMPTS.md` | Lo mismo en texto, para editar |
| `skills/` | Las 13 skills de la agencia (las usa Claude) |
| `plantillas/ejemplo-marca.json` | Modelo del kit de marca por cliente |
| `instalar.sh` | Instalador Mac / Linux |
| `instalar-windows.ps1` | Instalador Windows |

---

## Paso 1 — Programas (una vez por compu)

| Programa | Mac | Windows |
|---|---|---|
| **Node.js 22.19+** | Bajar LTS de https://nodejs.org | Igual |
| **FFmpeg** | Instalar Homebrew (https://brew.sh) y `brew install ffmpeg` | `winget install ffmpeg` |
| **Claude Code** | `npm install -g @anthropic-ai/claude-code` | Igual |
| Cuenta de Claude con plan Pro/Max o API | Al abrir `claude` la primera vez pide iniciar sesión | Igual |

Comprobar: `node -v` (22.19 o más), `ffmpeg -version`, `claude --version`.

## Paso 2 — Instalar el kit

1. Descomprimir el zip en una carpeta (ej. `Documentos/kit-video-biomkt`).
2. Abrir la terminal en esa carpeta.
3. Correr:
   - **Mac:** `bash instalar.sh`
   - **Windows:** `powershell -ExecutionPolicy Bypass -File instalar-windows.ps1`

Instala el plugin oficial de HyperFrames (motion graphics, subtítulos, render) y copia las 13 skills a `~/.claude/skills/`.

## Paso 3 — Probar

1. Crear una carpeta de prueba con un video corto grabado en `crudo/base.mp4`.
2. Abrir la terminal ahí y escribir `claude`.
3. Escribir `/video-express` y seguir las preguntas.
4. Si en Claude Code escribís `/` y aparecen `video-express`, `hyperframes`, etc., quedó todo instalado.

## Paso 4 — Primer cliente

`/crear-plantilla-cliente` con logo, colores, fuentes y 1–3 reels de referencia. Desde ahí, cada pieza sale de la plantilla (más rápido y gasta menos créditos).

---

## Costos
- HyperFrames: gratis (open source).
- Transcripción y render: en la compu, gratis.
- Claude: lo que consuma de tu plan. Ver sección "Cómo gastar pocos créditos" del SOP.

## Problemas comunes
| Problema | Solución |
|---|---|
| `claude: command not found` | Cerrar y abrir la terminal después de instalar; revisar Node |
| No aparecen las skills | Volver a correr el instalador y reiniciar Claude Code |
| Subtítulos en inglés o raros | Siempre `--language es` (lo hacen las skills) |
| Windows bloquea el script | Usar el comando con `-ExecutionPolicy Bypass` |

> Los comandos de HyperFrames siguen su documentación al 01/12/2026. Si algo cambió: `npx hyperframes --help`.
