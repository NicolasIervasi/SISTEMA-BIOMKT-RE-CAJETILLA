---
name: calendario-a-produccion
description: Toma el calendario de contenido del mes (de calendario/ o una planilla) y arma el plan de producción de video: plantilla por pieza, guion, tomas a grabar agrupadas por día de rodaje y lotes posibles. Usar al inicio de cada mes.
---

# Calendario → producción

## Pasos
1. Leer el calendario (archivo en `calendario/`, planilla o lista pegada).
2. Por pieza de video: asignar plantilla (A/B/C/D), skill a usar (`video-express`, `video-en-lote`, `fotos-a-video`, `clips-de-video-largo`), y generar el guion con `brief-a-guion-video`.
3. Armar **lista de rodaje** agrupada: todas las tomas de un mismo lugar/vestuario juntas, con nombre de archivo esperado (`<pieza>_<beat>_t1.mp4`).
4. Detectar lotes (piezas iguales con distinto texto) y clips posibles de videos largos.
5. Output `produccion-<mes>.md`: tabla pieza · fecha publicación · plantilla · skill · tomas · estado; y la lista de rodaje para el filmmaker.
