#!/usr/bin/env bash
# Instala el kit de video BIOMKT en esta compu. Correr desde la raíz del repo.
set -e
command -v node >/dev/null || { echo "Falta Node 22.19+ (https://nodejs.org)"; exit 1; }
command -v ffmpeg >/dev/null || { echo "Falta FFmpeg (mac: brew install ffmpeg)"; exit 1; }
claude plugin marketplace add heygen-com/hyperframes || true
claude plugin install hyperframes@hyperframes || true
mkdir -p ~/.claude/skills
cp -r procesos/sop-video-claude/skills/* ~/.claude/skills/
mkdir -p ~/.claude/agents
cp procesos/sop-video-claude/agentes/*.md ~/.claude/agents/
npx -y hyperframes doctor || true
echo "Listo. Abrí Claude Code y pedí: usá el agente director-video para <pedido>"
