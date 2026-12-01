---
name: video-en-lote
description: Genera muchos videos de una sola plantilla a partir de una planilla (Google Sheets, CSV o Excel): una fila = un video. Para ofertas, productos, menús, propiedades, fechas de eventos, tips. Usar cuando haya que hacer varias piezas iguales con distintos textos/fotos/crudos.
---

# Video en lote

## Inputs
- Plantilla con variables en `plantillas/<cliente>/<tipo>/` (si no existe → `crear-plantilla-cliente`).
- Planilla: Google Sheets (conector), `.csv` o `.xlsx`. Columnas = ids de variables + `archivo` (nombre de salida).

## Pasos
1. Leer las variables declaradas en `data-composition-variables`. Avisar si a la planilla le faltan columnas o le sobran.
2. Validar fila por fila: textos ≤ 6 palabras donde corresponda, precios con formato `$ 12.500`, rutas de fotos/crudos que existan. Listar errores antes de renderizar.
3. Generar `lote.json` con forma `{ "rows": [ {..variables fila 1..}, ... ] }`.
4. Probar la fila 1 en borrador: `npx hyperframes render --variables-file fila1.json --quality draft`.
5. Con OK del editor: `npx hyperframes render --batch lote.json --strict-variables --batch-concurrency 2 --quality high`. (Revisar con `npx hyperframes render --help` cómo nombra cada salida y renombrar con la columna `archivo` si hace falta.)
6. Revisar 3 videos al azar + todos los que tengan textos largos.
7. Entregar tabla: fila · archivo · estado.

## Reglas
- Nunca renderizar todo sin la prueba de la fila 1.
- Si una fila falla, seguir con el resto y reportarla.
