# Kit de diseño BIOMKT (carruseles e historias) — instrucciones para Claude

Esta carpeta es el kit de diseño de la agencia. Si el usuario pide **"instalá el kit"** (o algo parecido), hacé toda la instalación vos, sin pedirle que corra comandos. Hablale en español simple, avisá cada paso en una línea y pedí permiso antes de instalar programas.

## Instalación

1. **Detectar sistema:** Windows (PowerShell) o Mac (zsh/bash). Usar los comandos de esa columna.

2. **Revisar qué falta:** `node -v` (≥ 22.19), `ffmpeg -version`, `git --version`.

3. **Instalar lo que falte:**

| Programa | Mac | Windows |
|---|---|---|
| Gestor de paquetes | Homebrew si falta: `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"` (pide la contraseña de la Mac: avisarle al usuario que la escriba en la terminal) | `winget` ya viene con Windows 10/11 |
| Node.js LTS | `brew install node` | `winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements` |
| FFmpeg | `brew install ffmpeg` | `winget install -e --id Gyan.FFmpeg --accept-package-agreements --accept-source-agreements` |
| Git | `xcode-select --install` o `brew install git` | `winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements` |

   En Windows, después de winget, recargar el PATH en la sesión:
   `$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")`
   Si aun así no aparece, pedirle al usuario que cierre y abra Claude y le diga "seguí con la instalación".

4. **Plugin oficial de HyperFrames:**
   `claude plugin marketplace add heygen-com/hyperframes` y `claude plugin install hyperframes@hyperframes`.

5. **Skills de la agencia:** copiar `skills/*` a la carpeta de skills del usuario:
   - Mac: `mkdir -p ~/.claude/skills && cp -r skills/* ~/.claude/skills/`
   - Windows: `New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills"; Copy-Item -Recurse -Force skills\* "$env:USERPROFILE\.claude\skills"`

6. **HyperFrames:** `npx -y hyperframes doctor`. Opcional: `npx -y hyperframes models install parakeet`.

7. **Prueba real** en una carpeta temporal:
   - `npx -y hyperframes init prueba-biomkt --resolution portrait --non-interactive`
   - `npx hyperframes snapshot prueba-biomkt --at 0.5`
   - Confirmar que se generó el PNG y borrar la carpeta de prueba.

8. **Cierre:** tabla ✅/❌ de cada paso. Decirle que reinicie Claude para que aparezcan las skills y que pruebe `/carrusel-desde-imagenes`. Si algo falló, explicar qué hacer en palabras simples.

- **Base de ideas:** copiar `base-ideas/` a la carpeta de trabajo del equipo (ej. `Documentos/biomkt/base-ideas/`) y avisar dónde quedó; ahí se va a ir llenando.

## Reglas
- No usar `sudo` salvo lo que pida Homebrew; nunca borrar nada fuera de la carpeta de prueba.
- Si un paso falla, intentar una vez otra forma (ej. instalador .msi/.pkg de nodejs.org) y si no, explicarlo.
- Para el uso del kit después de instalado, seguir `SOP-diseno-claude.md`.
