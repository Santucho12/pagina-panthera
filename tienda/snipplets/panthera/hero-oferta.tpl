{# ⚠️ (2026-12-01) Hoy el cartel es el de NAVIDAD (3x2 · 20 % OFF en efectivo o transferencia · 3 y 6 cuotas sin interés): ver más abajo.
   Lo que sigue es la historia de la campaña anterior.
   Panthera — cartel del hero: campaña "50 % OFF" (2026-11-26). Pedido del usuario: "el público que ingresa a la web lo hace porque hay un
   50 % off… vamos a traer gente de una publicidad de un video que dice que tenemos 50 % de descuento: necesitamos enfatizar en eso".
   El cartel habla del 50 % DIRECTO, sin aclaraciones (decisión del usuario, 2026-11-26: "con el 10 % de transf es como el 50… supongamos
   que el descuento es del 50" y, cuando se le agregó "con transferencia" y "40 % + 10 % extra": "te pedí que directamente hablaras del 50 %").
   No volver a sumarle condiciones ni el desglose.
   Va ESCRITO en la página (antes lo armaba marca.js al terminar de cargar: en un celular de gama media aparecía a los ~8 s y el aviso de
   cookies lo tapaba entero). El script temprano del hero (snipplets/home/home-section-switch.tpl) lo mete en la caja del video; en la
   vista previa lo hace marca.js (heroVideo). Diseño: paginas.css, sección 24. El id lo usa la vista previa (tienda-local.mjs) para
   reemplazar el cartel publicado por este.
   El botón lleva a "Todos los productos" por "Más vendidos" (para quien llega de la publicidad, lo más vendido primero).
   Si cambia el descuento de la tienda, cambiar los números de acá (y CAMPANA_FRANJA, al principio de franja() en marca.js).

   Para volver al cartel del 5.º aniversario (el de antes de la campaña), reemplazar el <div> de abajo por este:
   <div class="pnt-hero-cartel" id="pnt-hero-oferta">
       <span class="pnt-hero-cartel-cinta" aria-hidden="true">Hasta <b>50%</b> off</span>
       <span class="pnt-hero-cartel-n" aria-hidden="true">5<em>años</em></span>
       <span class="pnt-hero-cartel-t"><small>Panthera</small><b>Aniversario</b><i>Gracias por estos cinco años</i>
       <span class="pnt-hero-cartel-of"><span class="pnt-hero-cartel-btncaja"><a class="pnt-hero-cartel-btn" href="/todos-los-productos/?sort_by=created-descending">Ver ofertas</a></span></span></span>
   </div>
   y en paginas.css sacar la sección 24 (o dejarla: solo actúa sobre .pnt-hero-oferta). #}
{# (2026-11-26) Diseño 12 del artefacto "Cartel del hero · 20 rediseños", elegido por el usuario: columna centrada, 40 % grande,
   línea rosa, +10 % extra con transferencia y "Comprar ahora". Sin "50% OFF". Para volver a él, reemplazar el <div> de abajo por este
   (su diseño sigue en paginas.css, sección 24):
   <div class="pnt-hero-cartel pnt-hero-oferta pnt-ho12" id="pnt-hero-oferta">
       <span class="pnt-ho-k">Aniversario · 5 años</span>
       <span class="pnt-ho-n">40%</span>
       <span class="pnt-ho12-t">OFF en toda la tienda</span>
       <span class="pnt-ho12-linea" aria-hidden="true"></span>
       <span class="pnt-ho12-n">+10%</span>
       <span class="pnt-ho12-t2">Extra con transferencia</span>
       <span class="pnt-hero-cartel-btncaja"><a class="pnt-hero-cartel-btn" href="/todos-los-productos/?sort_by=best-selling">Comprar ahora</a></span>
   </div> #}
{# (2026-12-01) NAVIDAD. Pedido: "reemplazar el cartel con 40% de transferencia + 10% off, etcétera, y todo lo que hable de 50% de descuento
   por esto: 3x2 en todos los productos, combinás como quieras · 20% off efectivo o transferencia · 3 y 6 cuotas sin interés".
   Los textos van tal cual (sin condiciones ni aclaraciones agregadas). Es un regalo: moño rosa arriba. Diseño: navidad.css. #}
<div class="pnt-hero-cartel pnt-hero-oferta pnt-hon" id="pnt-hero-oferta">
    {# el arbolito y los dulces que asoman detrás del cartel (en compu; dibujos en navidad.css) #}
    <span class="pnt-hon-asoma pnt-hon-arbol" aria-hidden="true"></span>
    <span class="pnt-hon-asoma pnt-hon-dulces" aria-hidden="true"></span>
    <span class="pnt-hon-mono" aria-hidden="true"></span>
    <span class="pnt-hon-k">Navidad</span>
    <span class="pnt-hon-g">
        <span class="pnt-hon-n">3<span>x</span>2</span>
        <span class="pnt-hon-tx"><span class="pnt-hon-t">en todos los productos</span><span class="pnt-hon-s">Combinás como quieras</span></span>
    </span>
    <span class="pnt-hon-linea" aria-hidden="true"></span>
    <span class="pnt-hon-dos">
        <span class="pnt-hon-b"><b>20% OFF</b><small>en efectivo o transferencia</small></span>
        <span class="pnt-hon-b"><b>3 y 6 cuotas</b><small>sin interés</small></span>
    </span>
    <span class="pnt-hero-cartel-btncaja"><a class="pnt-hero-cartel-btn" href="/todos-los-productos/?sort_by=best-selling">Comprar ahora</a></span>
</div>
