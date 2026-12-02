// (2026-11-26) ¿Las fotos de los armadores siguen siendo las de la tienda? Para cada charm / arito con stock compara la foto de la tienda
// que se usó para recortarlo (herramientas/armador/fuentes.json; herramientas/oreja/aros.json, pares.json, cuffs.json) con las fotos que
// tiene HOY su página (la galería de la ficha). Si la foto de origen ya no está, la tienda cambió las fotos: revisar el recorte.
// Solo lee. Uso: node herramientas/revision/revisa_fotos_armadores.mjs
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
const RAIZ = path.join(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const BASE = 'https://www.pantherajoyeria.com.ar';
const lee = (r) => fs.readFileSync(path.join(RAIZ, r), 'utf8');
const json = (r) => JSON.parse(lee(r));
const nombre = (u) => (/products\/(.+?-[0-9a-f]{32})(?:-\d+-(?:\d+|0))?(?:\.(?:webp|jpe?g|png))?$/i.exec(String(u).split('?')[0]) || [])[1] || null;
// filas de los .tpl: k, n, id, url, st (pulseras: talles con stock)
function filas(archivo) {
  return lee(archivo).split('\n').filter((l) => /\bk: '[^']+'/.test(l) && /\burl: '/.test(l)).map((l) => ({
    k: /\bk: '([^']+)'/.exec(l)[1], n: (/\bn: '([^']*)'/.exec(l) || [])[1] || '', id: +((/\bid: (\d+)/.exec(l) || [])[1] || 0),
    url: /\burl: '([^']+)'/.exec(l)[1], st: /\bst: (\d+)/.test(l) ? +/\bst: (\d+)/.exec(l)[1] : null, sa: /\bsa: 1\b/.test(l) }));
}
const charms = filas('tienda/snipplets/panthera/armar.tpl').filter((f) => f.st !== null);
const aritos = filas('tienda/snipplets/panthera/oreja.tpl');
const FUENTE = {};
for (const [k, u] of Object.entries(json('herramientas/armador/fuentes.json'))) FUENTE['c:' + k] = [nombre(u)];
for (const a of json('herramientas/oreja/aros.json')) if (a.pid) FUENTE['a:' + a.pid] = [nombre(a.img)];
for (const a of json('herramientas/oreja/cuffs.json')) if (a.pid) FUENTE['a:' + a.pid] = [nombre(a.img)];
for (const a of json('herramientas/oreja/pares.json')) FUENTE['k:' + a.k] = (a.fotos || []).map((f) => nombre('products/' + f) || f);
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
async function fotosDe(url) {
  // la tienda corta los pedidos seguidos (responde sin la ficha): se reintenta con pausa; 404 = la página no existe (agotado / oculto)
  let h = '', st = 0;
  for (let intento = 0; intento < 5; intento++) {
    const r = await fetch(BASE + url + '?x=' + Date.now(), { headers: { 'user-agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131 Safari/537.36' } });
    st = r.status; h = await r.text();
    if (/template-product/.test(h) || st === 404) break;
    await espera(3000 * (intento + 1));
  }
  if (!/template-product/.test(h)) return st === 404 ? null : undefined;
  const set = new Set();
  for (const m of h.matchAll(/<a\b[^>]*(?:js-product-slide-link|data-fancybox="product-gallery")[^>]*>/g)) { const u = (/href="([^"]+)"/.exec(m[0]) || [])[1]; const n = u && nombre(u); if (n) set.add(n); }
  const og = (/<meta property="og:image" content="([^"]+)"/.exec(h) || [])[1]; if (og && nombre(og)) set.add(nombre(og));
  return set;
}
const lista = [...charms.map((f) => ({ ...f, tipo: 'charm', fuente: FUENTE['c:' + f.k] })),
  ...aritos.filter((f) => f.st !== 0).map((f) => ({ ...f, tipo: 'arito', fuente: FUENTE['k:' + f.k] || FUENTE['a:' + f.id] }))].filter((f) => f.st !== 0);
const res = { ok: [], cambio: [], sinRegistro: [], sinPagina: [] };
let i = 0;
async function trabajador() {
  while (i < lista.length) {
    const f = lista[i++];
    try {
      const fotos = await fotosDe(f.url);
      if (fotos === undefined) { res.sinPagina.push({ ...f, error: 'la tienda no respondió la ficha' }); continue; }
      if (!fotos) { res.sinPagina.push(f); continue; }
      await espera(400);
      if (!f.fuente || !f.fuente.length || !f.fuente[0]) { res.sinRegistro.push({ ...f, hoy: fotos.size }); continue; }
      const esta = f.fuente.some((n) => fotos.has(n));
      (esta ? res.ok : res.cambio).push({ ...f, hoy: [...fotos].slice(0, 3) });
    } catch (e) { res.sinPagina.push({ ...f, error: String(e).slice(0, 60) }); }
  }
}
await Promise.all([1, 2].map(trabajador));
console.log(`Revisados: ${lista.length} (charms ${lista.filter((f) => f.tipo === 'charm').length}, aritos ${lista.filter((f) => f.tipo === 'arito').length})`);
console.log(`✔ la foto de origen sigue en la tienda: ${res.ok.length}`);
console.log(`✘ la tienda ya NO tiene la foto de origen (revisar el recorte): ${res.cambio.length}`);
for (const f of res.cambio) console.log(`   [${f.tipo}] ${f.k.padEnd(5)} ${f.n.padEnd(34)} origen: ${f.fuente[0]}  ·  hoy: ${f.hoy.join(' , ')}`);
console.log(`· sin registro de la foto de origen: ${res.sinRegistro.length}` + (res.sinRegistro.length ? ' → ' + res.sinRegistro.map((f) => f.k).join(', ') : ''));
console.log(`· sin página (agotado / oculto): ${res.sinPagina.length}` + (res.sinPagina.length ? ' → ' + res.sinPagina.map((f) => f.k + (f.error ? '(' + f.error + ')' : '')).join(', ') : ''));
