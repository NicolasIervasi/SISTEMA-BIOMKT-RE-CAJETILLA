---
name: produccion-completa
description: Produce todo el contenido de un período (semana o mes) de un cliente a partir de la estrategia y las carpetas con crudos e imágenes del equipo - reels, carruseles, historias y textos - usando el kit de diseño y, si está instalado, el kit de video. Usar cuando el pedido sea "acá está la estrategia y el material, hacé todo".
---

# Producción completa

## Estructura que arma el equipo
```
produccion/<cliente>/<AAAA-MM>/
├── estrategia.*        # PDF, doc, planilla o .md con las piezas del período
├── crudos/             # videos grabados (nombre libre; mejor <pieza>_<toma>.mp4)
├── fotos/              # imágenes para carruseles e historias
└── referencias/        # opcional
```

## Pasos
0. **Ideas (opcional, recomendado):** si la estrategia no trae ideas concretas para cada pieza o se pide, correr `ideas-virales` para el rubro del cliente y usar las mejores para completar el plan.
1. **Leer la estrategia** y armar `plan.md`: tabla pieza · fecha · formato (reel / carrusel / historias / ad) · tema · material asignado · skill · estado. Asignar crudos y fotos a cada pieza por nombre y, si hace falta, por miniaturas (sin analizar video completo).
2. **Faltantes:** listar piezas sin material suficiente (tomas o fotos que faltan) y seguir con el resto.
3. **Aprobación única:** mostrar `plan.md` con los guiones/textos de todas las piezas en un solo mensaje. El equipo corrige en bloque. (Una sola ronda = menos créditos.)
4. **Producir por formato, agrupado** (para reusar plantillas y renderizar en lote):
   - reels (solo si el **kit de video** está instalado; si no, dejarlos listados como pendientes) → `video-express` / `video-en-lote` / `reel-animado-desde-idea` / `clips-de-video-largo`;
   - carruseles → `carrusel-desde-imagenes`;
   - historias → `historias-desde-imagenes`;
   - ads → `variantes-hook-ads` + `multiformato`.
   Si el cliente no tiene plantillas, crearlas antes (`crear-plantilla-diseno`; para video, `crear-plantilla-cliente` del kit de video) y avisar que esa primera vez lleva más tiempo y créditos.
5. **Control:** en videos `qa-video-entrega` (kit de video); en diseños, `npx hyperframes check` + revisión de textos, precios y nombres.
6. **Entrega** en `produccion/<cliente>/<AAAA-MM>/entregas/`:
   ```
   01_<fecha>_<formato>_<tema>/   # video.mp4 o slide-01.png… o historia-01.png…
       descripcion.txt  portada.png  subtitulos.srt  notas.txt
   ```
   y `resumen.md`: tabla pieza · fecha · archivo · estado (✅ listo / ⚠️ revisar / ❌ falta material) · qué revisar a mano.

## Reglas de ahorro
- Una sola ronda de aprobación al principio; no pedir OK pieza por pieza.
- Usar plantillas con variables y render en lote siempre que se pueda.
- No mirar videos completos ni sacar capturas para revisar: lo revisa el equipo en las entregas.
- Si el período tiene más de ~15 piezas, procesar por semana y hacer `/clear` entre semanas (el `plan.md` guarda el estado).

## Reglas generales
- Solo material del equipo; nunca inventar tomas, fotos, datos ni testimonios.
- Todo lo que dependa de datos (precios, fechas, nombres) queda marcado ⚠️ en el resumen para revisión humana.
