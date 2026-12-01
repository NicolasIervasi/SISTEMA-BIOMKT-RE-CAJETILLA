#!/usr/bin/env bash
# Kit de video BIOMKT — instalador para Mac / Linux.
# Uso: abrir la Terminal en esta carpeta y correr:  bash instalar.sh
set -e
cd "$(dirname "$0")"
echo "1/5 Revisando Node y FFmpeg..."
command -v node >/dev/null || { echo "❌ Falta Node.js 22.19 o más nuevo: https://nodejs.org (versión LTS)"; exit 1; }
command -v ffmpeg >/dev/null || { echo "❌ Falta FFmpeg. Mac: brew install ffmpeg"; exit 1; }
command -v claude >/dev/null || { echo "❌ Falta Claude Code: npm install -g @anthropic-ai/claude-code"; exit 1; }
echo "2/5 Instalando plugin oficial de HyperFrames..."
claude plugin marketplace add heygen-com/hyperframes || true
claude plugin install hyperframes@hyperframes || true
echo "3/5 Copiando skills de la agencia..."
mkdir -p ~/.claude/skills && cp -r skills/* ~/.claude/skills/
echo "4/5 Preparando HyperFrames..."
npx -y hyperframes doctor || true
echo "5/5 Opcional: transcripción más rápida"
npx -y hyperframes models install parakeet || echo "(se puede saltear)"
echo "✅ Listo. Abrí Claude Code y probá: /video-express"
