# Banco de prompts: video con Claude + HyperFrames

Reemplazar lo que está entre `<>`. Cerrar los pedidos de ajuste con **"Cambiá solo esto y decime qué cambiaste."**

## Ahorro
- *Hacé estos 3 cambios juntos: 1) … 2) … 3) … Cambiá solo esto, no hagas capturas.*
- *Completá la plantilla A con este guion y renderizá borrador. No me expliques el código.*

## Arranque de pieza
- `/brief-a-guion-video` *cliente=<cliente>, objetivo=<reservas>, plantilla=A, CTA="<Reservá por WhatsApp>". Crudos en crudo/: hook_t1, hook_t2, desarrollo_t1, cierre_t1.*
- `/video-express` *proyecto <carpeta>, plantilla A de <cliente>, guion en guion.md.*

## Hook (primeros 2 s)
- *Que la primera frase entre palabra por palabra con rebote y la palabra clave en color acento.*
- *Arrancá directo en la frase "<frase>", sacá todo lo anterior.*
- *Contador de 0 a <N> en 0,8 s arriba del sujeto.*
- *Zoom lento de 1 a 1,08 durante el hook.*

## Textos y gráficos
- *En <0:07> mostrá "<texto>" como tarjeta centrada arriba, entra con pop.*
- *Lower third con "<Nombre> · <rol>" de 0:01 a 0:04.*
- *Cada palabra marcada con ** en el guion: punch-in de zoom 1,12.*
- */hyperframes-registry buscame 5 lower thirds / captions para reels y aplicá el que vaya con la marca.*
- *Agregá el overlay de "seguir" de Instagram en los últimos 3 s.*

## Ritmo y corte
- *Sacá silencios de más de 0,4 s y muletillas (eh, este, bueno).*
- *Sacá de <0:12> a <0:15>, se repite.*
- *Usá la toma 2 del hook en vez de la 1.*
- *Cortá los B-roll en los golpes de la música (`hyperframes beats`).*

## Subtítulos
- *Subtítulos de 3 palabras, palabra activa en color acento.*
- *Subí los subtítulos <100> px, tapan <el producto>.*
- *Corregí en subtítulos: "<palabra mal>" → "<palabra bien>" en toda la pieza.*

## CTA y cierre
- *Últimos 3 s: CTA "<texto>" con flecha hacia abajo y logo que se dibuja.*

## Lote
- `/video-en-lote` *plantilla C de <cliente>, planilla <link o archivo>. Probá la fila 1 y esperá mi OK.*
- *¿Qué columnas le faltan a la planilla para esta plantilla?*

## Clips
- `/clips-de-video-largo` *crudo/<vivo>.mp4, cliente <cliente>. Proponé 6 momentos de 20–45 s.*
- *Hacé los clips 1, 3 y 5 con la plantilla A.*

## Ads
- `/variantes-hook-ads` *pieza aprobada <archivo>. 5 hooks por ángulo: pregunta, dato, error, resultado, contradicción.*

## Formatos
- `/multiformato` *pasalo a 4:5 y 1:1 para feed y 16:9 para YouTube.*

## Sin crudo
- `/fotos-a-video` *fotos en fotos/, 20 s, música tranquila, CTA "<texto>".*
- `/numeros-animados` *"+40 % ventas en 3 meses" y "1.250 clientes"; fuente: <reporte>.*

## Reel animado desde una idea
- `/reel-animado-desde-idea` *"<curso de pastelería: 3 errores al hacer masa>" para <cliente>, 20 s, CTA "<Inscribite>". Mostrame el guion antes de animar.*
- *Guardalo como plantilla animada con variables.*

## Publicación
- *Hacé portada con el hook y descripción con CTA y 5 hashtags.*

## Referencias
- `/idea-desde-referencia` *referencias/<video>.mp4 para <cliente>. Primero la ficha, después la reconstrucción.*
- */style-sampling referencias/<video>.mp4 y aplicá ese estilo a la plantilla B.*

## Plantillas
- `/crear-plantilla-cliente` *<cliente>, plantillas A y C, referencias en referencias/.*
- *Pasá textos, colores, tiempos y video base a variables para reutilizar esta pieza.*

## Control
- `/qa-video-entrega` *y renderizá final 9:16 con SRT.*
- *Revisá que ningún texto quede fuera de la safe zone y listá los que fallan.*
