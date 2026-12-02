// Reseñas de muestra (2026-11-30): arma, con el MISMO código de marca.js (window.PNT_RES), las reseñas de cada producto visible de la tienda
// y revisa que tengan sentido para lo que es cada uno. Solo LEE la tienda pública: no toca nada.
//
//   node herramientas/revision/resenas-muestra.mjs                       baja los productos de la tienda (2-3 min) y revisa
//   node herramientas/revision/resenas-muestra.mjs --guardar prods.json  ídem y guarda lo bajado
//   node herramientas/revision/resenas-muestra.mjs --datos prods.json    usa lo guardado (no baja nada)
//   ... --todo                                                           además lista TODAS las reseñas, producto por producto
//   ... --dias 30                                                        como se verían dentro de 30 días
//
// Revisa: cantidad y promedio iguales a los de la tarjeta, promedio entre 4,2 y 5, ninguna reseña de antes del alta del producto (+7 días),
// textos sin {o}/{lo} sin reemplazar, sin repetir texto ni nombre en un producto, sin "agujero", "detalle", "notita" ni "a Bahía", talle solo
// con talles, nada de pulseras/aritos que no corresponda, y la concordancia (linda/lindo/lindos) con el tipo de producto.
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import { fileURLToPath } from 'node:url';

const RAIZ = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const arg = (n) => { const i = process.argv.indexOf(n); return i > 0 ? process.argv[i + 1] : null; };
const TODO = process.argv.includes('--todo');
const DIAS = +(arg('--dias') || 0);

// ── el código de marca.js ──
const marca = fs.readFileSync(path.join(RAIZ, 'tienda/static/panthera/marca.js'), 'utf8');
const ini = marca.indexOf('window.PNT_RES = (function () {'), fin = marca.indexOf('})();   // ══ fin PNT_RES');
if (ini < 0 || fin < 0) { console.error('No encontré el bloque window.PNT_RES en marca.js'); process.exit(1); }
const ctx = { window: {} };
const ahora = Date.now() + DIAS * 864e5;
vm.runInNewContext(`Date.now = function () { return ${ahora}; };\n` + marca.slice(ini, fin + 5), ctx);
const R = ctx.window.PNT_RES;

// ── los productos de la tienda ──
const BASE = 'https://pantherajoyeria.com.ar';
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
async function pagina(ruta, intentos = 4) {
  for (let i = 0; i < intentos; i++) {
    try {
      const r = await fetch(BASE + ruta, { headers: { 'User-Agent': 'Mozilla/5.0' }, signal: AbortSignal.timeout(45000) });
      if (r.ok) return await r.text();
      if (r.status === 404) return null;
    } catch { /* se reintenta */ }
    await espera(1200 * (i + 1));
  }
  return undefined;
}
const decodifica = (s) => s.replace(/&quot;/g, '"').replace(/&amp;/g, '&').replace(/&#39;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&nbsp;/g, ' ')
  .replace(/&([a-z])(acute|tilde);/gi, (m, l, t) => ({ acute: { a: 'á', e: 'é', i: 'í', o: 'ó', u: 'ú', A: 'Á', E: 'É', I: 'Í', O: 'Ó', U: 'Ú' }, tilde: { n: 'ñ', N: 'Ñ' } }[t.toLowerCase()][l] || m))
  .replace(/&#(\d+);/g, (_, n) => String.fromCharCode(+n));
async function producto(ruta) {
  const html = await pagina(ruta);
  if (!html || !/<body[^>]*template-product/.test(html)) return null;
  const id = +((/data-store="product-info-(\d+)"/.exec(html) || [])[1] || 0);
  const nombre = decodifica(((/<h1[^>]*js-product-name[^>]*>([\s\S]*?)<\/h1>/.exec(html) || [])[1] || '').replace(/<[^>]*>/g, '')).replace(/\s+/g, ' ').trim();
  let cats = [];
  const mc = /"categories":\s*(\[[^\]]*\])/.exec(html);
  if (mc) { try { cats = JSON.parse(mc[1]).map((c) => c.id); } catch { /* nada */ } }
  let opciones = [];
  const mv = /data-variants="([^"]*)"/.exec(html);
  if (mv) { try { opciones = JSON.parse(decodifica(mv[1])).map((v) => [v.option0, v.option1, v.option2].join(' ')); } catch { /* nada */ } }
  const md = /id="product-description"[\s\S]*?<div class="user-content[^"]*"[^>]*>([\s\S]*?)<\/section>/.exec(html) || /data-store="product-description-\d+"[^>]*>([\s\S]*?)<\/div>\s*<\/div>/.exec(html);
  const desc = md ? decodifica(md[1].replace(/<[^>]*>/g, ' ')).replace(/\s+/g, ' ') : '';
  return { ruta, id, nombre, cats, opciones, desc };
}
async function bajar() {
  const rutas = [];
  for (const base of ['/todos-los-productos/', '/dijes-gold-para-cadenas/', '/ofertas/']) {
    for (let n = 1; n <= 30; n++) {
      const html = await pagina(base + '?page=' + n); if (!html) break;
      const antes = rutas.length;
      for (const bloque of html.split('js-item-product').slice(1)) {
        const m = /href="(?:https?:\/\/[^"\/]+)?(\/productos\/[^"?#]+\/?)/.exec(bloque);
        if (m) { const u = m[1].endsWith('/') ? m[1] : m[1] + '/'; if (!rutas.includes(u)) rutas.push(u); }
      }
      if (rutas.length === antes) break;
    }
  }
  const out = new Array(rutas.length); let i = 0;
  await Promise.all([0, 1].map(async () => { while (i < rutas.length) { const k = i++; out[k] = await producto(rutas[k]); await espera(350); if (k % 25 === 0) process.stderr.write(`ficha ${k + 1}/${rutas.length}\n`); } }));
  return out.filter((p) => p && p.id);
}
let prods;
if (arg('--datos')) prods = JSON.parse(fs.readFileSync(arg('--datos'), 'utf8'));
else { prods = await bajar(); if (arg('--guardar')) fs.writeFileSync(arg('--guardar'), JSON.stringify(prods)); }

// ── revisión ──
const FEM = /\b(linda|lindas|divina|divinas|hermosa|hermosas|chiquita|chiquitas|delicada|delicadas|perfecta|perfectas|puesta|puestas|buenísima|justa|bonita|liviana|livianas|cómodas|terminada|terminadas)\b/i;
const MASC = /\b(lindo|lindos|divino|divinos|hermoso|hermosos|chiquito|chiquitos|delicado|delicados|perfecto|perfectos|puesto|puestos|buenísimo|liviano|livianos|cómodos|terminado|terminados)\b/i;
const errores = [], porTipo = {}, dist = {}, usos = {};
let conRes = 0, total = 0;
// tema de cada texto (ya con el género puesto), para ver que no se junten dos del mismo tema en un producto
const genero = (t, fem) => t.replace(/\{(o|lo|Lo)\}/g, (m, k) => k === 'o' ? (fem ? 'a' : 'o') : k === 'lo' ? (fem ? 'la' : 'lo') : (fem ? 'La' : 'Lo'));
const temaDe = {};
[R.COMUN, ...Object.values(R.TIPOS)].forEach((pool) => pool.forEach((c) => { if (c[2] && c[2].tema) { temaDe[genero(c[1], false)] = c[2].tema; temaDe[genero(c[1], true)] = c[2].tema; } }));
for (const p of prods) {
  const perfil = R.perfil({ nombre: p.nombre, cats: p.cats, desc: p.desc, opciones: p.opciones });
  porTipo[perfil.tipo] = (porTipo[perfil.tipo] || 0) + 1;
  const res = R.resenas(p.id, perfil), sum = R.resumen(p.id);
  const mal = (m) => errores.push(`${p.nombre} (${perfil.tipo}${perfil.fem ? ', fem.' : ''}): ${m}`);
  dist[res.length] = (dist[res.length] || 0) + 1;
  if (!res.length) { if (sum) mal('la tarjeta dice ' + sum.total + ' reseñas y la ficha no muestra ninguna'); continue; }
  conRes++; total += res.length;
  const prom = res.reduce((a, r) => a + r.estrellas, 0) / res.length;
  if (!sum || sum.total !== res.length || Math.abs(sum.prom - prom) > 1e-9) mal('la tarjeta y la ficha no coinciden');
  if (prom < 4.2 - 1e-9) mal('promedio ' + prom.toFixed(2));
  const edad = (ahora - R.alta(p.id)) / 864e5;
  R.lista(p.id, ahora).forEach((r) => { if (r.dias > edad - 7) mal(`reseña de hace ${r.dias} días y el producto tiene ${Math.round(edad)}`); });
  // con 1 o 2 reseñas, la primera habla del producto (si se sabe qué es)
  const delTipo0 = (R.TIPOS[perfil.tipo] || []).some((c) => res[0].texto === genero(c[1], perfil.fem));
  if (res.length <= 2 && R.TIPOS[perfil.tipo] && !delTipo0) mal('tiene pocas reseñas y la primera no habla del producto: ' + res[0].texto);
  if (perfil.tiene.disney && res.some((r) => /casamiento|ir a trabajar/i.test(r.texto))) mal('pieza Disney "para un casamiento / ir a trabajar"');
  const textos = new Set(), nombres = new Set(), temas = new Set();
  for (const r of res) {
    const t = r.texto;
    usos[t] = (usos[t] || 0) + 1;
    if (textos.has(t)) mal('texto repetido: ' + t); textos.add(t);
    for (const x of (temaDe[t] || '').split(' ').filter(Boolean)) { if (temas.has(x)) mal(`dos del tema "${x}": ` + t); temas.add(x); }
    if (nombres.has(r.nombre)) mal('nombre repetido: ' + r.nombre); nombres.add(r.nombre);
    if (/[{}]/.test(t)) mal('quedó una marca sin reemplazar: ' + t);
    if (/agujer|detalle|notita|a Bah[ií]a/i.test(t)) mal('palabra prohibida: ' + t);
    if (/talle/i.test(t) && !perfil.tiene.talle) mal('habla del talle sin talles: ' + t);
    if (['solitario', 'par', 'earcuff'].includes(perfil.tipo) && /aritos que hacen juego|pulsera/i.test(t)) mal('no va en un arito: ' + t);
    if (['solitario', 'par', 'earcuff', 'anillo', 'colgante', 'dije', 'comun'].includes(perfil.tipo) && /charms/i.test(t) && perfil.tipo !== 'portacharm') mal('habla de charms: ' + t);
    // concordancia: solo en los textos del tipo (los comunes no nombran al producto)
    const delTipo = (R.TIPOS[perfil.tipo] || []).some((c) => t === c[1].replace(/\{(o|lo|Lo)\}/g, (m, k) => k === 'o' ? (perfil.fem ? 'a' : 'o') : k === 'lo' ? (perfil.fem ? 'la' : 'lo') : (perfil.fem ? 'La' : 'Lo')));
    if (delTipo && perfil.fem && MASC.test(t.replace(/el cierre es re lindo|un regalo hermoso/gi, ''))) mal('dice en masculino algo femenino: ' + t);
    if (delTipo && !perfil.fem && FEM.test(t.replace(/la pulsera|mi pulsera/gi, ''))) mal('dice en femenino algo masculino: ' + t);
  }
  if (TODO) {
    console.log(`\n■ ${p.nombre}  [${perfil.tipo}${perfil.fem ? ' fem.' : ''}${Object.entries(perfil.tiene).filter(([, v]) => v).map(([k]) => ' ' + k).join('')}]  ${prom.toFixed(1).replace('.', ',')} · ${res.length}`);
    res.forEach((r) => console.log(`   ${'★'.repeat(r.estrellas)}${'☆'.repeat(5 - r.estrellas)} ${r.texto}  — ${r.nombre} · ${r.cuando}`));
  }
}
console.log(`\nProductos: ${prods.length} · con reseñas: ${conRes} · reseñas: ${total} (promedio ${(total / Math.max(1, conRes)).toFixed(1)} por producto)`);
console.log('Tipos:', JSON.stringify(porTipo));
console.log('Cuántas por producto:', JSON.stringify(dist));
const masUsados = Object.entries(usos).sort((a, b) => b[1] - a[1]);
console.log('Textos más usados (en cuántos productos):');
masUsados.slice(0, 8).forEach(([t, n]) => console.log(`  ${n} × ${t}`));
if (errores.length) { console.log(`\n✘ ${errores.length} problemas:`); errores.forEach((e) => console.log('  ' + e)); process.exitCode = 1; }
else console.log('\n✔ Todas las reseñas tienen sentido para su producto.');
