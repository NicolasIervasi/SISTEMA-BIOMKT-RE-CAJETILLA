---
name: numeros-animados
description: Crea piezas o escenas con números y resultados animados (contadores, gráficos de barras/líneas, antes/después, porcentajes) para casos de éxito, ofertas o reportes. Usar cuando el mensaje principal es un dato.
---

# Números animados

## Pasos
1. Pedir los datos exactos y su fuente (no inventar ni redondear sin avisar).
2. Elegir forma: contador (1 número), barras (comparar), línea (evolución), antes/después (2 estados).
3. Usar bloques del catálogo (`npx hyperframes catalog --query chart`, ej. `data-chart`) o armarlo con `/hyperframes`.
4. Colores de `marca.json`; el número clave en color acento, grande, ≥ 2 s en pantalla.
5. Formato argentino: `1.250`, `12,5 %`, `$ 45.000`.
6. Puede ir como escena dentro de otra pieza o como video solo.

## Reglas
- Todo número mostrado debe estar en los datos que pasó el cliente.
