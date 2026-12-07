---
name: ideas-virales
description: Investiga qué está funcionando en Instagram (y TikTok) en el rubro del cliente y propone ideas de contenido con potencial viral (reels, carruseles, historias) alineadas a la estrategia. Combina la base de ideas por rubro de la agencia, búsqueda web de tendencias actuales y las referencias que guarda el equipo. Usar al planificar el mes o cuando se pidan "ideas virales para <rubro>".
---

# Ideas virales por rubro

## Fuentes (en este orden, de más barata a más cara)
1. **Base de la agencia:** `base-ideas/<rubro>.md` (formatos que ya funcionaron, hooks, temas, qué no funciona). Si no existe, crearla desde `base-ideas/_plantilla.md`.
2. **Referencias del equipo:** capturas o videos guardados en `referencias/` (posteos virales que vieron). Instagram no deja que Claude lo navegue solo: lo que el equipo guarda es la mejor fuente.
3. **Búsqueda web** (WebSearch, máx. ~5 búsquedas por pedido): tendencias del rubro en Instagram/TikTok del último mes, audios y formatos en tendencia, notas de "trends" de la semana, cuentas referentes del rubro en Argentina/LatAm, Google Trends del tema, TikTok Creative Center si está accesible. Si una página pide login, no insistir.

## Pasos
1. Leer estrategia del cliente (objetivo, público, pilares, tono) y `marca.json`.
2. Leer la base del rubro y las referencias nuevas.
3. Buscar en la web lo actual (solo si la base tiene más de 30 días sin actualizar o se pidió explícitamente).
4. Proponer **10 ideas** en tabla:

| # | Idea | Formato (reel / carrusel / historias) | Hook (≤ 8 palabras) | Por qué puede funcionar | Patrón viral | Pilar de la estrategia | Material necesario | Esfuerzo (bajo/medio/alto) |

   Patrones a usar: error común, mito vs. realidad, antes/después, lista "3 cosas", detrás de escena, POV, tutorial rápido, comparación, opinión polémica (sin ofender), storytelling de cliente, trend adaptado, reacción, desafío, pregunta al público.
5. Marcar las 3 mejores (más potencial × menos esfuerzo × más alineadas al objetivo).
6. **Actualizar la base:** agregar a `base-ideas/<rubro>.md` las tendencias y patrones nuevos con fecha y fuente. Así la próxima vez se busca menos.

## Reglas
- Toda tendencia citada lleva fuente (link) o "observado en referencias del equipo". No inventar números de vistas ni datos.
- Adaptar trends a la marca, no copiar contenido de otras cuentas (ver `idea-desde-referencia` del kit de video para replicar estilos).
- Nada que choque con el tono del cliente, ni temas sensibles para el rubro (salud: no prometer resultados; finanzas: no asegurar ganancias).
- Audios en tendencia: sugerirlos por nombre; se ponen al publicar desde la app (por derechos).
