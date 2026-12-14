# Panthera — rediseño de la tienda Tiendanube (tema Lima)

## ⛔ REGLA PRINCIPAL: NUNCA SUBIR NADA POR FTP
Panthera todavía no dio permiso para actualizar la tienda. **No subir nada a Tiendanube.**
Regla del usuario (2026-11-09): *"NUNCA SUBAS NADA VIA FTP. Anotalo como regla que me tiene que pedir el OK y que si
estoy seguro porque sería un error"*. Antes de CUALQUIER subida:
1. Pedirle al usuario el OK explícito.
2. Aunque diga que sí, volver a preguntar: **"¿Estás seguro? Subir sería publicarlo en la tienda real"**, y esperar
   un sí claro. Nunca subir por iniciativa propia ni como parte de otra tarea.
Esto incluye:
- No correr `npx tiendanube theme ftp push` ni `npx tiendanube theme ftp watch` (publican al instante).
- No desbloquear `subir.mjs` ni agregar otro script que suba.
- No volver a poner `.nuvem` dentro de `tienda/` ni de los backups.
- No cambiar nada de la tienda por el MCP de Tiendanube (productos, categorías, etc.) sin pedirlo.
Solo se permiten lecturas: `npm run diferencias` (diff) y `npm run bajar` (pull a carpeta nueva).

**Workflow de GitHub "Publicar tienda por FTP"** (`.github/workflows/publicar-tienda.yml`, creado el 2026-11-16 con el OK del usuario,
para trabajar desde el celular): solo corre A MANO desde Actions. Modo `probar` = baja respaldo + lista lo que cambiaría (no toca la
tienda); modo `publicar` = respaldo + sube lo cambiado de `tienda/` (sin borrar nada) y exige escribir `PUBLICAR`. Credenciales en los
secretos `FTP_SERVER`, `FTP_USER`, `FTP_PASSWORD` (nunca en el repo). La regla de arriba sigue: antes de decirle al usuario que lo
ejecute en modo `publicar`, pedir el OK y volver a preguntar "¿Estás seguro?". Nunca dispararlo por iniciativa propia.

## Cómo se trabaja
Ver LEEME.md. Resumen: `tienda/` es el tema bajado por FTP; `npm run dev` muestra la tienda real en
localhost:5700 con `tienda/static/` encima (marca.css/marca.js de `static/panthera/` en todas las páginas).
Los `.tpl` no se ven en local hasta subirlos. `tienda-original-ftp-2026-11-08/` es el backup intacto.
Mismo flujo que `../Pagina web BS23` (ahí sí se sube; acá no).

## 🎨 Paleta (acordada con el cliente el 2026-11-09) — NO usar ningún otro color
- **Principal: rosa `#F4ACC4`** · hover `#F29AB7` (el hover SOLO dentro de reglas :hover)
- **Secundario: dorado `#EEC049`** · hover `#EAB838` (ídem). Desde el 2026-11-09 (pedido del usuario): un poco más
  intenso, a mitad de camino entre el anterior `#E7CD90` y el dorado de las estrellas de BS23 `#F5B301`.
  Dos dorados puntuales que pidió el usuario, sacados de este (no usarlos para otra cosa):
  **logo `#EDC45F`** (`--pnt-dorado-logo`: apenas más cerca de su dorado original `#E9CE91`; marca.js sección 9 lo
  pinta con máscara CSS) y **estrellas de las reseñas `#F0BC33`** (`--pnt-dorado-estrellas`: apenas más cerca de `#F5B301`).
  El dorado del logo también lo usa el sello "★ Más elegido" de las tarjetas (con letra blanca), pedido del usuario.
- **Fondo: blanco `#FFFFFF`**
- **Textos en negro `#000000`**; subtítulos y detalles en gris `#4D4D4D`
- **Rosa del precio (pedido el 2026-11-09):** el precio con transferencia y "CON TRANSFERENCIA" de las tarjetas de
  "Los más elegidos" (sección 10 de `marca.css`) van en un rosa más intenso, **`#EE779F`** (`--pnt-rosa-precio`: mismo
  tono que el rosa de la marca, más saturado y oscuro), para que se noten: en el rosa principal y en el del hover
  quedaban muy apagados. Solo para ese precio. No "arreglarlo" de vuelta al rosa principal.
- **Excepción del rojo (pedida el 2026-11-09):** la sección "No los dejes escapar" usa el rojo de BS23 `#E60000` (título con "Precio lista" tachado, "Deslizá" y puntitos, etiqueta de descuento, "Ahorrás $X" de cada tarjeta y primera tarjeta "Ofertas"), como la sección Ofertas de BS23. Solo ahí; está al final de `marca.css`.
  Desde el 2026-11-12 también en la **ficha de un producto de la categoría "Ofertas"** (pedido: "este producto está en ofertas, debería tener la estética roja"): ver "Ficha de producto" más abajo.
- **Excepción de Instagram (pedida el 2026-11-10):** los aros de las historias de "Seguinos en redes" usan el degradado de Instagram (rosa-rojo `#F5385E` → naranja `#FF8A1F` → amarillo `#FFC81A`), como las de BS23. Solo ahí (sección 4 de `marca.css`).
- **Excepción de WhatsApp (pedida el 2026-11-09):** el botón flotante y el cartel de WhatsApp (sección 6 de `marca.css`)
  usan los verdes de WhatsApp como Signos/BS23 (#25D366, cabecera #075E54, respuesta verde claro, tildes azules).
  Se probó la cabecera en rosa y el usuario pidió volver al verde.
- **Excepción de Navidad (pedida el 2026-12-01; desde el 2026-12-02 YA NO HAY DIBUJOS, solo nieve: ver "🎄 Navidad" al final):** los dibujos navideños (arbolito, bastón, caramelo,
  gorro de Papá Noel) van con sus colores de siempre (rojo, verde, blanco). Solo esos dibujos (variables `--pnt-ic-*` de navidad.css); el
  resto de lo navideño (nieve, bolas, moño, cartel) va con la paleta. **Nunca chupetines** y los dibujos **solo en el hero y en el título
  de las categorías** (2026-12-02). Ver "🎄 Navidad" al final.

Tokens al principio de `tienda/static/panthera/marca.css` (--pnt-rosa, --pnt-dorado, --pnt-*-hover, --pnt-blanco,
--pnt-texto, --pnt-gris). Nunca inventar tonos. Al copiar algo de Signos o BS23, traducir sus colores a estos.

## 🔤 Tipografía (desde el 2026-11-12: MONTSERRAT en toda la tienda) — NO usar ninguna otra
- Pedido del usuario (2026-11-12): *"usá Montserrat extra bold en casi toda la web, menos en lo que tenga que ir con letra finita"*.
- Una sola familia, `Pnt Montserrat` (`@font-face` al principio de `marca.css`, Montserrat variable de fonts.gstatic.com): de 100 a 500 se dibuja
  en su peso real (la letra fina) y **todo lo que pide 600 o más se dibuja en ExtraBold 800**. Por eso alcanza con el peso de cada regla: lo
  que era negrita es extra bold y lo fino queda fino. `--pnt-letra` y `--pnt-titulo-general` apuntan a ella.
- **Única excepción: el texto grande de los banners de categorías** (Disney, Aritos, Pulseras, Charms) sigue en **Libre Baskerville**
  (`--pnt-titulo`, peso 500). Se pasó a Montserrat y el usuario pidió volver ("en categorías volvé a la tipografía de antes", 2026-11-12).
  Se carga aparte (link de Google Fonts en `layout.tpl` y en `FUENTES` de `tienda-local.mjs`). El rótulo chico "COLECCIÓN" va en Montserrat.
- Los nombres bajo los círculos de "Seguinos en redes" van en 590 (semibold), apenas menos gruesos (pedido 2026-11-12).
- **Fino a propósito:** el número de la calificación ("4,8", en tarjetas, ficha y reseñas: siempre fino, pedido 2026-11-12), bajadas y subtítulos grises, textos y descripciones, el precio tachado, las cuotas, los links del footer, los campos,
  el aviso de cookies y el chat de WhatsApp. **Extra bold:** títulos, botones, precios, nombres de producto, menú, etiquetas, banners (marca.css sección 20).
- Lima usa las clases `.h1/.h3/.h6` también en PRECIOS: los títulos se eligen por etiqueta (h1 a h6), no por esas clases.
- Antes: títulos en Archivo, banners en Libre Baskerville y el resto en Outfit (respaldo en `respaldos/2026-11-12-antes-de-montserrat/`).
  Probado y descartado (2026-11-12): toda la web en Libre Baskerville.

## 🏠 Secciones nuevas del inicio (2026-11-10): Armá tu pulsera · Colecciones Disney · Cómo cuidar tu plata · Nuestros locales
Van después de "No los dejes escapar" y antes de "Seguinos en redes". Archivos: `snipplets/panthera/{armar,disney,cuidar,locales}.tpl`
(el preview los renderiza como a intro/redes; `tienda-local.mjs` → `SNIPPLETS`), `static/panthera/secciones.css` y `secciones.js`;
`layouts/layout.tpl` ya los incluye (preparado, sin subir). Diseños elegidos del artefacto de ideas: A20, B2, D18. "Cómo cuidar tu plata" se rehízo el 2026-11-10 sobre una referencia que pasó el usuario (sección de tips con acordeón): quedó la V1 del artefacto de acordeones: título + foto de pulseras (banners/pulseras.webp) a la izquierda y acordeón "Cuidado 1…5" a la derecha, uno abierto a la vez (secciones.js, sección 3). Ajustes pedidos: sección más baja sin achicar la foto, acordeón con transiciones suaves (0.7s, curva --pnt-suave). Cabecera igual a la de "Armá tu pulsera" (título en mayúsculas en una línea + frase chica, arriba a todo el ancho); en compu la foto copia el alto del acordeón (filas compactas). Sin botón "Ver todos los cuidados" ni aviso de cobre/acero (los pidió sacar). Ancho: "Cómo cuidar" más angosta que los carruseles (margen clamp(20px, 8vw, 160px), pedido dos veces; 10px en celu, igual que ellos); "Armá tu pulsera" va a TODO el ancho como "Los más elegidos" (pedido del usuario, ver más abajo). Ojo: este Windows pide movimiento reducido; por eso el acordeón NO tiene regla `prefers-reduced-motion` (si no, no anima).
- **Los productos, precios, stock y fotos están escritos a mano en cada `.tpl`** (el tema no puede pedir "este producto" desde el
  inicio). Si cambia un precio o un stock, actualizarlo ahí. Nunca inventar datos: las direcciones de "Nuestros locales" salen de la
  página de Contacto de la tienda y los consejos de "Cómo cuidar tu plata" de la página Cuidados. **No hay horarios ni fotos del local.**
- "Armá tu pulsera" es el **armador 3D** (2026-11-10; reemplazó a la ficha A20, que quedó en `respaldos/2026-11-10-armar-a20/`):
  `armar.tpl` (marcado + datos reales escritos a mano: ids, variantes de cada talle, precios, stock) + `static/panthera/armar3d.js` y
  `armar3d.css` (van adentro de un Shadow DOM: Lima no los toca y no tocan la tienda) + fotos en `static/panthera/arma/` (charms
  recortados sin fondo y bases). Desde el 2026-11-11 (pulido premium, por fases: plan en `~/.claude/plans/frolicking-launching-locket.md`,
  respaldo de antes en `respaldos/2026-11-11-armador-antes-de-pulir/`) **la escena 3D vive en `static/panthera/armar3d-escena.js`**
  (`data-escena` en `armar.tpl`) y usa **three.js 0.187.0 de jsDelivr (`+esm`, import dinámico)**; las dos cosas se piden recién
  cuando la sección se acerca; fuera de pantalla no dibuja. `armar3d.js` quedó con interfaz, datos y carrito. Banco de pruebas
  (capturas, videos, rendimiento, funciones, descarga, llegada) en `herramientas/armador/pruebas/`; con `?a3debug` la escena deja `window.__a3`.
  Lo que quedó del pulido (2026-11-11): luz de estudio propia → PMREM + tone mapping Neutral, plata física, cadena snake en shader,
  sombra de contacto suave, cristales con shader de gema, charms **con volumen** (contorno extruido: `arma/contornos.js`) y **foto HD +
  relieve** a demanda (`arma/charms-hd/<k>.webp` y `<k>-n.webp`, por `data-hd`/`data-hdn` en `armar.tpl`; 9 escaladas con Real-ESRGAN
  local), movimientos con resortes (tabla `MOV` en la escena), **lupa** al tocar un charm o el cierre (con "Sacar"), y **póster**
  (`arma/poster.webp` / `poster-m.webp`: la pulsera de ejemplo; se ve si el 3D tarda o falla; si cambia el ejemplo, regenerarlo con
  `pruebas/poster.mjs`). Arranque sin trabar: la escena se arma con la página quieta (si se puede, antes de llegar), los shaders se
  compilan en segundo plano (`compileAsync`) y los cierres de las otras bases se arman en ratos libres. Las fotos de las tarjetas
  bajan de a las que se ven (`data-src`). Detalle (2026-11-11, segunda vuelta): el canto de cada charm toma el color de su foto y es
  redondeado (contorno suavizado), la cadena se oscurece donde entra a cada pieza, y en las piezas con agujero (cuentas y **aros de
  los colgantes**: su `ag` es el centro del agujero del aro) **el agujero de la foto se abre** y se ve la cadena pasando por
  adentro: los colgantes van delante de la cadena por la línea de la cámara (que sigue entera por detrás) y en las cuentas la
  cadena se oculta pasado el agujero (si no, en las de los costados cruzaba la cara). **Calibrado:** cada pieza sube o baja sola
  para que el centro de su agujero quede justo sobre la cadena (pedido del usuario: "arreglalos en todos"); revisar los 27 con
  `pruebas/enhebrado.mjs`. **Sólidos:** cada charm ocupa en la cadena al menos su ancho real (`reparte`); antes, con muchos, se
  metían uno dentro del otro y se veían los dos a la vez. Los colgantes vecinos van apenas escalonados en profundidad (`capa`). El agujero se detecta solo; si se detecta mal, `hueco: 'no'` o
  `hueco: 'cx,cy,rx,ry'` en `armar.tpl` (hoy: Adventure, Brújula y Rueda sin agujero; Mickey manitos a mano). **La cadena nunca se
  deforma**: se probó hundirla en los agujeros y con varios charms la pulsera se veía abollada (el usuario: "se ve deforme"); se
  sacó. No se hicieron aros 3D: 14 de los 18 tienen grabados, esmalte o piedras que se perderían.
  Estética de "Los más elegidos" (tarjetas, "Ahora $X", transferencia en rosa, cuotas). Cuotas: **3 sin interés** (es el dato de los
  productos; el cartel de arriba dice "3 y 6": confirmar con Panthera). El CDN de la tienda manda `Access-Control-Allow-Origin: *`
  (WebGL lo necesita para usar las fotos).
- **Más simple (pedidos del usuario, 2026-11-11)** — no deshacer:
  - Al entrar: **la pulsera Silver Flower elegida**, **el talle marcado por defecto (el primero con stock; pedido del usuario 2026-11-11, reemplaza a "sin marcar")** y **3 charms ya agregados** (Painter,
    Mickey Shine y Stitch, `DE_ENTRADA` en armar3d.js; talle 18 cm, `TALLE_DE_ENTRADA`). **Sin el cartel "Arrancamos con una combinación de ejemplo"**.
    **Desde el 2026-11-16: SIEMPRE 3 charms de entrada** (pedido: "siempre tiene que aparecer como mínimo 3 charms por defecto"): los pedidos
    con stock y, en el lugar de cada uno agotado, otro elegido solo. Hoy: Painter, **Mickey y Minnie reversible** (en lugar de Mickey Shine, que
    ya no existe) y Stitch. Ver "Pedidos de la noche del 2026-11-15". El póster se regenera con `node herramientas/armador/pruebas/poster.mjs`
    (regenerado el 2026-11-16 con esos tres; anota `data-poster-de` en armar.tpl).
  - El paso 1 se llama **"La pulsera"** (no "La base"); los pasos se numeran solos (contador CSS). **"Tu combinación" no se muestra**
    (pedido del usuario: "oculta esto"): un charm se saca tocando su tarjeta otra vez o en la lupa ("Sacar de la pulsera").
  - **Sin la nota fija** "Al agregar, la pulsera en tu talle y cada charm entran juntos a tu carrito": eso se avisa recién al tocar
    "Agregar al carrito" (toast). Si falta el talle, "Agregar" lo pide y su número late en rosa.
  - **El total de compu es más chico y compacto** (sin línea, letra más chica, botón más bajo) y **la pulsera va más arriba y más a
    la izquierda** (armar3d-escena.js, `focoObj`).
  - Respaldo de antes: `respaldos/2026-11-11-armadores-antes-de-simplificar/`. Lo mismo se aplicó a "Armá tu oreja": 2 aros de
    entrada, sin cartel ni nota, total compacto.
- "Agregar al carrito" pone la pulsera (con su talle) y cada charm con un POST a `/comprar/` por producto (`add_to_cart_enhanced=1` +
  `X-Requested-With: XMLHttpRequest`) y después lleva al carrito (`/comprar/`: esta tienda no tiene carrito lateral). Para probarlo sin
  tocar el carrito real: interceptar esos POST con Puppeteer (`setRequestInterception`) y contestar `{"success":true}`. Si se prueba de
  verdad: **vaciarlo siempre al terminar**; con User-Agent "HeadlessChrome" la tienda rechaza el POST (403): usar `setUserAgent`.
  Para sacar un ítem: POST `/cart/update/` con `quantity[<id del ítem>]=0` (lo que hace `LS.removeItem`).
  **Carrito vacío en localhost (arreglado 2026-11-12):** Chrome comparte las cookies de localhost entre todos los proyectos y puertos
  y el preview le pasa a la tienda hasta 8 KB; la cookie del carrito (`store_cart_session_1276084`, la más nueva) quedaba última y se
  cortaba → cada "Agregar" armaba un carrito nuevo y `/comprar/` llegaba vacío. `tienda-local.mjs` (`cookiesParaLaTienda`) ahora
  pasa primero las de esta tienda (`store_*`, las que terminan en `_1276084`) y nunca las de otra (el preview de BS23 también usa
  localhost). "Iniciar compra" anda desde localhost: va a `nube.com/checkout/v3/session-relay/<carrito>/<token>`.
- Disposición (pedidos del usuario, 2026-11-10): **a todo el ancho como "Los más elegidos"** (20 px a cada lado, 10 en el celular) y
  **poca altura**: en compu (≥1280 px), 3 columnas a una sola altura (charms | pulsera | base, talle y combinación; los costados se
  desplazan por dentro con `data-lenis-prevent`) y el **total (precios + "Agregar al carrito") flota ABAJO A LA DERECHA del escenario**
  (el usuario lo pidió ahí; `armar3d.js` → `ubicaTotal`) y **la pulsera sube un poco** en el 3D para no chocar con esa tarjeta; en
  tablet (700–1279), pulsera + panel (con el total fijo abajo del panel) y los charms en una tira abajo; en celular, apilado con barra
  fija del total. El contador "N charms" quedó arriba a la izquierda del escenario. **Cabecera igual a la de "Mundo Disney" y "Los más
  elegidos"** (título en mayúsculas al mismo tamaño + una frase chica en gris; `.pnt-a3-cab` en `secciones.css`); va afuera del 3D
  (adentro se pisaba con la pulsera). **Sin cursor propio, sin botón de pausa y sin "Reducir movimiento"** (el usuario los pidió sacar).
- **Scroll de las columnas (arreglo 2026-11-12, "el scroll se vuela y salta", sobre todo en la columna derecha):** `scrollInterno()` en
  `armar3d.js` y `oreja3d.js` pone `data-lenis-prevent` SOLO mientras la columna de verdad se desplaza; en el tope (o si no tiene nada
  que desplazar, como el panel derecho casi siempre) lo saca y la página la mueve Lenis. Antes era fijo y la rueda movía la página
  con el scroll nativo (saltos de 120 px por ruedita) peleándose con Lenis. Prueba: `herramientas/armador/pruebas/scroll-panel.mjs`.
- **Charms nuevos: NO aparecen solos** en el armador (datos y foto recortada están a mano). Guía paso a paso y script de recorte en
  `herramientas/armador/` (fuera de `tienda/`, no se sube): desde el 2026-11-11 `recorte.py` (v3) deja también la foto HD, el relieve y
  el contorno de cada charm. **Desde el 2026-11-11 el armador muestra los 62 charms/dijes** de la categoría Charms/Dijes de la tienda
  (todos los de ese día; pedido del usuario: "no están todos los charms/dijes"). Si son varios, recortar con `PNT_SALIDA_ARMA` (una
  carpeta aparte) y copiar todo junto al final: cada archivo nuevo en `tienda/` hace recargar la página del preview.
- El Windows de este equipo tiene apagados los "Efectos de animación": Chrome les pide "movimiento reducido" a las páginas. Desde el
  2026-11-11 **el armador anima siempre**, como el resto de la tienda (pedido del usuario; ya no existe `pnt-animar`). En las pruebas
  con Puppeteer igual conviene emular `prefers-reduced-motion: no-preference`.
- El conector MCP de Tiendanube: hasta el 2026-11-15 apuntaba a la tienda de **BS23**. **Desde el 2026-11-16 (el usuario lo reconectó con /mcp)
  apunta a la de Panthera** (verificado: "Painter - 471"). Puede volver a cambiar: verificarlo antes de usarlo. Leer está bien; **escribir (categorías,
  productos, promociones…) solo si el usuario lo pide**, y nunca las herramientas de temas (eso es publicar). Lo que el MCP no puede: las secciones
  "Productos destacados" y "Productos en oferta" del inicio se eligen en el panel (`/admin/themes/settings/product_order/`), y no hay herramientas
  para el menú, los puntos de retiro, los métodos de envío ni el SKU.
- **El cartel de WhatsApp no se abre encima de los armadores** (2026-11-11): sus secciones llevan `data-wa-evitar` (marca.js sección 5
  espera a que no estén debajo). Antes, en compu de 1280–1440 px tapaba el panel del armador de pulseras.
- **"Conocenos"** (2026-11-11, pedido del usuario: "replica la section de bs23"): **anteúltima, arriba de "Seguinos en redes"**.
  Archivos: `snipplets/panthera/conocenos.tpl`, sección E de `secciones.css` y sección 4 de `secciones.js`; está incluida en `layout.tpl`
  y en `SNIPPLETS` de `tienda-local.mjs`. Es la sección "Nuestro local" de BS23 (`../Pagina web BS23/tienda-rio`, clases `.locales-*`)
  con los colores y las letras de Panthera: video del local en 4:5 con la dirección encima y un pin rosa que abre Google Maps, título
  "Conocenos", botones "Cómo llegar" y WhatsApp, y una fila de datos (Bahía Blanca · Horario · WhatsApp). El horario "10:00 a 21:00 hs"
  lo pasó el usuario el 2026-11-11 (sin días: no se agregan; ver el comentario en conocenos.tpl). El video (`static/panthera/conocenos/video-local.mp4`, 720×900, sin audio, y su póster
  `poster-local.webp`) es el de Kling "cómo llegar" recortado a 4:5, para dejar afuera la marca de agua, y cortado antes de la bolsa,
  que traía "viajes.inolvidables" escrito. Se reproduce solo mientras se ve. **Dirección (decisión del usuario 2026-11-17, reemplaza la de Cabrera): SARMIENTO 2153** (Bahía Blanca Plaza Shopping) en todos lados, y **Monte Hermoso NO va** (sacado de Contacto, "Nuestros locales" y textos). La página de Contacto la escribe fija (contact-links.tpl + paginas.js 1b) porque el panel todavía dice "Av. Alberto Pedro Cabrera 2153 - Dorrego 286, Monte Hermoso": corregirlo en el panel (Información de contacto). **TikTok: siempre @panthera.universe.bb.**

## ✨ Entradas tipo Apple en el inicio (pedido 2026-11-12)
marca.js sección 13 + marca.css sección 18: al cargar, la navbar baja pieza por pieza y el texto del cartel del aniversario
sube línea por línea; al bajar, cada sección muestra sus piezas escalonadas (90 ms) subiendo con desenfoque que se aclara.
El escondido depende de la sección (`.pnt-ap-sec` / `.pnt-ap-vista`), no de cada tarjeta: los carruseles clonan tarjetas y si
no quedaban invisibles. Los armadores 3D entran sin escala ni desenfoque (`pnt-ap-liso`). Los `.pnt-rv` usan el mismo estilo.
- **El cartel del aniversario "se pone de pie"** (idea 8 del artefacto "Entradas del cartel 5 años", 2026-11-12): arranca acostado en
  perspectiva y se levanta desde la base (`pnt-cartel-pie`, `rotate: x` suelto; perspectiva en `.pnt-hero-v`). **Solo en el hero**: se
  aplicó a todas las secciones del inicio y el usuario se arrepintió ("solo en el hero"). No volver a extenderlo.

## ⚡ Carga fluida y enhebrado de los dos armadores (pedidos del usuario, 2026-11-12) — no deshacer
Pedido: *"tarda en cargar, la animación se ve trabada y parece que aparece primero fija y luego se vuelve a cargar, no me gusta"* (en
"Armá tu pulsera" y en "Armá tu combinación de aritos"). Causa: la escena 3D se armaba recién al llegar (con el scroll suave, ya parado
en la sección), las dos a la vez (la página se trababa ~0,5 s) y la foto fija (fondo blanco, otra posición) no coincidía con el 3D.
Ahora (`secciones.js` sección 5 = `window.PNT_3D`; `armar3d.js` y `oreja3d.js` bloque "3D"; `*-escena.js` arranque):
- La escena se arma **ANTES de llegar**, apenas termina la intro del inicio (`PNT_3D.temprano`), **de a un armador por vez**
  (`obra`) y **en pasos chicos** (`enFila`/`respiro`: shaders, primera consulta de cada programa, texturas y fotos de los charms/aros de
  entrada de a una, con un cuadro dibujado entre paso y paso) y con un par de **cuadros de ensayo con el lienzo escondido** (`#c.ve`
  recién en el primer cuadro real). La intro arranca cuando el escenario se ve un 40 %. Resultado medido (compu 1536 px): el 3D
  aparece a los ~0,15 s de llegar (antes ~3,6 s), 60 fps, sin tareas largas (antes 550–680 ms y cuadros de hasta 300 ms).
- **Sin ruedita ni fondo blanco.** Si el 3D igual tarda (>0,9 s con el escenario a la vista) aparece el **póster**, ubicado con la misma
  cuenta de cámara que la escena (`ubicaPoster`; en aritos `vistaDe`) y el 3D lo reemplaza **en la misma pose** sin que se note
  (arranque sin intro y con los aros/charms `'quieto'`; `asoma` hace entrar el vaivén de a poco). Pósters: `pruebas/poster.mjs`
  (pulsera) y `pruebas/poster-oreja.mjs` (aritos: se capturan con el escenario de aspecto 1,46 compu / 0,89 celular y **sin recortar**).
  Si cambian los charms/aros de entrada o la foto, regenerarlos. `?a3demora=ms` / `?ordemora=ms` demoran el 3D para ver el póster.
- Pruebas: `herramientas/armador/pruebas/fluidez.mjs [a3|or] <etiqueta> [--video] [--perfil] [--celu] [--demora ms]` (baja con la
  rueda como una persona y mide cuadros, tareas largas y el póster), `funciones.mjs` (21), `herramientas/oreja/pruebas/tienda.mjs` (8).
- **Enhebrado** (pedido: *"al atravesar el dije, una parte tiene que quedar por delante de la pulsera y la otra por detrás; están
  quedando ambas por delante"*): la cadena pasa **por delante del borde por donde entra**, se mete en el agujero y queda **tapada por
  el otro lado** de la pieza. En cuentas y colgantes con agujero (`fondoDe`/`ATRAS` en `armar3d-escena.js`: la pieza va apenas detrás
  de la cadena y el agujero de la foto ya no se abre). Los datos de agujero de `armar.tpl`: `hueco:'cx,cy,rx,ry,lado'` (lado 1 = entra
  por la izquierda de la foto, −1 = por la derecha) o `'no'`; `ag` en colgantes = centro del agujero del aro. Auditar con
  `pruebas/agujeros.mjs` (hoy 0 sin revisar) y `pruebas/enhebrado.mjs`. Mickey gold y Flor rose se limpiaron con
  `herramientas/armador/limpia_blancos.py` (fleco e interior blanco del recorte).
- Respaldo de antes: `respaldos/2026-11-12-armadores-antes-de-fluidez/`.

## 🦻 Armá tu oreja (3D, 2026-11-11) — en la tienda LOCAL, no subida
Sección del inicio **justo debajo de "Armá tu pulsera"** (pedidos del usuario: "subámosla a localhost, no por FTP" y "debe ir
debajo de la de Armá tu pulsera"). Hecha como el
armador de pulseras (mismo motor, interfaz y carrito real: un POST a `/comprar/` por aro), con lo propio de la oreja: "¿Cuántos
aritos tenés?" (1–3 en el lóbulo) + ear cuff. **Nunca usar la palabra "agujero/agujeros" en un texto visible de la tienda** (pedido del
usuario 2026-11-12: "en ningún lado uses la palabra agujeros"): se dice "arito/aritos" ("1.er arito", "2 aritos") o "lugar" ("un lugar
libre"). Cambiado en la tienda y en el generador (`herramientas/oreja`); revisar con `node herramientas/revision/busca-palabra.mjs agujer`
(lee el texto visible, también dentro de los armadores). En comentarios y nombres internos del código puede seguir. Archivos: `snipplets/panthera/oreja.tpl` (datos de 68 aros + 2 ear cuffs escritos a
mano, como armar.tpl), `static/panthera/oreja3d.js`, `oreja3d.css`, `oreja3d-escena.js` y `static/panthera/oreja/`. **Se generan**
con `herramientas/oreja/construye_tienda.py` desde el prototipo de `herramientas/oreja/` (ver su LEEME): un cambio a mano en esos
archivos se pisa si se vuelve a generar. Registrada en `tienda-local.mjs` y `layout.tpl`. Con `?ordebug` la escena deja `window.__or`.
Prueba: `node herramientas/oreja/pruebas/tienda.mjs`. Lo que pidió el usuario y no hay que deshacer:
- La oreja es una **foto real** (la que mandó el usuario, `herramientas/oreja/fotos/oreja-ia.png`) en su orientación original:
  **no espejarla** ("no me gustó que espejaras la foto, volvela a su lugar"). Para que el total no tape los aros, el encuadre de
  compu va pegado al borde derecho de la foto. No volver a una oreja esculpida en 3D.
- **Aritos: de 40 a 68 (2026-11-12, "asegurate que estén disponibles todos")**: la categoría Aros de la tienda tiene 108 productos; faltaban 66: 33 solitarios y 33 **pares** (argollitas corazón, "forever silver", infladas…). Se sumaron los solitarios que se pueden recortar (28; `herramientas/oreja/recorta_aros.py` + `limpia_aros.py` + `mide_argollas.py` + `construye.py` + `actualiza_datos_tienda.py`; los de foto puesta con `ALTO_A_MANO` en construye.py: huggie de ~1,15 cm). **Quedaron afuera**: Bestia, Compromiso, Minnie chain y Bright (el recorte salió mal o pierde partes) y "argollita silver and crystal 1108" (su foto es una cajita con varios aros). **Los 33 pares NO están**: un par ocuparía un agujero y se cargaría por su precio de par; falta que el usuario confirme cómo los quiere.
- **"Super realista"**: la argolla es 3D, casi de canto, y atraviesa el lóbulo (su mitad de atrás la tapa la oreja); el dije es la
  foto del producto colgando; luz y sombras de la foto; sin estrellitas. De la argolla puesta se ve un solo lado.
- **Argolla que entra en la piel (2026-11-12, pedido: "el broche que engancha la oreja parece falso")**, en `oreja3d-escena.js`
  (a mano en la tienda; respaldo en `respaldos/2026-11-12-aritos-antes-de-argolla-real/`): la argolla va `ENTRA` (0,17) más atrás,
  en el medio del espesor del lóbulo, inclinada para que abajo vuelva adelante (sale DE la piel, no se apoya encima); **sombra de
  contacto** en el agujero (`contactoDe`, solo sobre la oreja por la máscara); el metal se apaga donde entra en la piel y en la mitad
  de atrás bajo el lóbulo; **entorno propio de joyería** para la argolla (`ENV_ARG`: el de la foto + tiras de luz) con oro más
  saturado y pulido, perfil más redondo. Los dijes siguen con el entorno de la foto. Póster de aritos regenerado.

## 🗂️ Listados en "Novedades" sin doble carga (2026-11-12)
Pedido: *"tarda en cargar la estética nuestra y carga la de Tiendanube"* al entrar a una categoría. Causa: el orden "Novedades" se
ponía recargando la página desde marca.js, que corre con la página entera ya bajada (se veía a medio armar y después recargaba).
Ahora: (1) los links a categorías (menú + todo `/todos-los-productos/`) ya llevan `?sort_by=created-descending` (marca.js, al
principio) → una sola carga; (2) si igual se entra sin orden, la recarga la hace un `<script>` al principio del `<body>`
(`layout.tpl` y `ORDEN_TEMPRANO` en `tienda-local.mjs`). La recarga vieja de marca.js queda como respaldo.

## 🛍️ Ficha de producto (pedidos 2026-11-12) — marca.css sección 24 + marca.js (sección 2 y la de la ficha)
- **La navbar y la franja rosa NO siguen** al bajar: quedan arriba de la página y se van (`html.pnt-nav-quieta`; nunca `pnt-nav-abajo`).
  La columna fija de la derecha usa `top: 28px`.
- **Precio con la estética de las tarjetas** de "Los más elegidos" (mismas clases `.pnt-mv-*` y pesos), un poco más grande
  (`precioTarjeta` en marca.js → `.pnt-fp`). Los precios de Lima quedan escondidos en su lugar y el bloque se rearma cuando cambian (talle).
  **Rojo SOLO si el producto está en una categoría "Ofertas"** (pedido: "si no está en la categoría ofertas, con la estética rosa") y
  tiene precio anterior → estética de "No los dejes escapar" (`.pnt-fp-oferta`: "Ahorrás $X" en barra roja de hasta 380 px, raya roja,
  precio con transferencia rojo, "-20%" rojo). Las categorías se leen del estado que la tienda escribe en un <script> (`EN_OFERTAS`).
  La tienda NO tiene categoría "Ofertas": para el usuario "Ofertas" = la sección **"No los dejes escapar"** del inicio
  (`home-products-sale`). La ficha baja el inicio una vez, saca los productos de esa sección y los guarda 30 min en localStorage
  (`pnt-ofertas-v1`); si el producto está ahí, rojo (2026-11-12: Silver Flower, Mickey Shine, Minnie moño rosa, Brazalete Love Gold,
  Anillo Flowers, Cocodrilo). Si no, rosa.
- **Flechas de las miniaturas**: rosas como las demás; "abajo" se apaga con la última miniatura a la vista (Lima agrega una vacía al
  final); sin flechas si entran todas.
- **La columna de datos queda ANCLADA ARRIBA**, al lado de la foto, y se va con la página al bajar: NO es sticky (pedido 2026-11-12:
  "quiero que quede anclado arriba, no seguir el scroll"). Se probaron fotos apiladas + datos fijos + reseñas en la columna de la foto
  y se descartó (era un malentendido: "fijo" = que no siga el scroll). Fotos en carrusel con miniaturas; reseñas a todo el ancho.
- **Sin migas** ("Inicio / Todos los productos / …"). Talles con el texto centrado (inline-flex).
- **"Sobre Panthera" no se muestra** y **la descripción es un desplegable más** (el primero, arriba de "Medios de pago" y "Medios de
  envío"): `.pnt-acc` en marca.js (función `descripcion`), copia del desplegable de Lima con su propio click y apertura suave.
  Respaldo de antes: `respaldos/2026-11-12-ficha-antes-de-descripcion-desplegable/`.
- **Todo al mismo ancho** (foto + datos, reseñas, "Cómo cuidar tu plata", "Te va a interesar"): `--pnt-ficha-w` = 1300 px como
  máximo, 20 px a los costados (10 en celu), medido sobre la ventana (100vw − barra de scroll `--pnt-sb`). marca.css sección 25.
- **Reseñas rearmadas**: cabecera como "Cómo cuidar" (título + estrellas parciales, número fino y cantidad), flechas ARRIBA a la derecha
  (encima de las tarjetas tapaban el texto; se esconden si entran todas), 4 tarjetas justas en compu (2 en tablet, 84 % en celu), comilla
  rosa, autor abajo con círculo rosa con la inicial. Respaldo: `respaldos/2026-11-12-ficha-antes-de-resenas-y-anchos/`.
- **Flechas A LOS COSTADOS** de las reseñas y de "Te va a interesar" (por fuera de las tarjetas, centradas; en celu no hay). Las de
  "Te va a interesar" son las de Swiper movidas a `.products-section-container` (`.pnt-rel-flechas`), con el mismo estilo que las reseñas.
- **Reseñas de muestra** en rioplatense, variadas, con "hace X días": ver "⭐ Reseñas de muestra por tipo de producto" más abajo
  (dónde se ven lo decide `PNT_RESENAS` al principio de marca.js; hoy en 2 = también en la tienda publicada).
- **Descripción SIEMPRE como desplegable** (también las simples, de párrafos sueltos). **Sin "Compartir"** (`.social-share`).
- **Foto principal un 12 % más chica** dentro de su cuadro (`scale` en `.js-product-slide-link`; en la imagen se sumaba al transform
  que la centra y la corría). El cuadro toma el color del borde de la foto (`fondoFotos`), así no se ve un recuadro.
- **Lo de la derecha arranca a la altura de la foto**: sin las migas sobraban `pt-3`/`pt-2` de Lima arriba del título.
- Respaldo de antes: `respaldos/2026-11-12-ficha-antes-de-precio-tarjeta/`.

## 🧹 Páginas internas: `paginas.css` y `paginas.js` (revisión completa, 2026-11-12)
Arreglos de la revisión de todas las páginas, en archivos APARTE de marca.css/marca.js (otra sesión los edita reescribiéndolos
enteros: así no se pisan). Cargan después de marca/secciones (`layout.tpl` y `agregarMarca()` de `tienda-local.mjs`). Hoy tienen:
títulos de página en MAYÚSCULAS al tamaño de "INICIAR SESIÓN" (no inicio ni ficha), "Novedades" sin "Ordenar:" en celular, footer
de celular (aire bajo Contacto, redes sin recuadro), 404 con sugeridos en tercios, WhatsApp de Contacto formateado y título
"Botón de arrepentimiento". Revisión automática de toda la tienda: `herramientas/revision/recorrido.mjs <carpeta> [filtro]`
(capturas compu/celu + colores y letras fuera de la paleta); sonda de elementos: `sonda.mjs` (en Git Bash, `MSYS_NO_PATHCONV=1`).
"Conocenos": título más chico (clamp(42px, 5vw, 80px); celular 36px), pedido 2026-11-12.
También: la ventana **"¡Descuento exclusivo!"** de la venta cruzada (`#js-cross-selling-modal`, sección 5) y el aviso **"Seguí acá tu
última compra"** (`.js-notification-status-page`, sección 6: paginas.js lo saca de la navbar, donde Lima lo ponía y rompía la isla).
Las dos aparecen solo en casos reales (promoción de venta cruzada / compra reciente): se prueban con `herramientas/revision/prueba-avisos.mjs`.
El segundo relevamiento de la tienda (ítems 92 a 115) está en PENDIENTES.md; los de la ficha (93 a 101) los toma la otra sesión.
**Revisión ítem por ítem 46–115 (2026-11-13):** fotos en `revision-pendientes-46-115/` con `herramientas/revision/items-46-115.mjs
<carpeta> [números]`; arreglos en `paginas.css` sección 7, `paginas.js` 4–5 y unos pocos en marca.css/marca.js (ítems 116–137 de
PENDIENTES.md). ~~Convención de ese día: botones rosas con letra negra.~~ **Desde el 2026-11-15 TODOS los botones con fondo rosa llevan
letra BLANCA** (pedido del usuario: "quiero que los botones con bgc rosa tengan la letra en lugar de en color negro en color blanco"; paginas.css
16 b y b2, `.filtro-b.activo` de los armadores). Revisar con `node herramientas/revision/botones-rosas.mjs` (busca fondo rosa + letra oscura en
compu y celular, también en los armadores; `PAGINAS=/a,/b` elige páginas). Quedan con letra negra solo etiquetas que no son botones (la cinta
"Hasta 50% off" del cartel) y etiquetas escondidas de Lima.
En Git Bash, las sondas con rutas tipo `/account/...` necesitan `MSYS_NO_PATHCONV=1`.
**Segunda vuelta, probando todo (2026-11-13):** `herramientas/revision/pruebas-46-115.mjs <carpeta> <grupo>` hace clics reales en compu y
celular y deja ✔/✘ en `_pruebas.txt` (grupos: menu, buscador, listado, ficha, carrito, contacto, textos, cuenta, cookies, whatsapp, pie,
ofertas, enlaces, paginas, anchos, animaciones; `PAGINAS=a,b` elige páginas). **Correr de a un grupo y en primer plano**: dos Chrome a la
vez dejaron la máquina sin memoria. Avisa "⚠ [toque] … TAPADO por …" si algo tapa lo que se toca (así salió que el cartel de WhatsApp
tapaba "Ordenar" y las flechas de las reseñas). Sonda suelta: `herramientas/revision/_paso.mjs <compu|celu> <ruta> <archivo.mjs>`.
Arreglos en `paginas.css` sección 8 y `paginas.js` 6–8 (ítems 138–150 de PENDIENTES.md): Escape cierra las ventanas de Lima; el cartel
de WhatsApp espera escondido si hay una ventana o el desplegable "Ordenar" abiertos o si tapa algo con `[data-wa-evitar]` (paginas.js
marca flechas de reseñas/carruseles y botones de "Cómo cuidar", y lo revisa cada 0,4 s mientras está abierto); en celular el botón de
WhatsApp lleva el saludo; nombres de tarjetas en 2 renglones con "…"; carrito con la calculadora de la ficha y circulito rosa en la
opción de envío elegida; campos obligatorios en contacto/newsletter/registro.
**Responsive y clics en todos los tamaños (2026-11-14, ítems 151–161 de PENDIENTES.md):** `herramientas/revision/responsive.mjs <carpeta>
[páginas] [anchos]` recorre cada página en 10 anchos (320 a 1920) con detectores (desborde, piezas afuera, textos cortados o encimados,
botones tapados, toques chicos, letra < 10 px, campos < 16 px en iPhone, fotos deformadas o borrosas midiendo el archivo real, rótulos de
botón partidos, barras fijas) y saca la página entera; `hojas.py <carpeta> [página]` arma hojas para mirarlas. `pruebas-46-115.mjs` suma
tamaños con `MODOS=` (compu, celu, laptop 1366×657, tablet 768×1024, tabletH 1024×768, apaisado 844×390) y el grupo `inicio` (video,
franja, carruseles: solos, puntitos, arrastrar/deslizar y tarjeta; tarjeta roja → Ofertas; armadores; Disney; "Cómo cuidar"; "Conocenos";
redes). **`VER=1`** (en las pruebas, `_paso.mjs` y `responsive.mjs`): Chrome con la ventana a la vista y un cartelito que dice cada paso y su
✔/✘ (pedido del usuario: "¿puedo ver lo que estás haciendo?"). Ojo en las pruebas: los carruseles del inicio avanzan solos (frenar el
autoplay antes de elegir una tarjeta), el primer link de cada tarjeta de Lima mide 0×0 (tocar uno que se vea), el video del cartel dura
6 s y se repite. Arreglos en paginas.css 9, paginas.js 7e/9/10 y la última regla de armar3d.css y oreja3d.css (iPhone: el campo del
newsletter con 16 px; logo del pie con tope hasta 1100 px; pie de tablet parada con el newsletter arriba; < 360 px: etiquetas, banners y
botones; Disney pide sus fotos antes; la tarjeta roja de Ofertas va a Ofertas; el cartel de WhatsApp no tapa los puntitos). Después
(ítems 162–167): **la lupa de 768 a 1023 px abre el panel del buscador** (Lima, desde 769 px, le pone su buscador flotante de compu: un campo
suelto sobre la barra; paginas.js 11 lo intercepta en la captura); **ficha de 768–991 mitad y mitad**; **carrito (página) de 768–1199 sin
la columna de precio unitario** (tapaba el "+"; ojo: .cart-item-quantity está en la columna Y en la píldora) y en 768–991 en una columna;
**celular acostado (≤ 500/540 px de alto)**: botón de WhatsApp de 48 px, aviso de cookies en una fila, 22 px sobre el título de los listados
y al bajar la franja se esconde y la isla se achica; `window.offsetCategories` vacía de respaldo (error de Lima al girar el celular).
En las pruebas con ventana (`VER=1`): si se minimiza, Chrome deja de dibujar y los toques no llegan (se traba): se restaura sola; si se
cierra, la tanda se corta ("Connection closed").

## 🏷️ Ofertas, listados y carrito lateral (pedidos 2026-11-12) — marca.js (al final) + marca.css secciones 26–27
- **Página "Ofertas"** (la tienda NO tiene esa categoría y no se crea sin permiso de Panthera): `/todos-los-productos/?ofertas&sort_by=created-descending`
  muestra SOLO los productos de "No los dejes escapar" (se bajan del inicio), en rojo, con la **franja roja "SALE"** de BS23 ("Hasta X% off" y
  "+X% extra en transferencia" calculados de esos productos). **Ordenar y Filtrar funcionan** (orden: se ordena en la página; filtros: se
  cruzan con el listado filtrado de la tienda). "Ofertas" va PRIMERO en el menú de la hamburguesa, **sin rojo** (pedido). El botón
  "Ofertas" del cartel del hero lleva ahí. Cuando exista la categoría real: cambiar `OFERTAS_URL` y el link del hero, y borrar el armado.
- **5 productos por fila en compu en TODO** menos los carruseles del inicio (≥1100 px; tablet 3, celular 2): listados, búsqueda, Ofertas y "Te va a interesar" de la ficha (su Swiper pasa a 5 por vista desde marca.js, `data-pnt-cinco`).
- **Listados: "Ver más productos"** en vez de las flechas "2 / 5" (snipplets/grid/pagination.tpl): trae la página siguiente sin salir.
- **Bloques entre productos cada 3 filas** en "Todos los productos" y sus categorías (copia de bloques.js de BS23 con la marca de Panthera):
  1 beneficios (30 % OFF con transferencia —calculado de los precios—, cuotas y envío de la barra de anuncios, WhatsApp), 2 "Armá tu pulsera"
  (póster del armador → /#armar-pulsera), 3 video de pulseras de "Seguinos en redes" (→ Pulseras), 4 video principal de redes (→ Instagram),
  5 "Cuidá tu plata" (→ /cuidados/). Solo datos reales. No en Ofertas ni en la búsqueda. **SOLO ROSA Y BLANCO, sin negro** (pedido): fondo
  rosa con letras blancas o fondo blanco con borde rosa y títulos en el rosa intenso. Se sacaron "Visitanos" (foto del local) y la frase
  (pedido: "este quitalo y poné algún video de redes" / "este video tampoco"). Videos verticales en tarjeta alta, solo mientras se ven
  (pósters `redes/video-*-poster.webp`); al de redes se le agranda el cuadro para dejar afuera la marca de agua de Kling.
- **Cada categoría con sus propios bloques** (pedido 2026-11-12: "en collares los videos de redes de collares, en pulseras el de pulseras…"):
  Charms (video de charms + "Armá tu pulsera"), Pulseras (video de pulseras + armador), Collares (video de collares), Anillos (video de redes,
  que muestra anillos: no hay uno propio), Aros (video de aritos + "Armá tu oreja"), Disney (video de Disney + armador); todas con
  beneficios y "Cuidá tu plata". El botón del video va a Instagram. Categorías cortas: bloque cada 2 filas (o cada fila) y, si entran
  menos de dos, uno al final. Pósters `redes/video-*-poster.webp`; a todos los videos (Kling) se les agranda el cuadro para sacar la marca de agua.
- **"Crealo vos misma"** (menú y pie; en la tienda apunta a "Dijes gold para cadenas") → `/#armar-pulsera`: en el inicio cierra el menú y
  baja suave; desde otra página llega al inicio y baja sola.
- **Ofertas sin demora visible**: `html.pnt-pag-ofertas` se pone en el script temprano del <body> (layout.tpl y ORDEN_TEMPRANO de
  tienda-local.mjs) y marca.css esconde los productos de "Todos" desde el primer cuadro; la franja SALE sale enseguida y hay tarjetas de
  espera; la lista de ofertas se guarda 30 min en localStorage (`pnt-ofertas-items-v1`, también la guarda la ficha). 1.ª vez ~3 s, después ~1,8 s.
- **Carrito lateral trabado (arreglado)**: la barra "Envío gratis" del carrito se reescribía a sí misma sin fin (MutationObserver sobre todo
  el carrito) y congelaba la página al tocar + / − o al cargar. Ahora escribe solo si cambia y vigila solo el subtotal. Los armadores abren
  el carrito lateral a los 0,9 s de agregar (oreja3d.js a mano: repetirlo si se regenera con construye_tienda.py).
- **Portadas por categoría (PENDIENTES 87): hechas y DESCARTADAS** (2026-11-12, el usuario: "no quiero estos iniciales arriba del todo,
  quitalos… menos en ofertas"). El código sigue en marca.js ("Portada propia por categoría", `PORTADAS_ACTIVAS = false`) y marca.css
  sección 28, apagado; respaldo de antes en `respaldos/2026-11-12-antes-de-portadas-categorias/`. No prenderlas sin pedido. Ofertas
  conserva su franja SALE.
- **Grillas de 5: tarjetas apenas más chicas y 36 px entre ellas** (antes 20; desde 1280 px, que es desde donde van 5 por fila: con 1100 px
  el precio se partía). "Te va a interesar": `spaceBetween` 36. Precio con transferencia y cuotas apenas más chicos para que entren en una línea.

## ✅ PENDIENTES 93–115 (2026-11-12) — marca.js (al final) + marca.css sección 29 + layout.tpl (<head>)
- Ficha: **envíos** en filas (sin viñetas, sin centavos, "Gratis" en píldora; ojo: Lima hace flotar el contenido de cada opción → `float:none`),
  **pagos** ("3 cuotas sin interés de $X" con ícono, "30% OFF" en rosa, botón "Ver todos los medios de pago"; ventana con la marca, sin
  centavos), **foto ampliada** (la tienda usa **Fancybox 4**: clases `fancybox__*`; fondo claro desenfocado, flechas y cruz rosas),
  **"Color: Amarillo"** al elegir color, **nombres sin " - 1234"** (ficha, pestaña, carrito, buscador), cartel de WhatsApp que no tapa la
  ficha (el cartel ahora busca `[data-wa-evitar]` cada vez), sin comentarios de Facebook.
- Tarjetas: **etiqueta de promociones** (2x1, 3x2…) en píldora rosa intensa (`.pnt-mv-promo`).
- Pie: **logos de pagos y envíos** visibles en fichas blancas (se cargan directo: eran diferidos). Sellos con lugar si se cargan.
- **Cloudflare** en modo claro: se le agrega `theme:'light'` a `turnstile.render()`.
- **Íconos** (`herramientas/iconos/genera.mjs` → `tienda/static/panthera/iconos/`: favicon rosa con "P" blanca y estrella dorada, apple-touch-icon,
  `compartir-1200x630.jpg`) puestos en layout.tpl (og:image ANTES de head_content y menos en la ficha; íconos DESPUÉS). Detalles del navegador:
  selección rosa, autocompletado rosa suave, sin destello al tocar, `color-scheme: light`, `theme-color` rosa.
- Lo que va en el panel de Tiendanube (SEO, tildes de envíos, envío gratis $150.000 vs $90.000, dirección Cabrera vs Sarmiento, subir
  favicon e imagen, nombres/SKU, comentarios FB, "creado con Tiendanube", guía de talles, opciones sin diseño): **PARA-PANTHERA.md**.
- **Decisiones del usuario sobre PARA-PANTHERA (2026-11-12):** envío gratis desde **$150.000** (se corrige en el admin el texto de $90.000);
  dirección ~~Av. Alberto Pedro Cabrera 2153~~ → **Sarmiento 2153** (2026-11-17); **sí** limpiar los nombres y pasar el número al SKU (99) y **sí** apagar los comentarios
  de Facebook (104), los dos en el admin; **no** sacar "creado con Tiendanube" (112); **no** hace falta guía de talles (105); 103 ok.

## 💎 Realismo de los dos armadores (pedido 2026-11-14: "hacerlo más real todavía… realizá todo") — no deshacer
Análisis con capturas y tiras de movimiento (`herramientas/armador/pruebas/realismo.mjs <vista|a3|or|celu|a3mov|ormov>`, `mira.mjs`,
`_pegado.mjs`; salen en `pruebas/capturas/realismo/`). Parches aplicados (quedan como registro en `herramientas/armador/parches/`).
Respaldo de antes: `respaldos/2026-11-14-armadores-antes-de-realismo/` (incluye los pósters).
- **Aritos a escala real** (`oreja3d-escena.js`, a mano: repetir si se regenera con construye_tienda.py): la oreja de la foto mide ~6,1 cm
  (1 unidad = 1 cm); la pieza entera se achica (`fe`) para que la argolla mida 1,2 cm como mucho; argolla más fina (1,1–2 mm × 0,8–1,1 mm),
  más de canto (`ABRE` 0,11–0,19), menos espejo, y **con el tono de la argolla de SU foto** (`tonoDeLaFoto`; material propio por aro).
  El arito llega **de frente** (no en arco desde arriba). Encuadre de compu: `"foco":[2000,1430],"alto":1860` en `data-foto` de oreja.tpl
  (el total ya no tapa los dijes y se ve la oreja entera).
- **Celular: el 3D queda pegado** debajo de la barra (sticky, `top: 104px`, 40 % del alto) en los dos armadores (última regla de
  armar3d.css / oreja3d.css; `.app{overflow:clip}`). En aritos el celular usa el póster de compu (el escenario ahora es apaisado).
- **Pulsera**: **vuelve la sombra de contacto** (se había sacado el 2026-11-11 a pedido; el 2026-11-14 el usuario aprobó ponerla: "flota
  en el vacío"), más difusa. **El charm se enhebra por la punta de la cadena, junto al cierre, y baja deslizándose** a su lugar
  (`MOV.vueloCierre/entraCierre/enhebraK`, `ch.enhebra`). **El giro queda donde se suelta** (`giroU`, sin tope; `alFrente()` lo vuelve al
  sumar un charm, cambiar de pulsera, en el festejo o con doble clic). **La cadena sigue sin deformarse** (regla anterior del usuario).
- **Compu: escenario más ancho** (columnas `clamp(290px,21vw,370px)` y `clamp(316px,22vw,370px)`). El alto no se tocó ("poca altura").
- Fotos: los 68 aros y los 62 charms ya tienen foto HD; más nitidez solo con fotos en alta de Panthera.
- **Vista previa (tienda-local.mjs): ya no recarga sola.** En este Windows *leer* un archivo dispara `fs.watch` (cambia el "último acceso");
  la primera noticia de cada archivo contaba como cambio → la página se recargaba al pedir cada archivo por primera vez (por ejemplo la
  foto de un charm nuevo) y borraba lo armado. Ahora la primera noticia cuenta solo si se guardó recién / se creó / se borró, y un
  reinicio del preview con el mismo código (`c` en `/__version`) no recarga las pestañas. Las pruebas cortan `/__version` además de `/__recarga`.
- **Segunda vuelta (2026-11-14, pedidos del usuario):** (1) *"entran de una forma y a la mitad del recorrido se giran… deberían entrar al
  revés para que al final lleguen de frente"* → mientras baja enhebrado (`ch.enhebra`) el charm va fijo a la cadena con la cara hacia
  AFUERA de la pulsera (`orientaCharm(..., rigido)`, `ch.frente`): entra de espaldas junto al cierre, pasa de canto y llega de frente, sin
  darse vuelta de golpe. No volver a orientarlo hacia la cámara durante el recorrido. En reposo los charms miran más de frente (0,76; era
  0,55: en los costados se veía el canto como una plancha). (2) *"los aritos se siguen viendo irreales, mejorá los recortes…"* → fotos HD
  afiladas y con el borde más firme (`herramientas/oreja/afila_hd.py`, parte de los originales del respaldo: repetirlo si entran aros
  nuevos), argollas todavía más finas y casi de canto (`ABRE` 0,05–0,09; ancho ≤ 1,6 mm), sombra sobre el cuello más leve (0,15).
- **Tercera vuelta (2026-11-14):** se probó llevar el charm siempre de frente mientras baja y el usuario lo rechazó: **"sí quiero que gire… que
  ingrese dado vuelta y cuando sigue el camino de la pulsera se gira solo, pero bien enhebrado"**. Queda FIJO a la cadena (de espaldas → gira → de frente). "Home happy place" (corazón con casita) estaba **mal enhebrado**: su foto es de tres cuartos y el
  agujero se detectaba en una ventana negra → a mano en armar.tpl: `hueco: '0.156,0.564,0.085,0.17,1'`. Puede haber otras cuentas con foto
  de tres cuartos en el mismo caso: revisarlas una por una mirando la pulsera (agujeros.mjs solo dice si encontró un agujero, no si es el bueno).

## 🐢 Lentitud y "se ve blanco al bajar" (pedido 2026-11-14)
- **Video del cartel del inicio:** pesaba 13,6 MB (6 s a 18 Mbps) → 3,1 MB (x264 crf 25, misma resolución, sin diferencia visible; original en
  `respaldos/2026-11-14-video-hero-original/`). El inicio baja de 19 MB a ~8,5 MB.
- **Entradas al bajar:** arrancan un 18 % ANTES de que la sección asome (era 6–12 % después: al bajar rápido se veía el hueco blanco) y se ven
  antes (opacidad 0,5 s, movimiento 0,9 s; paginas.css). Tres vigías: marca.js (2) y secciones.js.
- En la compu del usuario la causa principal es la memoria: ~2 GB libres de 14 con Chrome usando 4 GB; el sistema llegó a cerrar la vista
  previa dos veces. No correr dos Chrome de prueba a la vez y borrar los perfiles temporales de Puppeteer.

## 🔁 Charms nuevos automáticos y three.js propio (pedidos 2026-11-14, "hacelo")
- **`herramientas/armador/sincroniza_charms.mjs`** (guía en `herramientas/armador/LEEME.md`): informe de solo lectura (nuevos / precios y stock /
  ausentes) y, con `--precios`, `--nuevos` y `--agotar-ausentes`, actualiza `armar.tpl` y suma los charms nuevos solo (fotos, recorte,
  contorno, fila). Probado de punta a punta sacando y volviendo a sumar a Woody. Hay que mirar los nuevos de cerca (tipo/agujero/tamaño
  son estimados). Hallazgos del 2026-11-14: **"Huella crystal" ya no existe en la tienda** (marcado sin stock en el armador, `st: 0`) y
  "Broche Mickey y Minnie" bajó a stock 1.
- **three.js 0.187.0 alojado en la tienda**: `static/panthera/three/three-0.187.0.module.js` (736 KB, el mismo `+esm` de jsDelivr, sin
  dependencias); `data-three` en armar.tpl y oreja.tpl; armar3d.js / oreja3d.js lo importan de ahí y **caen a jsDelivr si no cargara**
  (`importaThree`). Al subir el tema: confirmar que Tiendanube acepta un .js de ese tamaño; si no, el respaldo de jsDelivr lo cubre.
- **El pedido del par de aros** (decisión 2026-11-14): "que se coloque solo 1 en la oreja porque el otro iría del otro lado, pero que diga
  que es un par y vienen 2". Pendiente de hacer (ver PENDIENTES 179).

## 📱 Armadores en celular (pedidos del usuario 2026-11-15)
- **El 3D ocupa menos altura**: `clamp(190px, 28vh, 250px)` (era 40 vh, ~337 px); sigue pegado debajo de la barra (sticky).
- **Orden de los pasos** (`.panel{display:contents}` + `order`, última regla de armar3d.css / oreja3d.css): **pulsera** = 1 La pulsera → 2 Tu talle →
  charms → Tu combinación → total. **Aritos** = 1 ¿Cuántos aritos tenés? → elegir los aritos (la lista) → 2 Tu combinación → total.
- **Aviso "Deshacer"**: era una bola negra con el texto partido (con `left:50%` el navegador lo achicaba a la mitad del ancho). Ahora `width:max-content`,
  esquinas de tarjeta y por encima del botón de WhatsApp (`bottom:122px`).
- Compu y tablet no cambian (todo dentro de `@media (max-width:699px)`).

## 🚀 Fluidez: la causa real de los tirones (2026-11-15) — NO volver a poner `:has()` anclado en body/html
- **`body:has(...)` hacía recalcular los estilos de TODA la página (~5.800 elementos, 40–80 ms) en casi cada cuadro**: con `:has()` anclado en `body`, cualquier
  cambio (una animación, un hover, un scroll) invalida el subárbol entero. Había dos: `body:has(.pnt-sinres)` y `body:has(.pnt-orden.is-abierto)`. Ahora son
  clases en `<html>` que pone el JS (`pnt-hay-sinres`, `pnt-orden-abierto`; marca.js). Resultado medido en Chrome real (compu): tramo del hero **35 → 58 cuadros/s**,
  página entera **~45 → 58**, tareas largas de la carga **2,7 s → 0,66 s**; celular: 56 y 49 cuadros/s. Si hace falta un `:has()`, anclarlo en un elemento chico, nunca en body/html/section grandes.
- Herramientas: `herramientas/revision/scroll-hero.mjs` (el tramo del hero con variantes que apagan una cosa por vez), `scroll-real.mjs` (página entera, Chrome con ventana),
  `traza-inicio.mjs` (con `HASTA=1300 PASO=90`: qué invalidó cada recálculo grande), `traza-carga.mjs`. Probado y descartado: `content-visibility`, cambios de clase de Lenis.
- También hoy: banners de categorías sin animación de entrada (pedido); botón del hero "Ver ofertas"; hero de celular a `100dvh`; 3D más cerca en celular
  (`distCam(asp, movil)` en armar3d.js; `focoM`/`altoM` en el `data-foto` de oreja.tpl).

## 🌊 Carga sin saltos y fotos a tiempo (2026-11-15, pedido: "que el scroll vaya suave sin saltos, nada se trabe, fotos/productos/videos carguen siempre y rápido")
Herramienta: `herramientas/revision/analisis-fluidez.mjs <compu|celu> <ruta> <etiqueta> [frio|tibio]` (Chrome real, SIN interceptar pedidos para que funcione
el caché; mide cuadros, saltos (CLS) con qué se corrió, fotos/videos vacíos al entrar a la vista y peso). En Git Bash: `MSYS_NO_PATHCONV=1`. Celular: toques
reales (`Input.dispatchTouchEvent`; `synthesizeScrollGesture` NO mueve la página). Respaldo de antes: `respaldos/2026-11-15-antes-de-carga-sin-saltos/`.
- **Primer cuadro ya en su forma final** (paginas.css 13): en el inicio se veía el de Tiendanube ~0,3 s y saltaba 580 px (CLS 0,13 → 0). El slider de Lima
  no se muestra nunca, el lugar del hero se reserva con su póster (como fondo, ubicado igual que el video), los banners se ordenan por CSS (`order`, el
  contenedor es flex) con su alto final reservado, la barra de navegación espera invisible hasta ser isla (`html.pnt-nav`, respaldo a los 2,5 s).
- **Ficha**: la columna de compra (`[data-store^="product-info-"]`) espera invisible a estar rearmada (`html.pnt-ficha-armada`, marca.js; tope 0,9 s; respaldo
  CSS 2,5 s): saltaba 120 px + 50 si era oferta. La lista de ofertas la guarda el inicio (paginas.js 14) y la ficha usa una lista vieja al instante (antes bajaba
  el inicio entero, ~900 KB).
- **Fotos de productos** (paginas.js 13): Lima les pone `data-expand="-10"` (se pedían ya ADENTRO de la pantalla) → se cambia a 1,5 pantallas, SOLO a las fotos
  con tamaño (la 2.ª foto escondida de cada tarjeta mide 0×0 y con alcance grande se bajaban todas y ocupaban los 8 lugares de carga de lazysizes). Las tarjetas
  que esperan su entrada usan opacidad 0,001 (con 0 lazysizes no carga sus fotos). Disney con srcset (480/640/1024; antes siempre 1024) y pedido a 1.800 px.
- **Banners** reducidos (aritos 1600, disney 1400, pulseras 1400, charms 1300 px de ancho: de 1.852 a 767 KB; originales en el respaldo).
- **Armadores**: el 3D arranca con el escenario visible al 2 % (era 40 %: caja vacía al llegar); fotos de las tarjetas apenas carga el inicio; entran solo con
  fundido (con `translate` el ancestro ataba la barra fija del total y al terminar la animación saltaba: CLS 0,08 en celular); barra del total de celular
  siempre armada y entrando con transform, sin backdrop-filter.
- **Celular** (pedidos del mismo día, con capturas del iPhone): hero a `100lvh` (con `dvh` asomaba la sección siguiente detrás de la barra translúcida de Safari;
  el cartel sube `100lvh - 100svh` para no quedar debajo de la barra); franja blanca entre la barra de navegación y el 3D mientras está pegado (secciones.js →
  `.pnt-pegado`); cartel "de cerca" compacto (~125 px, "Sacar" a la derecha); pulsera y oreja más cerca (`distCam` celular 3,6 · 0,12 · 1,32; pulsera sube 0,11;
  oreja `focoM [1480,1292]`, `altoM 1080`; contador "N piezas" a la derecha); "Mundo Disney" con subtítulo 11,5 px y botón chico a la derecha.
- Medido (Chrome real): inicio compu 58–59 cuadros/s y CLS 0; celular 57 y CLS ≤ 0,015; lista y ficha sin fotos vacías salvo la primera fila (descarga del CDN).
- **Después, el mismo día (pedidos del usuario):** el 3D de celular vuelve a ser más alto (`clamp(230px,34vh,320px)`, ~287 px: "me arrepentí del recorte") con la
  pulsera un poco más arriba en el encuadre (0,14); el hero de celular mide **60 px más que la pantalla** (`calc(100lvh + 60px)`: en el iPhone del usuario
  `100lvh` solo seguía dejando asomar la sección siguiente) y el cartel sube lo mismo (`calc(100lvh - 100svh + 76px)`).
- **Hero de compu: la sección que sube se nota** (pregunta del usuario: "¿estás seguro de que sube la segunda sección en lugar de bajar? no está tan claro"): el video
  y el cartel quedan QUIETOS (ya no hay parallax de traslado; solo se oscurece) y los banners suben con esquinas redondeadas de 30 px y sombra en su borde.
- **Celular:** dedo apoyado en un banner de categoría = el hover (foto 106 % y velo más claro; paginas.js 15, `.pnt-toque`; se apaga si el dedo se desliza);
  "Mundo Disney" más compacto (cabecera de 146 a 91 px; el botón queda 2 px debajo del párrafo).
- **Alto del 3D en celular: `clamp(280px, 46vh, 420px)`** (última regla de armar3d.css / oreja3d.css). OJO: en el iPhone `vh` descuenta las barras de Safari
  (pantalla útil ~745 px): con 34 vh quedaban ~253 px y se cortaban los charms. Probar con `herramientas/armador/pruebas/_alto-iphone.mjs` (390×745).

## 📲 Pedidos de la tarde del 2026-11-15 (celular sobre todo) — paginas.css 16, paginas.js 16, marca.js, armadores
- **Hero tapado por la sección siguiente también en celular** (pedido: "tanto en mobile como en desktop… la segunda sección tiene que subir, como en
  BS23"): el hero vuelve a ser sticky en celular (paginas.css 16 c; la mañana lo había dejado "relative" al pedir sacar el parallax). Sigue SIN parallax en
  celular: el video no se mueve ni se oscurece. Los banners suben con esquinas de 22 px y sombra. **El video se frena cuando el hero queda tapado**
  (`tapado` en marca.js: un hero sticky siempre "se ve" para el IntersectionObserver y seguía andando detrás de toda la página). En compu, si la ventana
  es más baja que el hero, el hero se pega un poco más arriba (como BS23) para que el cartel se vea antes de taparse.
- **Carruseles "Los más elegidos" y "Ofertas": 1 tarjeta por fila en un celular lento** (pedido: "en mobile solo veo 1, no 2 por fila"). Causa: hasta que
  Lima armaba su carrusel (espera a jQuery y a los scripts de Tiendanube: segundos en un celular lento) cada tarjeta medía el ancho entero (lo que Swiper
  pone por defecto); después Lima ponía 2,25 y marca.js 2,04. Ahora marca.js **ataja `createSwiper` de Lima** para `.js-swiper-featured` y
  `.js-swiper-sale` (`MV_ATAJADO`, `MV_PEDIDOS`: Lima recibe nuestro carrusel en su callback) y arma el nuestro apenas está la página (el de Ofertas 0,7 s
  después); la tarjeta roja de Ofertas se pone antes (`mvPortada`); paginas.css 16 f da a las tarjetas su tamaño final desde el primer cuadro (2,04 / 3,15 /
  4,31 por vista, mismos espacios) hasta que el carrusel está armado (`.pnt-sw-listo`). Medido con CPU ×6 (`herramientas/revision/_carr-lento.mjs`): nunca
  pasa por 1 por fila ni cambia de tamaño. Si `createSwiper` no existiera, queda el camino viejo (esperar el de Lima, destruirlo, armar el nuestro).
- **Listados en celular: un solo botón "Filtrar", a la derecha**; "Ordenar por" (6 opciones en píldoras, la elegida rosa con letra blanca) va arriba de
  todo ADENTRO del panel de filtros (paginas.js 16, `html.pnt-orden-en-filtros`; cada píldora toca la opción del desplegable de marca.js). En compu y
  tablet sigue el desplegable. Si la página no tiene panel de filtros, el desplegable sigue en celular. En Ofertas, 18 px entre la franja SALE y el botón.
  Las pruebas de ordenar (`pruebas-46-115.mjs`, `abrirOrden`) usan el desplegable o el panel según lo que se vea.
- **Armá tu pulsera en celular**: "Deslizá → ▬•••" (como en "Los más elegidos") en la fila de "Filtrar" de los charms y al lado de "1 La pulsera";
  **la lista de pulseras es una tira que se desliza** (antes 2 filas de 4 fijas; ~3,5 a la vista). armar3d.js `desliza()` (los puntitos siguen la tira;
  se esconde si entra todo); los puntitos son `span` (con `i` tomaban el estilo del número del paso). La pulsera bajó apenas en el 3D de celular
  (`0.14 → 0.12` en armar3d-escena.js ×3 y `ubicaPoster` de armar3d.js; pedido: "apenas más abajo, apenas solamente").
- **Banners de categorías en celular**: la mitad de espacio en blanco (8 px por fuera y 6 entre fotos; antes 15 y 11) y fotos más altas (Disney cuadrada,
  Aritos 2:1,2, Pulseras/Charms 3:4,3); el lugar reservado del primer cuadro se recalculó (paginas.css 16 d).
- **"Seguir en Instagram | Seguir en TikTok" en una fila en celular** (desde 375 px; más angosto dicen "Instagram | TikTok": `.pnt-rh-seguir` en redes.tpl).
- **Vista previa: "No se pudo traer la página de Tiendanube" (502)** — fue un corte momentáneo. `tienda-local.mjs` ahora reintenta 2 veces los GET (no los
  POST del carrito) con 30 s de tope, y si igual falla una página muestra una pantalla blanca "La tienda tardó en responder" que se recarga sola a los 2,5 s.

## 🛒 Pedidos de la noche del 2026-11-15 — carrito, stock de los armadores y checkout
- **Carrito: cuánto falta para el envío gratis** (pedido: "me debe decir cuánto me falta para llegar al envío gratis, además de decirme cuál es el monto"):
  la barra rosa dice "Te faltan **$X** para tener envío gratis" (o "¡Ya tenés envío gratis!") y abajo "Envío gratis en compras desde $150.000". Va en el
  carrito lateral y, desde ese día, también en la PÁGINA del carrito, arriba del resumen (marca.js `barraEnvio`, paginas.css 18). Con el carrito vacío no
  se ve. Prueba con un carrito de prueba real que se vacía solo: `node herramientas/revision/_envio-gratis.mjs <carpeta>`. **Ojo:** el monto sale del texto
  de la barra de anuncios; la tienda NO tiene un envío gratis con mínimo que Tiendanube informe (si lo tuviera, Lima mostraría su propia barra en el
  carrito): confirmar en el panel que el envío gratis desde $150.000 de verdad se aplique.
- **Armadores: lo que no tiene stock NO aparece** (pedido: "si un arito o pulsera o charm no está disponible, no debe aparecer"): charms y aritos con
  `st: 0` y pulseras sin ningún talle con stock no se arman (`leeDatos` de armar3d.js; filtro de `DATA` en oreja3d.js, a mano). Los talles sin stock de una
  pulsera que tiene otros siguen como "Sin stock" (no se eligen). Si la tienda rechaza algo al agregarlo (se agotó después), desaparece en ese momento
  (`agota` / `agotaTalle`; en aritos `agota`). Prueba: `node herramientas/armador/pruebas/stock.mjs` (15 ✔).
  Datos actualizados ese día contra la tienda: charms con `sincroniza_charms.mjs --precios --agotar-ausentes` (Baby girl 1; **Mickey Shine y Huella crystal
  ya no existen**); pulseras a mano (Heart cristales 19 cm sin stock, Cierre de rosa 19 cm: 4, **Cierre árbol family ya no existe**); aritos a mano
  (**Tres circonios y nácar y Moño listón ya no existen**). **El stock de los armadores es una foto del día**: re-sincronizar antes de subir y cada tanto.
- **Checkout con la paleta completa** (checkout.scss.tpl): botones y etiquetas rosas con letra BLANCA, y los tokens del `:root` (acento, texto, fondo,
  botones, etiquetas, cabecera y pie) con la paleta en vez de los colores del admin. Es un .tpl: solo se ve al publicar.
- **SIEMPRE 3 charms y 2 aritos de entrada** (2026-11-16, pedido: "siempre tiene que aparecer como mínimo 3 charms por defecto y 2 aritos por
  defecto. En caso de que se venda alguno de los que estaban por defecto, reemplazarlo por otros"): los pedidos (`PEDIDOS_DE_ENTRADA` en armar3d.js:
  Painter, Mickey Shine, Stitch; `data-ejemplo` de oreja.tpl: Estrellita rose y Argollita cadena gold) que tengan stock y, en el lugar de cada uno que
  no, otro con stock elegido solo: charms del mismo tema y forma (cuenta/colgante), si no del mismo tema, si no de la misma forma; aritos del mismo
  tema (nunca un ear cuff en el lóbulo); entre esos, el de más unidades. Hoy: Painter, **Mickey y Minnie reversible** (por Mickey Shine) y Stitch;
  aritos sin cambios. Lo que la tienda rechaza al agregarlo queda anotado **12 h en ese navegador** (localStorage `pnt-agotados-v1`): al volver a
  entrar no aparece y, si era de entrada, se reemplaza. **Póster:** el .tpl anota con qué combinación se sacó (`data-poster-de`, lo escriben
  `pruebas/poster.mjs` y `pruebas/poster-oreja.mjs`); si la de entrada de hoy es otra (`data-entrada`), el póster no se muestra (`posterVale`).
  Cuando un reemplazo cambie la de entrada (al sincronizar el stock), regenerar el póster. Prueba: `pruebas/stock.mjs` (28 ✔) y `funciones.mjs`
  (lee la combinación de entrada de la página: `data-entrada`).
- **Vista previa: "HTTP ERROR 431" otra vez (2026-11-16)**: las cookies de `localhost` (las comparten TODOS los proyectos locales y puertos) pasaron
  los 256 KB que aceptaba el preview. tienda-local.mjs ahora acepta hasta 2 MB (Chrome manda como mucho ~720 KB por sitio) y, si pasan los 32 KB, anota
  en la consola y en `%TEMP%\panthera-preview-cookies-5700.txt` cuáles pesan más (solo los nombres). Vaciarlas: `localhost:5700/__limpiar-cookies`
  (también desloguea de los otros proyectos locales). Nuestro código no escribe cookies.

## 🏷️ Ofertas = la categoría "Ofertas" de la tienda y carruseles sin repetir (2026-11-16)
- **Categoría creada con el MCP** (pedido: "creá la categoría Ofertas y agregá uno solo para probar… que tenga la estética que tiene hoy la categoría
  falsa… y que el carrusel de ofertas de inicio muestre lo que hay en la categoría"): "Ofertas", en la raíz, **OCULTA**, con **Pulsera Silver Flower**
  de prueba. Su dirección es `/ofertas/` (`PNT_OFERTAS` al principio de marca.js). **Tiendanube no muestra la página de una categoría oculta** (da
  "no encontrada" con código 200, aunque el MCP diga que "la dirección anda"); hacerla visible lo frenó el modo automático: lo decide el usuario
  (panel → Productos → Categorías, o un permiso para `update_category_visibility`).
- **Código (anda solo en cuanto la categoría sea visible):** la página `/ofertas/` tiene la estética de la página armada (franja SALE con "Hasta X% off" y
  "+X% extra en transferencia" de sus productos; tarjetas rojas: `listados()` las envuelve en `.pnt-ofertas-grilla[data-store=home-products-sale]`;
  `html.pnt-pag-ofertas` desde el primer cuadro por ORDEN_TEMPRANO de layout.tpl / tienda-local.mjs); Ordenar, Filtrar y "Ver más" son los de la
  tienda. **"No los dejes escapar" muestra los productos de la categoría** (`mvDeOfertas`: baja `/ofertas/` y reemplaza las tarjetas que eligió el panel;
  mientras no anda, quedan las del panel; sin productos, la sección no se muestra). Menú, botón del cartel, tarjeta roja y "Ver todos" → `/ofertas/`; la
  dirección vieja `/todos-los-productos/?ofertas` redirige ahí. **La ficha va en rojo si el producto está en la categoría** (`EN_OFERTAS`, del estado
  de la tienda; ya no baja el inicio). Se borró la página armada (`ofertasDelInicio`, `pnt-ofertas-items-v1`, paginas.js 14). Prueba:
  `node herramientas/revision/_ofertas-cat.mjs [compu|celu]` y el grupo `ofertas` de pruebas-46-115.mjs (ya apunta a la categoría).
- **Carruseles del inicio SIN tarjetas repetidas** (pedido: "no quiero que se repitan"): ya no se copian (antes 3 → 3 × 3). Con 6 o más dan la vuelta;
  con menos avanzan solos y vuelven al principio (`rewind`); si entran todas quedan quietos y sin "Deslizá" (`watchOverflow`/`isLocked`). Sin vuelta,
  los puntitos siguen la posición (`sw.progress`). Las pruebas del inicio miden posición (tarjeta activa + desplazamiento): 38 ✔.
- **"Los más elegidos" con 10 productos:** el usuario eligió marcarlos como destacados en el panel (Diseño → Organizar productos; el MCP no llega) desde
  su Chrome. Propuestos (más vendidos con stock ≥ 2): Baby boy, Aro cuernito green, Argollitas corazón medium, Zapato Cenicienta, Mom (con corazón
  nácar rosa), Home happy place y Aro plane, sumados a Jazmín, The Moon y Broche Mickey y Minnie. Pendiente: el Chrome no tenía la sesión de Tiendanube.

## 📱 Pedidos del 2026-11-16 (desde el celular, sin vista previa: NO probados en la tienda) — paginas.js 0, paginas.css 20–21, marca.js
- **Alto FIJO en celular** (pedido: "la altura de las secciones en mobile debería ser fija… cuando aparece la barra del navegador se achica y cuando
  desaparece se agranda"): paginas.js sección 0 mide UNA vez `--pnt-alto-l` (100lvh), `--pnt-alto-s` (100svh) y `--pnt-vh` (1vh) en píxeles y los
  vuelve a medir solo si cambia el ANCHO (girar). paginas.css 20 los usa para el hero (+160 px), el cartel y el lugar de los armadores; la última
  regla de `armar3d.css` y `oreja3d.css` usa `var(--pnt-vh,1vh)*46` para el 3D (oreja3d.css a mano: repetirlo si se regenera con construye_tienda.py).
- **"No los dejes escapar" = LITERALMENTE la categoría Ofertas**: `home-featured-products.tpl` arma la sección aunque el panel no tenga productos
  "en oferta", y `mvDeOfertas` ya NO deja las del panel: si la categoría no se puede leer (oculta), tarda > 5 s o está vacía, la sección se esconde.
  **La categoría tiene que estar VISIBLE** en el panel para que se vea algo. Si la tienda no trae la sección (sin productos "en oferta" en el panel; y
  la vista previa no usa los .tpl), `mvSeccionOfertas` la arma copiando la estructura de "Los más elegidos" justo debajo.
- **Carruseles del inicio con el dedo**: en pantallas táctiles arrastre libre con inercia (`freeMode` + `freeModeSticky`, speed 450; Swiper 6.3.2) y el
  avance automático se frena mientras el dedo está apoyado (vuelve 2,5 s después). En compu igual que antes.
- **Mundo Disney más compacto en celular** (paginas.css 21 a) y **sin la historia de Collares en celular** (21 b, por su aria-label).
- **3D más nítido en celular** (pedido: "en mobile los charms, la pulsera y los aritos se ven con mucha menos calidad que en la compu"): `dprDe()` en
  `armar3d-escena.js` y `oreja3d-escena.js` (a mano: repetirlo si se regenera la oreja): con el escenario de < 700 px el piso es 2 píxeles por punto y el
  nivel alto usa 3 (antes tope 2 y bajaba a 1,5 / 1,25 con cualquier cuadro lento del scroll). En compu igual.
- **Celular, más pedidos del 2026-11-16** (paginas.css 21 c–f, secciones.js): WhatsApp a 28 px del borde y cartel del aniversario 20 px más arriba;
  Mundo Disney en 20 s; **mientras el 3D de un armador llega o está pegado arriba, la barra rosa y la isla se esconden** (`html.pnt-3d-arriba`,
  secciones.js) y el escenario se pega a 8 px del borde (`--pega`); "Cómo cuidar tu plata" con letras más chicas.
- **Filtro por metal en los dos armadores** (pedido 2026-11-16: "que también se pueda filtrar por dorado o plateado"): en el panel de "Filtrar", debajo
  de los temas, la fila "Metal" (Todos / Plateado / Dorado), combinable con el tema (`aplicaFiltros`, chips con `data-m`; tarjetas con `data-me`).
  Charms: `me: 'oro'` en armar.tpl (sin `me` = plateado); sacado de las fotos: Flor rose cristal (rose gold), Travel lover, Árbol gold y Mickey gold.
  Aritos: el metal de la argolla de `arg` (oro/plata) y `me` a mano en los ear cuffs (Moño Minnie oro, Shine silver plata). oreja.tpl/oreja3d.* a mano:
  repetirlo si se regenera con construye_tienda.py. Charms nuevos (sincroniza_charms.mjs): si son dorados, agregarles `me: 'oro'`.
- **Ofertas por encima de la estética normal** (pedido 2026-11-16): en cualquier listado/carrusel, la tarjeta de un producto de la categoría Ofertas va
  roja con "Ahorrás" (`.pnt-es-oferta`; ids de `/ofertas/` en `window.PNT_OF_IDS`, caché 30 min `pnt-of-ids-v1`, final de marca.js). La fila "Ahorrás"
  se arma en todas las tarjetas con precio anterior y se esconde si no es oferta (`.pnt-mv-con-ahorro`). **Sin stock no se muestra** (paginas.css 21 m,
  y mvCarrusel saca esas tarjetas).

## 🎬 Video del hero sin espera (2026-11-18, pedido: "el video del hero tarda demasiado, sobre todo en mobile") — publicado
- El video lo arma un `<script>` chico al principio de `.section-slider-home` (`snipplets/home/home-section-switch.tpl`, caja
  `.pnt-hero-v[data-pnt-temprano]`, con `autoplay`), mientras el navegador todavía lee la página (1 MB). `heroVideo()` de marca.js usa esa caja y
  le suma cartel, oscurecido y pausa; si no está (la vista previa no usa los .tpl), la arma como antes.
- three.js y el armado temprano de los 3D esperan a `html.pnt-hero-andando` (12 s como mucho): `trasHero` en armar3d.js / oreja3d.js
  (oreja3d.js a mano: repetirlo si se regenera) y `esperaHero` en secciones.js.
- Medido en la tienda real con celular simulado (4G, CPU ×4): arranca a los ~2,8 s (antes ~13,5 s). Respaldo: `respaldos/2026-11-18-antes-de-hero-temprano/`.
- Video de "Visitanos" (2026-11-17): el mp4 traía un cuadro congelado de 1,2 s; se corrigió la duración de esos cuadros (sin recodificar).
- (2026-11-18, publicado) Video del hero a **0,954×** (era 1,06; "un 10 % más lento"): marca.js y el script temprano de home-section-switch.tpl.
- (2026-11-18, publicado) **Armá tu oreja en celular**: escenario apaisado (`aspect-ratio:1.42`, última regla de oreja3d.css, a mano) y en oreja.tpl
  `focoM [1400,1290]`, `altoM 1300` (más cerca y encuadrado abajo: la parte de arriba de la oreja queda afuera; los aritos que cuelgan entran).
  Ojo: con el escenario más alto que ancho (aspecto < 0,9) manda `altoCel`/`focoCel`, no `altoM`. Prueba: captura del escenario en 390×745.
- (2026-11-18, publicado) **Videos del celular de "Seguinos en redes"**: `transform: scale(1.08)` desde arriba (paginas.css 22): la marca de agua
  "KlingAI 4.0" (los ~50 px de abajo de cada video) queda afuera. Respaldo de lo anterior: `respaldos/2026-11-18-antes-de-aritos-video-redes/`.
- (2026-11-18, publicado) **Hero de celular con video NUEVO**: `hero/video-hero-m2.mp4` + `.webp` (Kling "Quiero que…" de Descargas, 10 s, 720×1200,
  sin audio, sin la marca de agua: se recortaron los 120 px de abajo; 1,6 MB). Hecho SIN ffmpeg (acá no se puede correr): Chrome con WebCodecs
  (VideoEncoder H.264) + un armador de mp4 propio. El viejo (`video-hero-m`) sigue en la tienda sin usar. Respaldo: `respaldos/2026-11-18-antes-de-video-hero-celu-nuevo/`.
- (2026-11-18, publicado, REEMPLAZA a video-hero-m2) Pedido: "el video en el hero de mobile a **máxima calidad** y en **1.1 de velocidad**". Celular usa
  `hero/video-hero-m3.mp4`: el ORIGINAL de Kling sin recodificar (1080×1920, ~20 MB; el m2 de 720 px / 1,6 MB "le bajaste la calidad, no quiero
  eso"). La marca de agua la esconde paginas.css 23 (`scale: 1.06` desde arriba, solo ese video en celular). Velocidad: celular 1,1, compu 0,954
  (marca.js `VEL` y el script temprano). Si alguna vez se quiere menos peso, hay una versión de 1080 px y ~12 MB en el historial de esta charla
  (no guardada en el repo). Respaldo: `respaldos/2026-11-18-antes-de-video-hero-celu-original/`.
- (2026-11-18, publicado) **"Volvé al video que había antes"**: el hero de celular vuelve a `video-hero-m` (el vertical de 4 s) a 0,954× como la compu.
  m2 y m3 quedan en la tienda y en `tienda/static/panthera/hero/` sin usar; se sacó paginas.css 23. Respaldo: `respaldos/2026-11-18-antes-de-volver-al-video-hero-celu/`.
- (2026-11-18, publicado) Video del hero a **0,811×** en compu y celular ("bajale un 15 % la velocidad"; era 0,954): `VEL` en marca.js y el script temprano. Respaldo: `respaldos/2026-11-18-antes-de-hero-mas-lento/`.

## 🔄 Armadores al día con la tienda + pares + ear cuff nuevo (2026-11-23) — en la tienda LOCAL, no subido
- **Sincronizado contra la tienda** (charms con `sincroniza_charms.mjs --precios --agotar-ausentes --nuevos`; aritos y pulseras comparados a mano con el
  MCP): charm nuevo **Minnie Shine** (`mins`); 10 charms que ya no existen quedaron `st: 0` (Adventure, Mickey manitos, Mickey Shine, Luciérnaga, Huella
  crystal, Cadena de seguridad Mickey, Rayito yellow, Vaquita, Estrella fugaz, Stars); aritos: Muñeca de Lilo y Saturn sin stock, precios de Lilo / Tres
  circonios / Moño listón, stock de Argollita cadena gold, Aro Plane y Chains. Pulseras sin cambios.
- **Ear cuff rectángulos gold** (`crec`): en 3D (`CUFF_3D.crec` + `geoCalado` en oreja3d-escena.js: dos bordes + 14 barritas = rectángulos calados). La foto
  (tarjeta) es un recorte de la foto en la cajita (herramientas: rembg + huecos por relleno; no hay script fijo).
- **Los 25 PARES con stock** (decisión del usuario 2026-11-14: "que se coloque solo 1 en la oreja… pero que diga que es un par y vienen 2"): filtro
  **"Pares"**, etiqueta "Par · x2" en la tarjeta, lupa "Par · vienen 2, uno para cada oreja", el carrito agrega 1 (= el par). Van **sin argolla 3D**
  (`sa: 1`): la foto es el aro entero, recortado de su foto PUESTA (de perfil, espejada para que mire como la oreja del armador) y colgado por (cx, ag);
  los pasantes (`pas: 1`) no se hamacan. Herramientas en `herramientas/oreja/`: `pares_hoja.py` (fotos y hojas), `pares_recorta.py` (+ `pares-cajas.json`:
  foto, caja, espejar), `pares_retoca.py` (sin acrílico / copiar el recorte del mismo modelo grande: corazón medium y small usan el de big),
  `pares_tienda.py` (fotos, contornos y filas de `oreja.tpl`; medidas a mano en `MEDIDAS`). Pruebas: `pruebas/cuff.mjs`, `pruebas/pares-ui.mjs`.
- ⚠ **`actualiza_datos_tienda.py` / `construye_tienda.py` reescriben la lista de `oreja.tpl`**: si se corren, después volver a correr
  `python herramientas/oreja/pares_tienda.py` y volver a poner a mano la fila de `crec` (y los cambios de oreja3d-escena.js / oreja3d.js / oreja3d.css).
- En esta compu (desde el 2026-11-23): Python 3.14 con pillow, numpy, scipy, opencv-python, rembg y onnxruntime; Real-ESRGAN en
  `herramientas/armador/realesrgan/` (release oficial, ignorado por git). `recorta_aros.py` ya no apunta a la compu vieja (`AMDRYZEN7`); otros scripts de
  `herramientas/oreja/` (muestra-aros, funciones, poster…) todavía sí.
- **Publicado el 2026-11-24** (pedido del usuario: "subí todo y subilo por ftp", después "subilo directo… no me preguntes"): todo `tienda/`
  (respaldo previo en `tienda-backup-ftp-2026-11-24/`). Subida = `npx tiendanube theme ftp push --yes` desde `tienda/` con `.nuvem` copiado un momento
  y borrado al terminar (subir.mjs sigue bloqueado).
- ⚠ **Al cambiar un archivo de los armadores, SUBIR SU `?v=`** (oreja.tpl: escena, css, contornos; layout.tpl: `panthera_v` y oreja3d.js; armar.tpl:
  escena, css, contornos). El 2026-11-24 no se cambió y los celulares siguieron con el `oreja3d-escena.js` viejo: el cuff nuevo se dibujaba con la foto de
  la tarjeta (en diagonal) en vez del 3D.
- `crec` (rectángulos) en 3D es un **arco abierto de ~220° hacia la cámara** y metido 0,17 en la oreja (`arco`, `dx` en CUFF_3D): el anillo entero
  parecía un barril sobre el pelo en el celular.
- **Ear cuffs de foto nuevos (2026-11-24):** Florcita celeste (`cflo`), Corazón con cristal (`ccor`), Moño kitty (`ckit`): recortados de su foto puesta
  con `pares_recorta.py` (cajas en `pares-cajas.json`), como el Moño Minnie. Charms: los 53 con stock de la tienda están todos en el armador.
- **Solitarios que faltaban (2026-11-24, publicados):** Minnie chain (`smch`), Bestia (`sbes`), Compromiso (`scom`) y Bright (`sbri`), con argolla 3D +
  dije de la foto (arg puesto a mano en oreja.tpl; recortes con `pares_recorta.py`; a Compromiso se le sacó la sombra de la pared). Sigue afuera solo
  "argollita silver and crystal 1108" (su única foto es una cajita con varios aros). Si el FTP da "425 Can't open passive connection", reintentar.
- **Fotos de las tarjetas vacías en iPhone 13 Pro (iOS más viejo que el 26) (2026-11-24, publicado):** el Safari viejo pone de fábrica
  `align-items:flex-start` en los `<button>`; cada tarjeta es un botón y el cuadro de la foto (`.card-f`, solo tiene la foto absoluta) quedaba con 0 de
  ancho (y con `aspect-ratio`, también 0 de alto). Arreglo en armar3d.css y oreja3d.css: `.card{align-items:stretch}` y `.card-f{width:100%;height:0;
  padding-bottom:100%}`. No sacarlos. Además, las fotos tienen un respaldo por medidas si el IntersectionObserver no avisa (`pideFotos`).
  **Probar en Safari viejo:** `playwright-core@1.27.1` trae WebKit 16.0 para Windows (`PLAYWRIGHT_DOWNLOAD_HOST=https://cdn.playwright.dev npx
  playwright-core install webkit`, con `devices['iPhone 13 Pro']`); no muestra 3D (WinCairo sin WebGL), pero sí la maqueta.

## 🔎 Revisión de los armadores contra la tienda (2026-11-26, publicado)
- **`node herramientas/revision/revisa_armadores.mjs`** (solo lectura; `--aplicar` corrige `armar.tpl` y `oreja.tpl`): compara las pulseras (y el stock de
  cada talle), los charms y los aritos (con pares y ear cuffs) con las páginas públicas de la tienda: precios, precio anterior, stock, variantes que
  cambiaron, productos que ya no existen (→ `st: 0`) y productos con stock de las categorías Charms, Aros y Pulseras para charms que faltan en los
  armadores. **Ojo: la tienda esconde lo que se queda sin stock** (la página da "no encontrado"): por eso un agotado figura como "ya no existe".
- Resultado de ese día: ningún precio cambió; stock al día (la venta #2505 agotó Huellita de cristal, Argollita Queen y la pulsera Rígida broche de
  circonios azules; tampoco están más Cuernito blue ni Cohete de cristal 2). **Sumados:** ear cuff **Florcitas verdes** (`cver`, plata) y **Argollita
  silver and crystal** (`a110`, solitario sin argolla 3D: `sa: 1`, recortada de la foto de la cajita y enderezada). Ya no falta ningún arito.
- Recorte de fotos puestas con piel (`pares_recorta.py`): si rembg se lleva piel de la oreja, en `pares-cajas.json` se agrega una **máscara a mano**
  (7.º elemento: elipses, tramos y rectángulos en píxeles de la foto de 640; ver `forma()`). Por color no se puede: la plata refleja la piel
  (`pares_retoca.py sin_piel` existe pero se come el metal).
- ⚠ En `oreja.tpl` la ÚLTIMA fila de la lista va **sin coma**: al sumar una al final, ponerle la coma a la anterior. Con una coma de menos el
  preview no renderiza la sección (avisa "no se pudo renderizar" en la consola) y en la tienda real se rompería.
- `herramientas/oreja/pruebas/elegir.mjs k1,k2` elige aritos tocando sus tarjetas y dice qué variantes irían al carrito (con los pedidos atajados).
- "Mundo Disney" (disney.tpl) no muestra precios: los `precio`/`transf` de su lista están viejos pero no se usan.
- **Fotos:** `node herramientas/revision/revisa_fotos_armadores.mjs` (solo lee) compara la foto de la tienda que se usó para cada recorte
  (`herramientas/armador/fuentes.json`; `herramientas/oreja/aros.json`, `pares.json`, `cuffs.json`) con la galería que tiene HOY cada ficha.
  La tienda corta los pedidos seguidos: el script va de a 2, con pausas y reintentos.
- Segunda revisión (2026-11-26, a la noche, después de que la tienda pasó de 20 % a 40 % + 10 % por transferencia): precios, precio anterior,
  stock y productos al día (52 charms y 97 aritos con stock, los mismos que las categorías de la tienda). Los armadores muestran el precio con
  transferencia con el % de la tienda (`TRANSF`): Valija rosa $58.800 → $52.920. Fotos: 144 de 149 con la foto de origen intacta y ninguna
  cambiada; los otros 5 son ear cuffs de esa semana sin registro (crec, cflo, ccor, ckit, cver). Las combinaciones de entrada tienen stock,
  así que los pósters siguen valiendo. No hubo nada que corregir.
- **2026-11-26 (tarde): la tienda bajó todo a −40 % y el descuento por transferencia pasó de 30 % a 10 %.** Precios de los armadores
  actualizados con `--aplicar`. El precio con transferencia de los armadores ya NO es fijo (`p * 0.7`): `TRANSF` en armar3d.js y oreja3d.js
  lo calcula de las tarjetas de la página (`data-variants`: precio vs. `price_with_payment_discount`), con 10 % de respaldo (oreja3d.js a
  mano: repetirlo si se regenera). Prueba: `node herramientas/armador/pruebas/_transf.mjs`. Las tarjetas, la ficha y los bloques ya usaban
  los datos de la tienda. Cuotas: siguen 3 sin interés.
- **Tercera revisión (2026-12-01, pedido: "volvé a revisar si agregaron productos, quitaron/vendieron alguno o ajustaron precios"):** 188
  productos visibles, los mismos que la noche del 30/11; todas las variantes a −40 % y −10 % extra por transferencia; ningún precio cambió
  (con el MCP: nada editado en el panel desde el 30/11 a las 17:18). Desde la revisión del 26/11: 5 ear cuffs nuevos del 30/11 (ya estaban en
  "Armá tu oreja") y se agotaron Silver Flower y Broche de cristales circulares (pulseras), Magic, Family y Corazón pink mini (charms),
  Argollita silver and crystal y Argollitas corazón silver small: todo eso ya estaba sin stock en los armadores. Lo único nuevo: Argollitas
  cubic 3 → 2 (aplicado en oreja.tpl; publicado el 2026-12-02 junto con la Navidad). La pulsera de entrada ya es Heart cristales 21 cm (la Silver Flower está agotada) y el póster
  coincide. Para comparar el catálogo entero entre dos días: `catalogo.mjs` / `compara.mjs` del scratchpad de esa charla (no quedaron en el repo).
- Ojo con `npm run diferencias`: el CLI compara **tamaño y fecha**, no el contenido (`needsUpload`: distinto tamaño o más de 2 s de diferencia).
  `revisa_armadores.mjs --aplicar` reescribe armar.tpl y oreja.tpl aunque no cambie nada, así que después los dos figuran como "modificados".

## 🎬 Video del hero: compu más rápido + arreglo del script temprano (2026-11-26, publicado)
- Velocidad: **compu 0,892×** ("en desktop se ve demasiado lento" → "aceleralo un 10 %": 0,811 × 1,1); **celular sigue en 0,811×**. Está en `marca.js`
  (`VEL`, con el mismo corte de 767 px) y en el script temprano de `home-section-switch.tpl` (`var vel = m ? 0.811 : 0.892`).
- **Arreglo:** desde el 18/11 (cambio "volvé al video que había antes") al comentario `{# Panthera … #}` de `home-section-switch.tpl` le faltaba el
  `#}`: el script temprano del video, el slider y el cierre de la sección quedaban comentados → el video lo armaba marca.js (más tarde) y todas las
  secciones del inicio quedaban adentro de `.section-slider-home`. Comprobado en la tienda real (Chrome, compu y celular): un solo video, arranca
  solo, velocidad correcta, sin errores y sin secciones adentro del slider. Al tocar un comentario Twig largo, revisar que siga cerrando con `#}`.

## 🔥 Hero de la campaña "50 % OFF" (2026-11-26) — publicado
- Pedido: *"el público que ingresa a la web lo hace porque hay un 50 % off… vamos a traer gente de una publicidad de un video que dice que
  tenemos 50 % de descuento… necesitamos enfatizar en eso"*. La oferta de la tienda ese día: **40 % en toda la tienda + 10 % extra con
  transferencia** (con la transferencia queda en ~46 %; el usuario decidió presentarlo como 50 %: "con el 10 % de transf es como el 50").
- Medido antes (tienda real, primera visita): el visitante de publicidad entra casi siempre desde el celular (234 de 237 visitas pagas en
  3 meses). En celular el aviso de cookies tapaba el cartel entero, el "50 %" era la cinta diagonal de 8 px, el titular decía "Aniversario",
  en un celular de gama media el cartel aparecía a los ~8–9 s (lo armaba marca.js) y el primer precio quedaba a ~2,9 pantallas.
- Ahora: **el cartel viene ESCRITO en la página**: `snipplets/panthera/hero-oferta.tpl`, incluido al principio de la sección del slider en
  `home-section-switch.tpl`. Su script temprano lo mete en la caja del video. En la vista previa, `tienda-local.mjs` lo inserta (entrada de
  SNIPPLETS con `id`: `quitaElemento` saca el publicado) y `heroVideo()` de marca.js lo mete en la caja. marca.js ya no arma el cartel.
  Textos: "Aniversario · 5 años" / **"50% OFF en toda la tienda"** / botón "Comprar con 50% OFF" →
  `/todos-los-productos/?sort_by=best-selling` (más vendidos primero) / "3 cuotas sin interés". Diseño: **paginas.css sección 24**.
  **El 50 % va DIRECTO, sin condiciones ni desglose** (se le había agregado "con transferencia" y "40 % en toda la tienda + 10 % extra";
  el usuario: *"yo no te pedí eso, te pedí que directamente hablaras del 50 %"*). No volver a agregarlos.
  Celular: a todo el ancho y 160 px sobre el borde visible: arriba del botón de WhatsApp, que Lima sube 60 px mientras está el aviso de cookies.
  Aviso de cookies en una fila, con el texto corto "Al navegar aceptás el uso de cookies." (`snipplets/notification.tpl`). En celular,
  ~~"Los más elegidos" va antes de los banners de categorías~~ (sacado el 2026-12-02: ver "🎄 Navidad", al final). Franja rosa **quieta** con "50% OFF en toda la tienda"
  (`CAMPANA_FRANJA` al principio de `franja()` en marca.js; vacía = vuelve la franja en movimiento con los textos del panel).
- Tarjeta roja del inicio y franja SALE de /ofertas/: "Hasta 50 %" por `OFERTAS_HASTA = 50` (pedido del usuario en otra sesión). Si ese 50
  sale de OFERTAS_HASTA, la franja SALE dice solo "Hasta 50% off": sin el "+10 % extra en transferencia", que al lado se leía como 60 %.
- Medido después (tienda real): el cartel sale con el primer dibujo (gama media ~4–5 s, antes 8–9 s; el "50%" pasó a ser el elemento más
  grande de la pantalla). El primer precio en celular queda a ~1,5 pantallas. Sin choques con WhatsApp, el aviso de cookies ni el menú en
  9 tamaños, de 375×548 (iPhone SE dentro de Instagram) a 1920×1080. Prueba: `node herramientas/revision/hero-campana.mjs [tamaños]`
  (con `URL=https://www.pantherajoyeria.com.ar/` para la tienda real).
- Para volver al cartel del aniversario: el bloque comentado de `hero-oferta.tpl`. ⚠ Si cambia el descuento de la tienda, cambiar los
  números de `hero-oferta.tpl` y `CAMPANA_FRANJA`. Los armadores ya toman el % de transferencia de la tienda (`TRANSF`, otra sesión).
- ⚠ **Dos sesiones en el mismo repo:** un `ftp push` sube TODO lo cambiado de `tienda/`, también lo que otra sesión tiene a medio hacer. Ese
  día otra sesión subió los armadores y, sin querer, este hero antes de terminar de probarlo. Antes de subir: `ListAgents` + avisarse con
  `SendMessage`.
- Celular: el cartel es ~12 % más chico (pedido: "apenas más pequeño el cartel en mobile"; 214 → 190 px de alto en 390 × 664). Se probó
  "50% OFF en toda la tienda" en BLANCO sobre vidrio oscuro y el usuario pidió volver: *"devolvele el color negro"*. Queda negro sobre
  el vidrio blanco ("OFF" en el rosa del precio).
- Todo publicado el 2026-11-26 (`panthera_v` '20261126e'). La primera subida desde esta sesión la frenó el control de permisos; con el
  "subilo" del usuario pasó.

## ⭐ Reseñas de muestra por tipo de producto (2026-11-30) — publicado (panthera_v '20261130f')
Pedidos: *"revisá con lujo de detalle todas las reseñas… no tiene sentido que se hable de talle en un arito"*, después *"reducí un poco la
cantidad de reseñas por producto, donde había 8 poné 6… y si hay menos, adaptá el contenido y el tamaño de las reseñas a la pantalla"*.
- **Antes** (simulado sobre los 188 productos visibles): 24 textos para todos, 18 en femenino ("es más linda", "la uso con las otras"):
  de 711 reseñas, ~500 no concordaban con su producto (aritos, charms, anillos, pares); 23 hablaban del talle sin talles; 19 decían "quiero
  los aritos que hacen juego" en un arito; en 112 de 132 productos el promedio no salía de sus estrellas ("4,3 · 1 reseña" de 5); ear cuffs
  subidos ese día tenían reseñas de "hace 3 meses"; "llegó rápido a Bahía" (el local está en Bahía) y "notita escrita a mano" (no sabemos).
- **Ahora**: `window.PNT_RES` al principio de marca.js (después del interruptor), una sola cuenta para la tarjeta y la ficha:
  - Tipo por las categorías de la tienda (ids), el nombre y la descripción: pulsera, brazalete, charm, dije (para cadena), colgante, anillo,
    solitario (arito / argollita), par (aros / argollitas), earcuff, portacharm. Si no se sabe: solo textos que no nombran al producto.
  - Textos por tipo con `{o}`/`{lo}` para el género; `req` (talle, charms, cierre, piedras, disney), `no` (nada de "casamiento" ni "ir a
    trabajar" en una pieza Disney), `uso` (días que ya lo tenía), `tema` (uno por producto: envío, WhatsApp, local, regalo…), `autor: h`
    (los que le regalan a la novia firman varones), día de la madre solo en las semanas después del 3.er domingo de octubre.
  - Cantidad: la de antes × 0,75 (de 1 a 8; donde había 8 hay 6). Sin reseñas, igual que antes: ids que terminan en 0/5 o con resto 0 de 11.
  - Fechas: el alta se estima por el id (`ANCLAS`: productos con su alta real, del MCP); ninguna reseña antes del alta + 7 días; un producto
    nuevo arranca sin reseñas y las va sumando. Si pasan meses, agregar un ancla nueva (id y fecha de un producto recién subido).
  - Estrellas: la más nueva siempre de 5, a lo sumo 2 de 4, promedio ≥ 4,2; se muestra el promedio de las que se ven.
  - Con 1 o 2 reseñas, la primera habla del producto y ninguna es una frase suelta de menos de 40 letras.
- **Diseño con pocas** (marca.css, "Pocas reseñas"; `data-cant` lo pone `armarResenas`): compu 1 = cita destacada centrada a todo el
  ancho, 2 = mitades, 3 = tercios; tablet 1 = centrada; celular 1 = a todo el ancho. Con 4 o más, como antes (4 / 2 / 84 %).
- **Prueba**: `node herramientas/revision/resenas-muestra.mjs` (baja la tienda, las arma con el código de marca.js y revisa concordancia,
  talles, temas, promedios y fechas; `--guardar`/`--datos archivo.json`, `--todo` lista todas, `--dias N` simula el futuro).
- ⚠️ `PNT_RESENAS` sigue en 2: las inventadas se ven en la tienda publicada (decisión del usuario al subir: "subilo así como está, no
  cambies nada"). Respaldo de antes: `respaldos/2026-11-30-antes-de-resenas-por-tipo/`.
- Publicado el 2026-11-30 con el OK doble del usuario (3 archivos: marca.js, marca.css y layout.tpl con `panthera_v` '20261130f').
  Ojo al verificar: con `curl` el CDN puede devolver el archivo nuevo mientras Chrome sigue recibiendo el viejo con el mismo `?v=` (otra
  copia del caché). Lo que cuenta es que el HTML de la tienda pida el `?v=` nuevo; Tiendanube tarda unos minutos en regenerarlo.

## 🎄 Navidad (2026-12-01) — PUBLICADO el 2026-12-02 (`panthera_v` '20261201a')
Subido con el OK doble del usuario ("cuando termines subilo" → "¿Estás seguro?…" → "Sí, subilo"; se le avisó que la tienda todavía no tenía
cargada la promo). 9 archivos: navidad.css, navidad.js y hero/navidad.webp (nuevos), marca.js, layout.tpl, home-section-switch.tpl,
hero-oferta.tpl, armar.tpl (sin cambios de contenido, solo la fecha) y oreja.tpl (stock de Argollitas cubic). Antes de subir: hero-campana.mjs en
9 tamaños sin choques (lo único que "sale" del cartel en compu/tablet es el arbolito, a propósito). Comprobado en la tienda real (compu y celular):
la página pide `?v=20261201a` a los ~80 s, foto, cartel, franja, nieve, bolas, dibujos de los títulos y sorpresas andando, sin errores de JavaScript.
Pedidos: *"la última foto que tengo en descargas como hero section, tanto en desktop como en mobile, quitar el video momentáneamente. Hay que
darle un aspecto navideño no solo al hero sino a toda la web. Además reemplazar el cartel con 40% de transferencia + 10% off, etcétera, y todo
lo que hable de 50% de descuento por esto: 3x2 en todos los productos, combinás como quieras · 20% off efectivo o transferencia · 3 y 6 cuotas
interés"*; después: efectos que aparezcan cada tanto (gorrito, dulces), "utilizá estos" (referencias: arbolito, dulces, gorro de Papá Noel
rojo) "flotando por la web… en lugar de estos" (los copos de los títulos), "quitá estas luces" y "que cada tantos segundos aparezca uno de
estos en un costado de la pantalla, grande, moviéndose, y se vaya". Respaldo de antes: `respaldos/2026-12-01-antes-de-navidad/` (con la foto original).
- **Hero = foto** (`static/panthera/hero/navidad.webp`) en vez del video. **Desde el 2026-12-02 (pedido: "usá la última foto que tengo en
  descargas tanto para el hero en mobile como en desktop") es "Elegancia en rosa y dorado.png"** (1024×1536, la misma escena más abierta; reemplazó a "Lujo sutil con Panthera Universe" el mismo día:
  mesa, caja, bolsa y café), con el MISMO nombre de archivo (la plantilla publicada lo pide así) y el mismo encuadre; la anterior (la WhatsApp
  del 1/12, 1066×1600) está en `respaldos/2026-12-02-antes-de-foto-hero-nueva/`. **Publicada el 2026-12-02.** La pone el script
  temprano (`home-section-switch.tpl`, variable `foto`) y, en la vista previa (trae el script publicado, con video), `heroVideo()` de marca.js
  (`HERO_FOTO`). **Para volver al video: `foto = ''` y `HERO_FOTO = ''`.** La foto pone `html.pnt-hero-andando` al cargar (los 3D lo esperan).
  Compu/tablet: foto a la derecha (58 % / 54 % del ancho) fundida con un fondo rosa con destellos; el cartel centrado en la parte rosa (con la
  foto, el buscador de la isla va con letra negra: `esFoto` de marca.js). **Celular** (pedido: "el cartel no debe tapar la bolsa que dice
  Panthera"): el cartel ARRIBA (128 px) y la foto (720 px de alto) empieza detrás de él: debajo quedan los anillos y la caja con el logo.
- **Cartel** (`hero-oferta.tpl`, clase `pnt-hon`; el anterior quedó comentado ahí): "Navidad" · **3x2** en todos los productos · Combinás como
  quieras · **20% OFF** en efectivo o transferencia · **3 y 6 cuotas** sin interés · Comprar ahora. Textos tal cual ("cuotas interés" →
  "sin interés", como dice la barra del panel; "Combinas" → "Combinás"). Es un regalo con moño rosa; en compu asoman detrás el arbolito y los dulces.
- **La promo en el resto** (`PNT_PROMO` al principio de marca.js): franja rosa (sus textos + los del panel que no tienen "%"), tarjeta roja de
  "No los dejes escapar" (3x2 / en todos los productos) y franja SALE de `/ofertas/`. `OFERTAS_HASTA` quedó en 0, sin uso.
- **`navidad.css` + `navidad.js`** (todo lo navideño; van después de paginas.* en layout.tpl y en `agregarMarca()` de tienda-local.mjs). **Para
  sacar la Navidad: quitar esas dos líneas** (y volver el hero al video, arriba).
  - Nieve: dos capas con baldosas de copos al azar (600 y 440 px) que caen con `transform` (no un elemento por copo); en el hero y en el pie
    (rosa y dorada). Bolas colgando en el hero (compu): una pieza cada una (hilo + bola en fondos); se hamacan 6 veces y quedan quietas.
  - **Dibujos** (arbolito, bastón, caramelo, gorro rojo y grupo de dulces): propios, en el estilo de las referencias del usuario,
    con sus colores de siempre (rojo/verde/blanco): **excepción a la paleta pedida por el usuario**. Son las variables `--pnt-ic-*` de
    navidad.css (SVG en data URI).
  - **Cambios del 2026-12-02 (PUBLICADOS el 2026-12-02)** — no deshacer: **sin chupetines** en ningún lado ("estos no quiero que los uses
    más": se borró `--pnt-ic-chupetin`; el grupo que asoma detrás del cartel ahora es el bastón + un gorro de Papá Noel: "quitá el dulce de la derecha y el de la izquierda, el del medio dejalo, y poné al lado suyo un gorro"). **Los
    dibujos SOLO en el hero y en las categorías** ("los iconos/emojis solo en el hero y en las categorías de los productos, no en
    detalles"): queda el arbolito en el título de las páginas de categorías (`body.template-category .page-header .h1`); ningún título
    del inicio, de la ficha (reseñas, "Te va a interesar") ni de la búsqueda, y la franja rosa sin copitos. Antes de esa regla el usuario
    había pedido gorrito en "Armá tu combinación de aritos", árbol en "Armá tu pulsera" y quitar los de Disney, Cómo cuidar, Visitanos y
    Seguinos en redes: la regla general los dejó a todos sin dibujo. **Después pidió dos excepciones:** gorro de Papá Noel en "Los más elegidos" y arbolito a la izquierda del "Precio antes" del título de Ofertas ("No los dejes escapar"). Respaldo: `respaldos/2026-12-02-antes-de-foto-hero-nueva/`.
  - **Luces bajo la barra: hechas y sacadas** (pedido: "quitá estas luces"). No volver a ponerlas.
  - **Sorpresas** (`SECUENCIA` en navidad.js): la primera a los 6 s y después cada 15–22 s; una de cada dos es un **dibujo GRANDE que se asoma
    por un costado, se mueve y se va** (con el cartel a la vista: en compu entra por el lado de la foto, en celular por debajo del cartel); las
    otras: **gorrito rojo sobre la P del logo**, dibujos que **suben flotando**, bastón, regalo que se abre, caramelo que pasa rodando, estrella
    fugaz y nevada corta. **Desde el 2026-12-02 salen solas SOLO las figuras (arbolito, gorro y bastón, `FIGURAS` en navidad.js: "que aparecieran de vez en cuando en la pantalla unos segundos y se fueran"): dos veces una grande que se asoma y una vez varias flotando, en TODO el inicio y en las categorías (no en la ficha, carrito, cuenta ni búsqueda)**; las otras quedan solo para probar con `?pntsorpresa=`. (Un rato antes se habían limitado al hero; la
    restricción se sacó.) Nunca con una ventana, el menú, el buscador o "Ordenar" abiertos, ni mientras se escribe. No tapan
    clics. Probar una: `?pntsorpresa=asoma` (gorro, flotan, baston, regalo, caramelo, estrella, copos) o `PNT_NAVIDAD.sorpresa('asoma')`.
- **Fluidez (medido con traza de Chrome, página quieta):** cada animación que no para hace recalcular, EN CADA CUADRO, ese elemento y todo lo de
  adentro (en esta página cuesta ~0,2–0,3 ms por pieza). Por eso: dibujos de los títulos quietos, el cartel flota 4 veces y queda quieto, y el
  moño, los copos y las bolas son una sola pieza (fondos). Pasados ~30 s cuesta lo mismo que sin Navidad (1,1 s de estilos cada 4 s, cuadros completos).
- Pruebas: `herramientas/revision/hero-campana.mjs` (9 tamaños, sin choques con WhatsApp, cookies ni la barra; ya lee el "3x2"), capturas en compu,
  notebook, tablet y 5 celulares, sin errores de JavaScript.
- ~~La tienda todavía NO tiene esta promo (2026-12-01)~~ → **Desde el 2026-12-03 la tienda SÍ la tiene** (revisado en la tienda pública):
  etiqueta "3x2" en todas las tarjetas y **probado en un carrito real** (3 productos $293.600 → total $198.400: el más barato gratis; carrito
  vaciado después), 20 % por transferencia en todos, **sin el −40 %** (ya no hay precio anterior: los precios subieron ×1,667, p. ej. pulseras
  $81.400 → $135.600) y 3 cuotas sin interés hasta ~$98.000 / **6 desde ~$100.000** (dato de Mercado Pago de cada producto).
- **Armadores el 2026-12-03:** `revisa_armadores.mjs --aplicar` pasó todos los precios al precio nuevo y actualizó stock (volvieron: Mickey Shine,
  Luciérnaga, Huella crystal, Stars, Corazón pink mini; Heart cristales 19 cm y Cierre árbol family 18/19 cm). Local, **sin subir**; respaldo en
  `respaldos/2026-12-03-armadores-antes-de-precios-sin-40/`. Con Mickey Shine de vuelta, la combinación de entrada vuelve a ser Painter + Mickey
  Shine + Stitch y el póster (`data-poster-de` "pain,mmre,stit") ya no coincide: regenerarlo con `pruebas/poster.mjs` (necesita la vista previa).
  ~~Faltan en los armadores 29 charms y 6 pulseras~~ → **sumados el mismo día** (ver "Actualización del 2026-12-03", al final).

## 🔄 Actualización del 2026-12-03 (pedido: "arreglá todo eso y actualizalo todo… revisá toda la web y pulila") — PUBLICADO
Subida autorizada por el usuario con el OK doble y, para esta tarea, "Sí, y lo demás sin preguntar" (vale solo para esta tanda).
- **Precios y stock de los armadores** con `revisa_armadores.mjs --aplicar` (la tienda sacó el −40 %: precios ×1,667). Publicado primero (urgente).
- **29 charms nuevos** (`sincroniza_charms.mjs --nuevos` + a mano): tral, micx, gati, bell, brux, minx, arbg, magm, min2, gala, arie, prin, cohe,
  mic2, lilo, blue, cenx, cade, olaf, prit, corr, avio, cari, micc, floc, infi, the, gat2, dog. Lo que el script hizo mal y se corrigió:
  nombres crudos ("bella y bestia-1931" → "Bella y Bestia"; repetidos con otro: "Travel lover silver", "Brújula colgante", "Princesa
  Cenicienta"), **tipo** (las figuras con el agujero en la cabeza son cuentas `c` con `ag` 0,32–0,47 y `alto` 0,62; Gatitos, Corazón con alas
  y Árbol galaxia son colgantes), Tiana a "Disney", Cadena de seguridad estrellita con `hueco: 'no'` (como la de Mickey). **Fondo negro:**
  Árbol galaxia y Blue star venían sobre negro → `<k>-original.webp` + fondo blanco con rembg y recorte de nuevo (Blue star con `--ia`).
  **Fotos .jpg:** Gatito ovillo y Dog lover (productos viejos) solo existen en `.jpg` en el CDN (el script pide `.webp` → 403): bajadas a mano.
- **6 pulseras nuevas** con su cierre modelado en 3D (`armar3d-escena.js`, "Seis pulseras más"; fotos en `herramientas/armador/referencias/`):
  Silver Flex (`liso`, barril liso), Hojita crystal and rose (`hojas`: barril grabado con hojas, piedritas y una hoja rosé + una de plata
  colgando), Flores white (`flores`: pétalos de esmalte blanco, piedrita amarilla y margarita colgando), Cierre Star (`estrella`: estrella de
  pavé), Stars (`tbarra`: estrella calada con pavé y barra en T) y Luna con estrellas (`luna`: medialuna de esmalte azul noche con piedras y dos
  estrellitas colgando). Miniaturas en `arma/bases/<k>.webp` (foto del producto recortada, fondo blanco). Los talles de STARS en la tienda dicen
  "17 CM"/"18CM": en armar.tpl van "17 cm" y la tienda los acepta igual (probado con un carrito real, vaciado después).
- **Póster de la pulsera regenerado** (Mickey Shine volvió: entrada = Heart cristales 19 cm + Painter, Mickey Shine, Stitch).
- **Precios en los armadores:** sin precio anterior dicen "$X lista" (como las tarjetas de la tienda), no "Ahora $X". **Cuotas según el monto**
  (`CUOTAS` en armar3d.js y oreja3d.js, a mano en oreja: repetir si se regenera): salen de `installments_data` de las tarjetas de la página y, de
  respaldo, de `data-cuotas="100000:6"` en armar.tpl / oreja.tpl (en el inicio todas las tarjetas valen menos de $100.000). Si la tienda cambia
  las cuotas, cambiar ese atributo. Hoy: 3 sin interés y 6 desde ~$100.000 (dato de Mercado Pago de cada producto).
- **Bloques de los listados:** el primer beneficio es la promo de la tienda (`PNT_PROMO.grande`, "3x2 · En todos los productos", ícono de regalo);
  con promo no va "Atención por WhatsApp" (siguen 4).
- Pruebas puestas al día (las bases que hay hoy en `comun.mjs`; `funciones.mjs` ya no espera Silver Flower; `stock.mjs` sabe de `NO_VAN` y usa
  Hojita en vez de Broche circular): funciones 23 ✔, stock ✔, oreja 8 ✔. `recorrido.mjs` revisa la ficha de Heart cristales (Silver Flower se agotó).
- Revisado en toda la tienda (compu y celular): cartel, franja, tarjetas (etiqueta "3x2", "$X lista", 20 %, 3/6 cuotas), "No los dejes escapar"
  (los 6 productos de la categoría Ofertas: ya ninguno tiene precio anterior), página Ofertas, ficha (envío gratis, "¡Llevá 3 y pagá 2!"),
  listados, carrito; sin errores de JavaScript. Respaldos: `respaldos/2026-12-03-*`.
- ⚠️ La subida por FTP con curl puede cortarse ("schannel: failed to receive handshake"): sube-arg.mjs se frena en el primer error; retomar
  desde ese archivo y verificar los ya subidos (copia que solo baja y compara: `verifica-arg.mjs` del scratchpad de esa charla).
- Cómo terminó: 104 archivos publicados (102 de los armadores + marca.js y layout.tpl, `panthera_v` '20261203b'). La verificación por FTP la
  cortó Claude Code por falta de memoria; se comprobó por la web: los 99 archivos estáticos publicados miden lo mismo que los locales y la
  página trae las 6 pulseras, los 29 charms, `data-cuotas` y el póster nuevo. La vista previa (localhost:5700) quedó APAGADA por falta de
  memoria: no prenderla sin que el usuario lo pida.
- **Segunda revisión (2026-12-03, "revisá todo de vuelta"), en la tienda real:** 100 links internos + los 5 productos de Mundo Disney abren
  páginas reales (ojo: Tiendanube contesta 200 a lo oculto/agotado; la marca es `<body class="… template-404">`); armador con las 6 pulseras
  nuevas y charms nuevos, ficha (Olaf: "6 cuotas sin interés de $17.100"), carrito con "3x2 en todos los productos: −$X" y sin errores de JS.
  **Arreglado (marca.js `barraEnvio`, local hasta que se suba):** la barra de envío gratis contaba el subtotal ANTES del 3x2 (`.js-cart-subtotal`)
  y con 3 productos de ~$56.000 decía "¡Ya tenés envío gratis!" con un total de $115.400. Ahora resta los descuentos de promociones del mismo
  carrito (`.js-total-promotions .cart-promotion-price`) y también vigila ese bloque. Probado con un carrito real (vaciado): "Te faltan $34.600".
  **Publicado** (`panthera_v` '20261203c'). "No los dejes escapar" queda como está (decisión del usuario: con los 6 productos de Ofertas aunque
  ninguno tenga precio anterior).
- **Carrito lateral con el 3x2 (2026-12-04, publicado, `panthera_v` '20261204a'):** la etiqueta "Llevá 3 y pagá 2" que Tiendanube pone en cada
  ítem pisaba el nombre. El carrito lateral es nuestro (`.pnt-cp`) y muestra `/comprar/?pnt-panel=1` en un **iframe** (`html.pnt-en-panel`);
  cada ítem es una grilla (marca.css sección 16) y la etiqueta y el nombre estaban los dos en `grid-row: 1`. Ahora la etiqueta tiene su fila
  (1), el nombre la 2 y cantidad/precio la 3 (foto `span 4`); píldora en el rosa intenso, como la "3x2" de las tarjetas. La página del carrito
  no tenía el problema. Chequeo con Playwright (`playwright-core` instalado en el scratchpad de esa charla, no en el proyecto): mide si la
  etiqueta pisa el nombre en el lateral (compu y celular) y en la página; antes 6 pisaban, ahora 0. Para revisar el lateral hay que entrar al
  iframe (`page.frames()` con `pnt-panel=1`).
## 🔄 Armadores al día otra vez (2026-12-07, pedido: "revisá si hay algún producto desfasado… que estén al día") — PUBLICADO
- **Stock** (`revisa_armadores.mjs --aplicar`, publicado primero con el OK doble): 6 pulseras, 7 charms, 10 aritos/pares; agotados/borrados:
  charms Dreams y Lilo y Stitch doble chapita, aritos Flor turquesa y Emoticon con estrellitas, par Argollitas infladas chicas. Precios: sin
  cambios. **Talles nuevos de una pulsera NO los suma el script**: Cierre de rosa 20 y 21 cm se agregaron a mano (variantes del data-variants).
- **21 charms nuevos** (23 en la tienda; "Bambi" = "Bambi y conejo" y los dos "Pasaporte" son el mismo producto repetido: quedó uno de cada uno).
  ⚠ `sincroniza_charms.mjs --nuevos` corre `recorte.py --ia` con TODAS las fotos chicas juntas: si Real-ESRGAN se corta (pasó en la 8.ª, por
  memoria de la placa) se pierden las siguientes y las ya hechas quedan **sin contorno y con `asp` 0,9**. Arreglo: escalar de a una
  (`realesrgan-ncnn-vulkan.exe -i esrgan/<k>-in.png -o esrgan/<k>-x4.png -n realesrgan-x4plus -s 4 -t 128`), rehacer el recorte de las
  incompletas (`PNT_SALIDA_ARMA=… python recorte.py k1,k2 --liviana --ia`) y volver a correr `--nuevos` para las que faltan.
  ⚠ **El script reescribe armar.tpl entero al terminar con lo que leyó al arrancar**: no editar armar.tpl mientras corre (se pierde).
  Datos corregidos a mano (como siempre): nombres sin el número, figuras con agujero en la cabeza = cuentas `c` (`ag` 0,35–0,42, `alto` 0,62:
  Mickey y Minnie navideños, Bob Esponja, Skater boy, Nena con trenzas), colgantes `d` (Sol, Olaf colgante, Wall-E, Bambi navideño,
  Ratatouille, Pasaporte), Cadena de seguridad cristales como la otra (`hueco: 'no'`). Nombres SIN comillas dobles (van en `data-n="…"`).
- **5 pulseras nuevas**: Cierre corazón con circonio (`corazonLiso`: corazón de plata abombado con piedras sueltas), Rígida cierre flor
  (`florBlanca` + `cadena: 'rigida'`), y tres **torzadas** (`cadena: 'torzada'`): Flex Crystal (`barril`), Heart cristales (`corazon`) y Cierre
  Minnie (`minnie`: cabeza y orejas de plata abombadas, cara de esmalte negro, moño con pavé). **La cadena torzada** es un modo del shader de la
  cadena (`uTorza`, FRAG_SNAKE en armar3d-escena.js): 3 hebras en espiral (paso 0,46) con surcos y una de cada dos más mate; sin topes con rosca.
  `cadena` va en la fila de la pulsera (armar.tpl → `data-cadena` → armar3d.js `leeDatos` → `ponBase`). Los cierres finos van adelantados
  (`florBlanca` 0,055 y `minnie` 0,05) para que la cadena pase por detrás y no por delante de la cara.
- Póster regenerado: la entrada ahora es Heart cristales **18 cm** (volvió a tener stock) + Painter, Mickey Shine, Stitch. La vista previa se
  prendió con permiso del usuario. Pruebas: funciones ✔, stock ✔, oreja 8 ✔, enhebrado de los 21 ✔. `comun.mjs` ya tiene las 16 pulseras.
- Publicado el 2026-12-07 (75 archivos, `panthera_v` '20261207a'; respaldo `respaldos/2026-12-07-publicado-antes-de-subir-2/`) y comprobado en
  la tienda real con Playwright (las pulseras nuevas se eligen con su talle, charms nuevos en la pulsera, 6 cuotas, sin errores de JS).
- `revisa_fotos_armadores.mjs` ese día: 185 de 200 con la foto de origen intacta. Huella crystal y Stars tenían mal anotado el origen en
  `herramientas/armador/fuentes.json` (decía la foto de Luciérnaga; los recortes SÍ eran los correctos): corregido. **Ear cuff Shine silver**
  tiene foto nueva en la tienda (puesto en la oreja, 30/11): es la misma pieza, el recorte del armador sigue valiendo (no hace falta rehacerlo).
- **Revisión completa siguiente (mismo día, "¿estamos 100% al día?"): TODO AL DÍA, nada para cambiar.** `revisa_armadores.mjs`: ningún precio ni
  stock distinto, ningún agotado nuevo, ningún producto nuevo (solo faltan los 2 repetidos que se dejaron afuera a propósito: el 2.º "Pasaporte"
  y "Bambi" 4184). Catálogo entero (259 productos visibles, recorriendo todas las páginas de /todos-los-productos/): sin precio anterior, 20 %
  por transferencia en todos, 6 cuotas sin interés en los de $100.000 o más (66) y 3 en el resto (193), ninguno sin stock a la vista; etiqueta
  "3x2" en las tarjetas y "¡Llevá 3 y pagá 2!" en la ficha (promo activa). Ofertas: sus 6 productos; los 5 links de Mundo Disney andan.
  Para contar etiquetas de promo en el HTML: `js-promotion-label` (el regex con `<span>` adentro no coincide).

- Finales de línea: `marca.js` y `oreja3d.js` quedaron en LF (los editó un script de Python que abría el archivo en modo texto). Funcionan igual
  y así están publicados. En los scripts que editan archivos, abrir con `newline=''` para no cambiar los finales de línea.
- **Más pedidos del 2026-12-02 (PUBLICADOS el 2026-12-02, con el OK doble del usuario: "subilo por ftp" → "¿Estás seguro?…" → "si"):**
  - **Celular con su propia foto:** "en mobile usá la foto anterior" → `hero/navidad-m.webp` ("Lujo sutil con Panthera Universe"); compu sigue con
    `hero/navidad.webp` ("Elegancia en rosa y dorado"). La elige el script temprano (`home-section-switch.tpl`, `m ? navidad-m : navidad`) y, en la
    vista previa o si la plantilla publicada es vieja, `HERO_FOTO_M` de marca.js (cambia la foto si no es la del celular).
  - **Cartel: otra entrada** ("no me gusta esa"): ya no "se pone de pie"; aparece como un regalo (`pnt-hon-entra`: sube apenas desde un 86 %,
    rebote suave…) y "no me gusta la animación, debe ser más clean" → **solo fundido + sube 14 px, sin rebote, sin desenfoque y SIN flotar después**. **En celular, apenas más chico** (`--e: 0.92`, desde arriba) y **apenas más abajo** (`--cartel-arriba` 128 → 140 px).
  - **Orden del inicio en celular = el de compu** ("se están viendo antes los más elegidos que las categorías, eso no está bien"): se sacó la
    regla de paginas.css (e) que adelantaba "Los más elegidos" en celular. Hero → categorías → Los más elegidos.
  - Subido el 2026-12-02 (solo estos 8, uno por uno con curl por FTP; respaldo de lo que había publicado en `respaldos/2026-12-02-publicado-antes-de-subir/`; comprobados bajándolos de nuevo): `layouts/layout.tpl` (panthera_v '20261202a'), `snipplets/home/home-section-switch.tpl`,
    `static/panthera/{navidad.css,navidad.js,marca.js,paginas.css}` y `static/panthera/hero/{navidad.webp,navidad-m.webp}`.
  - **Las figuras que aparecen cada tanto NUNCA salían solas** (error del código de Navidad del 1/12): `ocupado()` buscaba `.js-modal-open`, que
    es la clase de los BOTONES que abren ventanas (siempre están en la página). Ahora busca solo `.modal-show` (ventana abierta de verdad).
    Pedido: "que se vean por encima de todo en la pantalla, en los bordes" + "más pequeños y apenas más sutiles en movimiento y velocidad":
    solo la figura que se asoma por un borde (`SECUENCIA = ["asoma"]`; arbolito, gorro o bastón), la primera a los 4 s y después cada 25–40 s
    ("tienen que tardar más entre sí"),
    `z-index: 100000`, ~60 % del tamaño anterior (15 % / 21 % del alto, hasta 110 / 190 px), balanceo de ±9° (era ±26°) y **3,2 s en pantalla** ("deben estar menos tiempo, aparecer rápido e irse": entran en ~0,45 s y se van en ~0,5 s).
    Probar en la consola: `PNT_NAVIDAD.sorpresa("asoma")`.
  - **Foto de compu vieja en la tienda real después de subir (2026-12-02):** la CDN (CloudFront) guarda copias distintas según el pedido: a curl
    le daba la foto nueva y a Chrome la VIEJA (mismo nombre, sin versión en la dirección). Arreglo, subido con otro OK doble: la dirección de la
    foto lleva `?v=20261202b` (home-section-switch.tpl). **Si se cambia una foto (o cualquier archivo pedido sin `?v=`) conservando el nombre,
    subir ese número o usar un nombre nuevo.** Respaldo de la plantilla anterior: `respaldos/2026-12-02-publicado-antes-de-subir-2/`.
  - **Celular, después (2026-12-02):** el cartel lleva los mismos dibujos que en compu ("poné los mismos íconos y emojis que tiene desktop en los
    mismos lugares"): arbolito asomando a la izquierda abajo y bastón + gorro arriba a la derecha, más chicos; el cartel quedó al 90 % (`--e`)
    para que el arbolito entre. La foto del celular empieza más abajo (`top: calc(120px + 11svh)`: "que la mano y la bolsita se vean más abajo,
    que el café casi ni se vea"). `panthera_v` → '20261202b'.
  - **Hero de celular más corto (2026-12-02, "la foto del hero en mobile es demasiado alta… que apenas se vea hasta donde termina el plato del
    café"):** con la foto, el hero mide `calc(765px + 11svh)` (termina ~645 px debajo del comienzo de la foto; el plato termina a ~631); antes
    era la pantalla + 160 px (paginas.css 20, sigue para el video). Cartel a 150 px ("apenas más abajo"). `panthera_v` → '20261202c'. **Publicado el 2026-12-02** (navidad.css + layout.tpl, con el OK doble; respaldo en `respaldos/2026-12-02-publicado-antes-de-subir-4/`; comprobado en la tienda real: hero de 838 px en 390×664 y cartel a 150 px).
  - **Figuras que aparecen solas: SACADAS (2026-12-02, pedido: "esos emojis y esos iconos que te pedí que aparecieran en la pantalla de vez
    en cuando y se muevan: no me gusta, quitalos, tanto en desktop como en móvil").** `SALEN_SOLAS = false` en navidad.js: no sale ninguna
    sola, en ningún tamaño (todo lo de arriba sobre "Sorpresas" queda como registro). Siguen los dibujos quietos del cartel, de las categorías,
    de "Los más elegidos" y del título de Ofertas, y `?pntsorpresa=` para probar una a mano. No volver a prenderlas sin pedido.
  - **Cartel de celular a 160 px** (`--cartel-arriba`, "apenas más abajo el cartel en mobile"; era 150). `panthera_v` → '20261202d'. Estos dos
    cambios (navidad.js, navidad.css, layout.tpl) **publicados el 2026-12-02** con el OK doble (respaldo en `respaldos/2026-12-02-publicado-antes-de-subir-5/`; comprobado en la tienda real: 0 figuras en compu y celular, cartel a 160 px).
  - **Cartel de celular a 170 px** (`--cartel-arriba`, "volverlo al tamaño que tenía antes, pero bajar un poquito su posición"; era 160). Se
    probó achicarlo al 80 % y el usuario aclaró que quería "más abajo, apenas más abajo": el tamaño sigue en 90 % (`--e: 0.9`).
    `panthera_v` → '20261202e'. **Publicado el 2026-12-02** (respaldo `respaldos/2026-12-02-publicado-antes-de-subir-6/`; comprobado en la tienda real: cartel a 170 px).
  - **Hero de celular 20 px más corto** ("recortar apenas más su altura, quitar lugar desde abajo… 20 píxeles"): `calc(745px + 11svh)` (era
    765): 818 px en 390×664; termina justo en el borde de abajo del plato del café. `panthera_v` → '20261202f'. **Publicado el 2026-12-02** (respaldo `respaldos/2026-12-02-publicado-antes-de-subir-7/`; comprobado en la tienda real: 818 px).
  - **Otros 20 px menos** (2026-12-03, "al hero en mobile quitale 20px de altura, de abajo; recortá el café"): `calc(725px + 11svh)` → 798 px en
    390×664; el corte pasa por el plato del café. `panthera_v` → '20261203d'. **Publicado el 2026-12-03** con el OK doble (respaldo
    `respaldos/2026-12-03-publicado-antes-de-subir-5/`; comprobado en la tienda real: 798 px).
  - **SOLO NIEVE (2026-12-02, pedido: "quitá todos los dibujitos, iconos, emojis, todo lo que hicimos de Navidad. Simplemente dejá la nieve
    cayendo, lo único")** — no volver a poner ningún dibujo sin pedido. Sacados: arbolito y bastón + gorro detrás del cartel, moño del cartel,
    copos dorados a los lados de "NAVIDAD", destello dorado de la línea del cartel, destellos dorados del fondo rosa del hero (compu), bolas
    colgando (`BOLAS_COMPU = []` en navidad.js y `.pnt-bolas` escondido) y los dibujos de los títulos (arbolito de las categorías, gorro de
    "Los más elegidos", arbolito de "No los dejes escapar"). Las figuras sueltas ya estaban apagadas. **Queda:** la nieve del hero y la del
    pie, la foto del hero, el cartel con sus textos (incluida la palabra "Navidad") y los textos de la promo. Los `<span>` del arbolito, los
    dulces y el moño siguen en hero-oferta.tpl, escondidos por CSS (`display:none`). Respaldo: `respaldos/2026-12-02-antes-de-solo-nieve/`.
    `panthera_v` → '20261202g'. **Publicado el 2026-12-02** (respaldo de lo anterior: `respaldos/2026-12-02-publicado-antes-de-subir-8/`; comprobado en la tienda real: sin dibujos y con nieve en compu, celular y categorías).
  - **Cartel sin la palabra "Navidad"** (2026-12-02, pedido: "quitá el Navidad del cartel del hero tanto en desktop como en mobile"): `.pnt-hon-k`
    escondido en navidad.css (sigue en hero-oferta.tpl) y sin el margen que separaba el "3x2" de esa palabra. El cartel empieza con el "3x2".
    `panthera_v` → '20261202h'. **Publicado el 2026-12-02** sin la confirmación doble, porque el usuario la salteó de forma explícita
    ("cuando termines subilo directamente por ftp, no me pidas confirmación"; vale solo para esa subida). Respaldo de lo anterior:
    `respaldos/2026-12-02-publicado-antes-de-subir-9/`. Comprobado en la tienda real en compu y celular.

## 🔄 Armadores al día (2026-12-13, pedido: "se quedaron sin stock, cambiaron precios o subieron productos… actualizá") — PUBLICADO
- Stock/precios con `revisa_armadores.mjs --aplicar` (The Sun $95.000; agotados: Valija rosa, Bob Esponja, Ratatouille, Bambi navideño, Wall-E,
  Skater boy, Estrella con circonio, Gallo Moana, Argollitas corazón big, Ear cuff florcitas multicolor).
- **39 charms nuevos** (`sincroniza_charms.mjs --nuevos` + a mano) y **Dream catcher heart** (`drec`, foto solo en .jpg: el script ahora cae a .jpg
  solo). Afuera: "Corazón con árbol de corazones" y "Luna y estrellas doble chapita" (en la tienda NO tienen foto, sale el ícono de cámara).
  Arreglados a mano: Best friend cat (fondo negro) y Ruleta Mickey con rembg a fondo blanco; Muñeco de nieve (`mune`) sin la cadena de la foto
  (`im_hd`/`im_1024` con `-original`). ⚠ **Las claves de charms y pulseras comparten espacio**: el script dio `luna` (ya era una pulsera) y la
  pulsera nueva iba a ser `clov` (ya era un charm): revisar choques. ⚠ El script dejó una **coma doble** en armar.tpl → la sección no se arma
  (la vista previa avisa "no se pudo renderizar"; las pruebas igual pasan con la versión publicada: mirar SIEMPRE el aviso del preview).
- **4 pulseras nuevas** con cierres ya modelados: Cierre Minnie (`cmin`, minnie), Rígida corazones (`rcor`, corazonLiso rígida: el real tiene
  líneas grabadas), Rígida flor (`rfl2`, florBlanca rígida), Cierre love (`clv2`, corazon).
- **17 pares de aros nuevos** (todos pares, sin argolla 3D), con un script propio (NO `pares_tienda.py`: reescribiría el stock viejo de
  pares.json). Cajas en `pares-cajas.json`; 9 recortados de la foto de estudio (la puesta se llevaba piel). Argollitas cubic silver (`pcus`)
  con el hueco abierto a mano. Espiral silver se ve algo rosado (refleja la piel).
- Pruebas actualizadas (`comun.mjs` 20 pulseras; funciones usa Love holográfico en vez de Valija; pares-ui usa `pfvm`). Subida: 173 archivos
  por FTPS (curl `--ssl-reqd`; sin eso da 534), primero fotos y al final plantillas; respaldo en `respaldos/2026-12-13-publicado-antes-de-subir/`.
  Un archivo dio 426 siempre hasta que se volvió a guardar. Comparado después: 173 iguales; la tienda real muestra todo.
- **Revisión semanal automática** (2026-12-13, pedido del usuario): tarea de Windows "Panthera - revision de armadores", lunes 10:00 (si la compu
  estaba apagada, corre al prenderla). Corre `herramientas/revision/revision-semanal.ps1`: `revisa_armadores.mjs` (SOLO LEE), informe en
  `herramientas/revision/informes/AAAA-MM-DD.txt` y aviso de Windows ("armadores al día" / "N cambios para actualizar"). No cambia ni sube nada:
  si hay cambios, el usuario pide "actualizá" y la subida sigue con el OK doble. `$conocidos` en el .ps1 = charms sin foto en la tienda (no cuentan).
- Pedido del mismo día: **Rígida corazones** (último en la lista de pulseras) y **Espiral silver** (último arito) van AL FINAL de sus listas
  (se ven peor que el resto: corazón liso en 3D / plata rosada). Local hasta que se suba.
