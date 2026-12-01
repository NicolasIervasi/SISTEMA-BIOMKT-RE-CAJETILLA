# Kit de video BIOMKT — Instalación (la hace Claude)

Vos solo instalás Claude. Todo lo demás (Node, FFmpeg, HyperFrames, skills y una prueba) lo instala Claude solo.

## Paso 1 — Instalar Claude Code (lo único manual)

**Opción fácil (Windows y Mac):** instalar la app de escritorio de Claude desde https://claude.ai/download, iniciar sesión (plan Pro o Max) y usar la pestaña **Code**.

**Opción terminal:**
- **Mac:** abrir Terminal y pegar `curl -fsSL https://claude.ai/install.sh | bash`
- **Windows:** abrir PowerShell y pegar `irm https://claude.ai/install.ps1 | iex`

Después escribir `claude` e iniciar sesión.

## Paso 2 — Que Claude instale todo

1. Descomprimir este zip (ej. en `Documentos/kit-video-biomkt`).
2. Abrir Claude Code **en esa carpeta**:
   - App de escritorio: pestaña Code → elegir la carpeta.
   - Terminal: entrar a la carpeta y escribir `claude`.
3. Escribir:

> **Instalá el kit**

Claude lee `CLAUDE.md` (las instrucciones de instalación), detecta si es Windows o Mac, instala lo que falta, el plugin de HyperFrames, las 13 skills, y hace un video de prueba. Te va a pedir permiso antes de cada instalación: aceptá.

> En Mac puede pedir la contraseña de la compu (para Homebrew): se escribe en la terminal y no se ve mientras tipeás, es normal.

4. Cuando termine, cerrar y abrir Claude. Escribir `/` y deberían aparecer `video-express`, `hyperframes`, etc.

## Paso 3 — Primer cliente
`/crear-plantilla-cliente` y después leer el SOP (`SOP-edicion-video-claude.pdf`).

## Qué hay en el zip

| Archivo | Para qué |
|---|---|
| `CLAUDE.md` | Instrucciones que Claude sigue para instalar |
| `SOP-edicion-video-claude.pdf` | El SOP para leer |
| `SOP-edicion-video-claude.md`, `PROMPTS.md` | Lo mismo en texto |
| `skills/` | Las 13 skills |
| `plantillas/ejemplo-marca.json` | Modelo de kit de marca |
| `instalar.sh`, `instalar-windows.ps1` | Instalación manual, por si Claude no puede |

## Costos
HyperFrames, transcripción y render: gratis y locales. Claude: lo que consuma de tu plan (la instalación gasta poco).
