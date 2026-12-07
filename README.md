# SISTEMA BIOMKT — RE CAJETILLA

Repositorio de guiones y material audiovisual.

## Guiones

| # | Título | Formato | Archivo |
|---|--------|---------|---------|
| 1 | Post-entreno: el batido de proteína no es obligatorio | Reel · hablando a cámara | [texto](guiones/guion-01-post-entreno-batido-proteina.md) · [visual](guiones/guion-01-post-entreno-visual.html) |

## Calendario

- [`calendario/calendario-pau-nutri-sep-oct-2026.html`](calendario/calendario-pau-nutri-sep-oct-2026.html) — versión simple para Pau: las 14 piezas (09/09 → 21/10 2026) con día, formato, tema y qué falta de cada una. Sin métricas ni jerga interna — el análisis de la grilla (mezcla de formatos, cadencia, ejes) está en el historial de git.

## Procesos

- [`procesos/procesos-eventos-audiovisual.html`](procesos/procesos-eventos-audiovisual.html) — eventos y contenido audiovisual en el formato del PDF de servicios (Garet / violeta #635BA7). Fuente del PDF `Procesos-Eventos-y-Contenido-Audiovisual.pdf`.
- [`procesos/proceso-eventos.html`](procesos/proceso-eventos.html) — cómo se arma un evento, en ocho pasos: del cuestionario inicial al anuncio, con el lugar como paso bisagra.
- [`procesos/sop-video-claude/`](procesos/sop-video-claude/SOP-edicion-video-claude.md) — SOP de video con Claude + HyperFrames para piezas simples: 4 plantillas por cliente, flujos (pieza simple, lote desde planilla, clips de video largo, ads, multiformato, sin crudo, ideas de referencia), 13 skills que se combinan en recetas, guía para gastar pocos créditos, [banco de prompts](procesos/sop-video-claude/PROMPTS.md) e instalador. Kit para instalar: [zip](procesos/sop-video-claude/kit-video-biomkt.zip) · versión [PDF](procesos/sop-video-claude/SOP-edicion-video-claude.pdf).
- [`procesos/sop-diseno-claude/`](procesos/sop-diseno-claude/SOP-diseno-claude.md) — kit aparte para carruseles e historias con Claude + HyperFrames: plantillas por cliente, 5 skills (`crear-plantilla-diseno`, `carrusel-desde-imagenes`, `historias-desde-imagenes`, `ideas-virales`, `produccion-completa`) y base de ideas por rubro, instalación hecha por Claude. [zip](procesos/sop-diseno-claude/kit-diseno-biomkt.zip) · [PDF](procesos/sop-diseno-claude/SOP-diseno-claude.pdf).

## Apps

- [`logistica-guemes/`](logistica-guemes/) — **Cuadra**, despacho de reparto para Mar del Plata, zona Güemes: pedidos dentro de un radio de 11 cuadras (1 cuadra = 100 m), reparto automático entre repartidores con rutas óptimas por calles reales, modo repartidor para el celular (con link de ruta por WhatsApp), tarifas por anillo y métricas. Estático, sin build: se sirve con `python3 -m http.server` o se publica en Netlify. En vivo: https://cuadra-guemes.netlify.app. Detalle, estructura y límites en su [README](logistica-guemes/README.md).

- [`red-empresas-mdp/`](red-empresas-mdp/) — **Red Empresas MDP**, piloto que reúne lo que publican UCIP, ATICMA y Producto Local (cursos, rondas, convocatorias, beneficios, datos del sector) y lo ordena para cada empresa por rubro e intereses: "cierra pronto", agenda con paso al calendario del celular, panel de carga y estadísticas anónimas con informe de alcance por cámara. Contenido inicial real, relevado el 15/10/2026. Estático + funciones de Netlify con Blobs, mismo esquema que Cuadra; `node scripts/dev.mjs` la corre completa en local. Detalle, fuentes, legal y límites en su [README](red-empresas-mdp/README.md).

## Estructura

- `guiones/` — un archivo por guion, numerado (`guion-NN-slug.md`). Cada guion incluye formato, por qué funciona, el guion completo (gancho, desarrollo, CTA, cierre) e indicaciones de producción.
- `guiones/guion-NN-*-visual.html` — versión visual de rodaje del mismo guion: línea de tiempo, beats con timecode y encuadre, textos en pantalla, placas gráficas y guion corrido para teleprompter. Se publica como Artifact para compartir con el equipo de producción.
- `procesos/` — procesos internos del equipo, un archivo por proceso.
- `calendario/` — planificación por período. Cada posteo es un bloque `.fila` en el HTML: día, formato, tema y estado (`e-listo`, `e-falta`, `e-sin`).
- `logistica-guemes/` — app de reparto (módulos ES, CSS y tests). El centro y las tarifas por defecto están en `js/config.js`.
