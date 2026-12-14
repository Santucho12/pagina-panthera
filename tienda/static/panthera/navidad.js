/* Panthera — NAVIDAD (2026-12-01). Lo que se mueve del aspecto navideño (los estilos están en navidad.css):
   · nieve y bolas colgando en el hero (la foto de Navidad), nieve en el pie;
   · sorpresas que aparecen cada tanto (pedido del usuario: "que cada determinado tiempo aparezcan unos efectos navideños en la web, como un
     gorrito de Navidad. Puede ser un dulce, etc."): un dibujo GRANDE que se asoma por un costado, se mueve y se va ("de vez en cuando…
     apareciera uno de estos en un costado de la pantalla grande, moviéndose, y se fuera"), gorrito de Papá Noel sobre el logo, dibujos que
     suben flotando (arbolito, gorro, bastón y caramelo: "utilizá estos… tipo flotando por la web"), bastón de caramelo, regalo que se
     abre, caramelo que pasa rodando, estrella fugaz y una nevada corta. La primera a los ~6 s y después cada 15 a 22 s (orden en SECUENCIA).
     Nunca con una ventana, el menú o el buscador abiertos, ni mientras se escribe en un campo; no tapan clics.
     Desde el 2026-12-02 salen solas SOLO las figuras de FIGURAS (arbolito, gorro de Papá Noel y bastón: "que aparecieran de vez en cuando
     en la pantalla unos segundos y se fueran"), en el inicio y en las categorías; no en la ficha, el carrito, la cuenta ni la búsqueda
     ("los iconos/emojis solo en el hero y en las categorías de los productos, no en detalles"). Nunca chupetines.
   Para probar una: ?pntsorpresa=gorro (baston, regalo, caramelo, estrella, copos) o window.PNT_NAVIDAD.sorpresa('gorro').
   Para sacar todo: quitar navidad.css y navidad.js de layout.tpl y de agregarMarca() en tienda-local.mjs. */
(function () {
    'use strict';
    if (window.PNT_NAVIDAD) { return; }
    var doc = document, raiz = doc.documentElement;
    var EN = window.PNT_NAVIDAD = { sorpresa: function () { return false; } };
    var FIGURAS = ['arbol', 'gorro', 'baston'];      // las que aparecen cada tanto (dibujos --pnt-ic-* de navidad.css)
    if (window.self !== window.top && /[?&]pnt-panel=1/.test(location.search)) { return; }   // el carrito lateral (va en un marco): sin adornos
    raiz.classList.add('pnt-navidad');

    var esMovil = function () { return !!(window.matchMedia && window.matchMedia('(max-width: 767px)').matches); };
    var azar = function (a, b) { return a + Math.random() * (b - a); };
    var fijo = function (n, d) { return n.toFixed(d === undefined ? 1 : d); };
    function cuandoHaya(sel, fn, tope) {
        var t0 = Date.now();
        (function mira() {
            var el = doc.querySelector(sel);
            if (el) { fn(el); return; }
            if (Date.now() - t0 < (tope || 15000)) { setTimeout(mira, 250); }
        })();
    }

    /* ── Dibujos (un solo <svg> con símbolos; los usan las sorpresas con <use>) ── */
    var SPRITE = '<svg xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false"><defs>' +
        '<linearGradient id="pnt-g-caja" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#F4ACC4"/><stop offset="1" stop-color="#F29AB7"/></linearGradient>' +
        '</defs>' +
        // (el gorrito, el bastón, el caramelo, el arbolito y los dulces son dibujos de navidad.css: --pnt-ic-*)
        // caja del regalo y su tapa con moño dorado
        '<symbol id="pnt-s-caja" viewBox="0 0 64 52">' +
            '<rect x="4" y="4" width="56" height="46" rx="5" fill="url(#pnt-g-caja)"/>' +
            '<rect x="4" y="4" width="56" height="7" fill="#EE779F" opacity=".25"/>' +
            '<rect x="28" y="4" width="8" height="46" fill="#EEC049"/>' +
            '<rect x="29.5" y="4" width="2" height="46" fill="#fff" opacity=".45"/>' +
        '</symbol>' +
        '<symbol id="pnt-s-tapa" viewBox="0 0 72 40">' +
            '<path d="M36 22c-6-12-20-17-23-9-2 6 9 10 23 9z" fill="#EEC049"/>' +
            '<path d="M36 22c6-12 20-17 23-9 2 6-9 10-23 9z" fill="#EDC45F"/>' +
            '<circle cx="36" cy="21" r="3.8" fill="#EAB838"/>' +
            '<rect x="2" y="22" width="68" height="14" rx="4" fill="#F29AB7"/>' +
            '<rect x="32" y="22" width="8" height="14" fill="#EAB838"/>' +
        '</symbol>' +
        // destello de cuatro puntas
        '<symbol id="pnt-s-estrella" viewBox="0 0 24 24"><path fill="currentColor" d="M12 1.5c.9 6.4 4.1 9.6 10.5 10.5-6.4.9-9.6 4.1-10.5 10.5-.9-6.4-4.1-9.6-10.5-10.5C7.9 11.1 11.1 7.9 12 1.5z"/></symbol>' +
        '</svg>';
    function sprite() {
        if (doc.getElementById('pnt-navidad-sprite') || !doc.body) { return; }
        var d = doc.createElement('div');
        d.id = 'pnt-navidad-sprite';
        d.setAttribute('aria-hidden', 'true');
        d.style.cssText = 'position:absolute;width:0;height:0;overflow:hidden;';
        d.innerHTML = SPRITE;
        doc.body.appendChild(d);
    }
    var usa = function (id, cls) {
        return '<svg' + (cls ? ' class="' + cls + '"' : '') + ' aria-hidden="true" focusable="false"><use href="#pnt-s-' + id + '" xlink:href="#pnt-s-' + id + '"></use></svg>';
    };

    /* ── Nieve. copos(): copos sueltos para la nevada corta de las sorpresas; nieve(): las capas del hero y del pie (se frenan si no se ven) ── */
    function copos(n, unaVez) {
        var h = '';
        for (var i = 0; i < n; i++) {
            var forma = Math.random() < 0.3, d = azar(7, 16), s = forma ? azar(10, 17) : azar(3, 9);
            h += '<i' + (forma ? ' class="f"' : '') + ' style="--x:' + fijo(azar(0, 100)) + '%;--s:' + fijo(s) + 'px;--d:' + fijo(unaVez ? azar(3.5, 6) : d) + 's;' +
                '--r:' + (unaVez ? fijo(azar(0, 2.6)) : '-' + fijo(azar(0, d))) + 's;--o:' + fijo(azar(0.5, 0.95), 2) + ';--dx:' + Math.round(azar(-40, 40)) + 'px;' +
                '--v:' + fijo(azar(2.5, 5)) + 's' + (forma && Math.random() < 0.35 ? ';--c:#EEC049' : '') + '"></i>';
        }
        return h;
    }
    // (la nieve del hero y del pie son dos capas con un dibujo de copos que se repite: las mueve navidad.css; acá solo se pone la capa)
    function nieve(caja, tipo) {
        if (!caja || caja.querySelector(':scope > .pnt-nieve')) { return null; }
        var capa = doc.createElement('div');
        capa.className = 'pnt-nieve' + (tipo ? ' pnt-nieve-' + tipo : '');
        capa.setAttribute('aria-hidden', 'true');
        caja.appendChild(capa);
        // quieta si no se ve (o si el hero quedó tapado por la página: es sticky y para el observador siempre "se ve")
        var visible = true;
        var aplica = function () { capa.classList.toggle('pnt-nieve-pausa', !visible || doc.hidden || caja.classList.contains('pnt-hero-tapado')); };
        if ('IntersectionObserver' in window) { new IntersectionObserver(function (e) { visible = e[0].isIntersecting; aplica(); }, { rootMargin: '60px' }).observe(caja); }
        if ('MutationObserver' in window) { new MutationObserver(aplica).observe(caja, { attributes: true, attributeFilter: ['class'] }); }
        doc.addEventListener('visibilitychange', aplica);
        return capa;
    }

    /* ── Hero: nieve y bolas colgando (arriba a la derecha, en los huecos de la barra de navegación) ── */
    // [lugar en % del ancho, largo del hilo en px, tamaño en px, tipo: r rosa, d dorada, b blanca, e estrella]
    // (en compu, a la derecha de los anillos de la foto y más abajo que las luces de la barra)
    // (2026-12-02, pedido: "quitá todos los dibujitos… dejá solo la nieve cayendo") sin bolas; antes:
    // [[74, 170, 30, 'r'], [79.5, 226, 40, 'd'], [85, 180, 26, 'b'], [90, 240, 30, 'e']]
    var BOLAS_COMPU = [];
    // (en celular no van: el cartel está arriba, justo debajo de la barra, y quedarían detrás de él)
    var BOLAS_CELU = [];
    function bolas(caja) {
        var vieja = caja.querySelector('.pnt-bolas');
        if (vieja) { vieja.parentNode.removeChild(vieja); }
        var lista = esMovil() ? BOLAS_CELU : BOLAS_COMPU, h = '';
        if (!lista.length) { return; }
        lista.forEach(function (b) {
            h += '<span class="pnt-bola pnt-bola-' + b[3] + '" style="--x:' + b[0] + '%;--l:' + b[1] + 'px;--t:' + (b[2] || 28) + 'px;--dl:-' + fijo(azar(0, 4)) + 's;--h:' + fijo(azar(3.8, 5.4)) + 's"></span>';
        });
        var capa = doc.createElement('div');
        capa.className = 'pnt-bolas';
        capa.setAttribute('aria-hidden', 'true');
        capa.innerHTML = h;
        caja.appendChild(capa);
    }
    function hero() {
        if (!doc.body.classList.contains('template-home')) { return; }
        cuandoHaya('.section-slider-home .pnt-hero-v', function (caja) {
            if (caja.__pntNavidad) { return; }
            caja.__pntNavidad = true;
            nieve(caja, '');
            bolas(caja);
            // si la ventana pasa de compu a celular (o al revés), las bolas se rearman con las de ese tamaño
            if (window.matchMedia) {
                var mq = window.matchMedia('(max-width: 767px)');
                var cambia = function () { bolas(caja); };
                if (mq.addEventListener) { mq.addEventListener('change', cambia); } else if (mq.addListener) { mq.addListener(cambia); }
            }
        }, 20000);
    }

    /* ── Pie: nieve rosa y dorada ── */
    function pie() {
        cuandoHaya('footer.js-footer', function (f) {
            if (getComputedStyle(f).position === 'static') { f.style.position = 'relative'; }
            nieve(f, 'pie');
        }, 20000);
    }

    /* ── Sorpresas ── */
    function capa(cls, html, dura) {
        var el = doc.createElement('div');
        el.className = 'pnt-sorpresa ' + cls;
        el.setAttribute('aria-hidden', 'true');
        el.innerHTML = html;
        doc.body.appendChild(el);
        setTimeout(function () { if (el.parentNode) { el.parentNode.removeChild(el); } }, dura);
        return el;
    }
    function seVe(el) {
        var r = el.getBoundingClientRect();
        return r.width > 10 && r.height > 10 && r.bottom > 0 && r.top < window.innerHeight && getComputedStyle(el).visibility !== 'hidden';
    }
    function avisoCookies() {
        var c = doc.querySelector('.js-notification-cookie-banner');
        return !!(c && seVe(c));
    }
    var SORPRESAS = {
        gorro: function () {      // gorrito de Papá Noel sobre la P del logo
            var a = doc.querySelector('.js-head-main .logo-img-container a');
            if (!a || a.querySelector('.pnt-sor-gorro') || !seVe(a)) { return false; }
            var g = doc.createElement('span');
            g.className = 'pnt-sor-gorro';      // el dibujo lo pone navidad.css (--pnt-ic-gorro)
            g.setAttribute('aria-hidden', 'true');
            a.appendChild(g);
            setTimeout(function () { g.classList.add('pnt-se-va'); }, 7200);
            setTimeout(function () { if (g.parentNode) { g.parentNode.removeChild(g); } }, 8000);
            return true;
        },
        asoma: function () {      // un dibujo GRANDE se asoma por un costado, se mueve y se va (pedido 2026-12-01)
            var dibujos = FIGURAS.filter(function (d) { return d !== EN.ultimoDibujo; });
            var k = dibujos[Math.floor(Math.random() * dibujos.length)];
            EN.ultimoDibujo = k;
            EN.ladoIzq = !EN.ladoIzq;
            var alto = window.innerHeight, movil = esMovil();
            // (2026-12-02, "más pequeños deben ser"): ~60 % del tamaño de antes (era 25 % / 36 % del alto, hasta 190 / 320 px)
            var w = Math.round(movil ? Math.min(alto * 0.15, 110) : Math.min(alto * 0.21, 190));
            if (k === 'dulces' || k === 'caramelo') { w = Math.round(w * 1.2); }      // son anchos y bajos
            var yMin = alto * (movil ? 0.3 : 0.22);
            // que no tape el cartel de la promo: en compu entra por el lado de la foto; en celular, por debajo del cartel
            var cartel = doc.querySelector('.pnt-hero-v .pnt-hero-cartel'), rc = cartel && cartel.getBoundingClientRect();
            if (rc && rc.bottom > 0 && rc.top < alto) {
                if (movil) { yMin = Math.max(yMin, rc.bottom + 12); } else { EN.ladoIzq = rc.left + rc.width / 2 > window.innerWidth / 2; }
            }
            var y = Math.round(azar(yMin, Math.max(yMin + 1, alto * 0.66 - w * 0.7)));
            capa('pnt-sor-asoma ' + (EN.ladoIzq ? 'izq' : 'der') + ' a-' + k, '', 3500).style.cssText = '--w:' + w + 'px;--y:' + Math.max(112, y) + 'px';
            return true;
        },
        baston: function () { capa('pnt-sor-baston', '', 4800); return true; },
        flotan: function () {      // arbolitos, gorros y un bastón suben flotando (pedido: "tipo flotando por la web")
            var tipos = FIGURAS.concat(['arbol', 'gorro']), h = '', movil = esMovil();
            tipos.sort(function () { return Math.random() - 0.5; });
            tipos.forEach(function (k, i) {
                var franja = 100 / tipos.length, x = franja * i + azar(2, franja - 14);
                h += '<i class="f-' + k + '" style="--x:' + fijo(x) + '%;--t:' + Math.round(movil ? azar(44, 60) : azar(58, 84)) + 'px;' +
                    '--d:' + fijo(azar(8, 10.5)) + 's;--r:' + fijo(azar(0, 2.4)) + 's;--v:' + fijo(azar(2.2, 3.4)) + 's"></i>';
            });
            capa('pnt-sor-flotan', h, 13500);
            return true;
        },
        regalo: function () {
            if (esMovil() && avisoCookies()) { return false; }      // en celular el aviso de cookies ocupa el borde de abajo
            var ch = '';
            for (var i = 0; i < 9; i++) {
                var ang = -Math.PI / 2 + (i - 4) * 0.36 + azar(-0.12, 0.12), d = azar(52, 96);
                ch += '<i style="--tx:' + Math.round(Math.cos(ang) * d) + 'px;--ty:' + Math.round(Math.sin(ang) * d) + 'px;--c:' + (i % 2 ? '#EEC049' : '#F4ACC4') + '"></i>';
            }
            capa('pnt-sor-regalo', '<span class="pnt-sor-regalo-chispas">' + ch + '</span>' + usa('caja', 'pnt-sor-regalo-caja') + usa('tapa', 'pnt-sor-regalo-tapa'), 4600);
            return true;
        },
        caramelo: function () { capa('pnt-sor-caramelo', '', 4400); return true; },
        estrella: function () { capa('pnt-sor-estrella', usa('estrella', 'pnt-sor-estrella-punta'), 2300); return true; },
        copos: function () { capa('pnt-sor-copos pnt-nieve', copos(esMovil() ? 18 : 32, true), 9500).style.setProperty('--caida', (window.innerHeight + 40) + 'px'); return true; }
    };
    // Orden (2026-12-02, pedido: "estas figuras, como el árbol de Navidad, el gorro de Papá Noel y el dulce alargado, que aparecieran de vez
    // en cuando en la pantalla unos segundos y se fueran" y "que se vean por encima de todo en la pantalla, en los bordes"): solo esas figuras
    // (FIGURAS, arriba), cada vez una GRANDE que se asoma por un borde (izquierdo o derecho, alternando), se mueve y se va (~6 s). Las otras
    // sorpresas (las que suben flotando por el medio, gorrito sobre el logo, regalo, caramelo, estrella, nevada) siguen en SORPRESAS para
    // probarlas con ?pntsorpresa=, pero ya no salen solas.
    var SECUENCIA = ['asoma'];
    var SALEN_SOLAS = false;      // 2026-12-02: el usuario las pidió sacar (ver arranca(), abajo)
    var turno = 0, ultima = '';
    function proxima() {
        var k = SECUENCIA[turno % SECUENCIA.length];
        turno++;
        if (k !== 'otra') { return k; }
        var otras = ['baston', 'regalo', 'caramelo', 'estrella', 'copos'].filter(function (x) { return x !== ultima; });
        return otras[Math.floor(Math.random() * otras.length)];
    }
    function ocupado() {
        var b = doc.body;
        if (!b || doc.hidden) { return true; }
        if (b.classList.contains('overflow-none') || raiz.classList.contains('overflow-none') || raiz.classList.contains('pnt-orden-abierto')) { return true; }
        // una ventana de Lima ABIERTA lleva .modal-show. (Hasta el 2026-12-02 también se buscaba .js-modal-open, pero esa clase la tienen
        // los BOTONES que abren ventanas, que están siempre en la página: las sorpresas nunca salían solas.)
        if (doc.querySelector('.modal-show')) { return true; }
        var a = doc.activeElement;
        return !!(a && /^(INPUT|TEXTAREA|SELECT)$/.test(a.tagName));
    }
    function programa(ms) { clearTimeout(EN.reloj); EN.reloj = setTimeout(intenta, ms); }
    function intenta() {
        if (ocupado()) { programa(6000); return; }
        for (var i = 0; i < 4; i++) {
            var k = proxima();
            if (SORPRESAS[k]()) { ultima = k; break; }
        }
        programa(azar(25000, 40000));      // "de vez en cuando… tienen que tardar más entre sí" (pedidos del usuario): una cada 25–40 s
    }
    EN.sorpresa = function (k) { sprite(); return !!(SORPRESAS[k] && SORPRESAS[k]()); };

    function arranca() {
        sprite();
        hero();
        pie();
        // (2026-12-02: "solo en el hero y en las categorías de los productos, no en detalles") en el inicio y en las categorías;
        // no en la ficha de un producto, el carrito, la cuenta ni la búsqueda
        var cl = doc.body.classList;
        if (!cl.contains('template-home') && !cl.contains('template-category')) { return; }
        var pedida = /[?&]pntsorpresa=([a-z]+)/.exec(location.search);
        if (pedida && SORPRESAS[pedida[1]]) {
            setTimeout(function () { SORPRESAS[pedida[1]](); }, 1500);
        }
        // APAGADO el 2026-12-02 (pedido del usuario: "esos emojis y esos iconos que te pedí que aparecieran en la pantalla de vez en cuando
        // y se muevan: no me gusta, quitalos, tanto en desktop como en móvil"). Ya no sale ninguna sola; para volver: SALEN_SOLAS = true.
        if (SALEN_SOLAS) { programa(4000); }      // la primera, a los 4 s
    }
    if (doc.readyState === 'loading') { doc.addEventListener('DOMContentLoaded', arranca); } else { arranca(); }
})();
