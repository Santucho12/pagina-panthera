// (2026-11-16) Después de subir el tema por FTP: revisa la TIENDA REAL (pantherajoyeria.com.ar, sin la vista previa). Solo mira, no compra nada.
//   node herramientas/revision/_verifica-publicado.mjs
// Cada página: que cargue con su plantilla, sin errores de plantilla, con la estética nueva (marca.css / marca.js) y lo propio de cada una.
// Los archivos de static/panthera: que la CDN de Tiendanube los sirva (los CSS/JS principales, three.js, un video, el póster).
const TIENDA = 'https://pantherajoyeria.com.ar';
const UA = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';
const res = [];
const ok = (n, c, x) => res.push((c ? '✔ ' : '✘ ') + n + (x !== undefined && x !== '' ? ' — ' + x : ''));
const pedir = async (u) => { const r = await fetch(u.startsWith('http') ? u : TIENDA + u, { headers: { 'User-Agent': UA, Cookie: 'home_no_cache=1', accept: 'text/html' }, redirect: 'follow' }); return { status: r.status, html: await r.text(), url: r.url }; };
const plantilla = (h) => (h.match(/<body[^>]*class="[^"]*?(template-[a-z0-9-]+)/) || [])[1] || '?';
const errorTwig = (h) => /Twig_Error|Twig\\Error|Unknown "[^"]+" (tag|filter|function)|Unexpected token|An exception has been thrown|Error de plantilla|template error/i.test(h);
const PAGINAS = [
  ['inicio', '/', 'template-home', ['data-pnt-a3', 'data-pnt-or', 'pnt-di', 'pnt-cu', 'pnt-rh', 'home-products-featured', 'home-products-sale']],
  ['listado', '/todos-los-productos/?sort_by=created-descending', 'template-category', ['js-product-table']],
  ['ficha', '/productos/pulsera-silver-flower-454/', 'template-product', ['data-store="product-detail"', 'snipplets/panthera/cuidar', 'pnt-cu']],
  ['ofertas', '/ofertas/?sort_by=created-descending', 'template-category', ['js-product-table', '253322375']],
  ['carrito', '/comprar/', 'template-cart', ['shoppingCartPage']]
];
let inicio = '';
for (const [nombre, ruta, tpl, marcas] of PAGINAS) {
  let r;
  try { r = await pedir(ruta); } catch (e) { ok(`${nombre}: carga`, false, e.message); continue; }
  if (nombre === 'inicio') inicio = r.html;
  const faltan = marcas.filter((m) => !r.html.includes(m) && !(m === 'snipplets/panthera/cuidar'));
  ok(`${nombre}: carga (${r.status}) con su plantilla`, r.status === 200 && plantilla(r.html) === tpl, `${plantilla(r.html)} · ${Math.round(r.html.length / 1024)} KB`);
  ok(`${nombre}: sin errores de plantilla`, !errorTwig(r.html));
  ok(`${nombre}: con la estética nueva (marca.css y marca.js)`, /panthera\/marca\.css/.test(r.html) && /panthera\/marca\.js/.test(r.html));
  if (faltan.length) ok(`${nombre}: tiene lo suyo`, false, 'faltan: ' + faltan.join(', '));
  else ok(`${nombre}: tiene lo suyo`, true, marcas.join(', '));
}
// los archivos de static/panthera desde la CDN de Tiendanube (las direcciones salen del inicio publicado)
const urls = [...new Set([...inicio.matchAll(/(?:https?:)?\/\/[^"'\s)]+\/panthera\/[^"'\s)?]+/g)].map((m) => (m[0].startsWith('//') ? 'https:' + m[0] : m[0])))];
const buscar = (re) => urls.find((u) => re.test(u));
for (const [nombre, re] of [['marca.css', /\/marca\.css$/], ['marca.js', /\/marca\.js$/], ['paginas.css', /\/paginas\.css$/], ['armar3d.js', /\/armar3d\.js$/], ['three.js propio (736 KB)', /three-0\.187\.0\.module\.js$/], ['póster de la pulsera', /arma\/poster\.webp$/], ['video del cartel', /hero\/video-hero\.mp4$/]]) {
  const u = buscar(re);
  if (!u) { ok(`archivo ${nombre}: está referenciado en el inicio`, false); continue; }
  try { const r = await fetch(u, { method: 'GET', headers: { 'User-Agent': UA, Referer: TIENDA + '/' } }); const b = await r.arrayBuffer(); ok(`archivo ${nombre}: la CDN lo sirve`, r.status === 200 && b.byteLength > 100, `${r.status} · ${Math.round(b.byteLength / 1024)} KB`); }
  catch (e) { ok(`archivo ${nombre}: la CDN lo sirve`, false, e.message); }
}
console.log(res.join('\n'));
console.log(res.some((x) => x.startsWith('✘')) ? '\nHay cosas para revisar' : '\nTodo bien');
