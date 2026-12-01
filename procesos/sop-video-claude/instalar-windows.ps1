# Kit de video BIOMKT — instalador para Windows.
# Uso: clic derecho en esta carpeta > "Abrir en Terminal" y correr:
#   powershell -ExecutionPolicy Bypass -File instalar-windows.ps1
$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot
foreach ($c in "node","ffmpeg","claude") {
  if (-not (Get-Command $c -ErrorAction SilentlyContinue)) {
    Write-Host "Falta $c. Ver LEEME-INSTALACION.md, paso 1." -ForegroundColor Red; exit 1 }
}
claude plugin marketplace add heygen-com/hyperframes
claude plugin install hyperframes@hyperframes
$dest = "$env:USERPROFILE\.claude\skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Recurse -Force "skills\*" $dest
npx -y hyperframes doctor
Write-Host "Listo. Abri Claude Code y proba: /video-express" -ForegroundColor Green
