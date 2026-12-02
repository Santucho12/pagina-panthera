// Revisa los datos escritos a mano de los dos armadores contra la tienda real (2026-11-26, pedido del usuario: "revisá si está todo
// actualizado o hay que corregir precios, quitar o agregar productos").
//   node herramientas/revision/revisa_armadores.mjs            → INFORME (solo lectura)
//   node herramientas/revision/revisa_armadores.mjs --aplicar  → además corrige en armar.tpl / oreja.tpl precio (p), precio anterior (a),
//                                                               stock (st, y el de cada talle de las pulseras) y pone st: 0 a lo que ya no existe
// Lee páginas públicas de la tienda (GET, como un cliente): no escribe nada en Tiendanube. Los productos NUEVOS no se suman solos:
// charms → herramientas/armador/sincroniza_charms.mjs --nuevos; aritos → recorte con herramientas/oreja (pares_recorta.py, etc.).
import fs from 'node:fs';
import path from 'node:path';

const RAIZ = path.resolve(import.meta.dirname, '..', '..');
const ARMAR = path.join(RAIZ, 'tienda', 'snipplets', 'panthera', 'armar.tpl');
const OREJA = path.join(RAIZ, 'tienda', 'snipplets', 'panthera', 'oreja.tpl');
const BASE = 'https://pantherajoyeria.com.ar';
const APLICAR = process.argv.includes('--aplicar');
const CATEGORIAS = { charms: '/todos-los-productos/charms-panthera/', aros: '/todos-los-productos/aros/', pulseras: '/todos-los-productos/pulseras/para-charms/' };
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
const rutaDe = (u) => (u.endsWith('/') ? u : u + '/');

async function pagina(ruta, intentos = 3) {
  for (let i = 0; i < intentos; i++) {
    try {
      const r = await fetch(BASE + ruta, { headers: { 'User-Agent': 'Mozilla/5.0' }, signal: AbortSignal.timeout(45000) });
      if (r.ok) return await r.text();
      if (r.status === 404) return null;
    } catch { /* se reintenta */ }
    await espera(900 * (i + 1));
  }
  return undefined;      // no se pudo leer (distinto de "no existe")
}
const decodifica = (s) => s.replace(/&quot;/g, '"').replace(/&amp;/g, '&').replace(/&#39;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>');
async function producto(ruta) {
  const html = await pagina(ruta);
  if (html === undefined) return { error: true };
  if (html === null || !/<body[^>]*template-product/.test(html)) return { noExiste: true };   // borrado u oculto: "no encontrado" con código 200
  const id = +((/name="add_to_cart" value="(\d+)"/.exec(html) || [])[1] || 0);
  const mv = /data-variants="([^"]*)"/.exec(html); if (!id || !mv) return { error: true };
  let vs; try { vs = JSON.parse(decodifica(mv[1])); } catch { return { error: true }; }
  const nombre = decodifica(((/<h1[^>]*>([\s\S]*?)<\/h1>/.exec(html) || [])[1] || '').replace(/<[^>]*>/g, '')).replace(/\s+/g, ' ').trim();
  return { id, nombre, variantes: vs.map((v) => ({ v: v.id, p: v.price_number, a: v.compare_at_price_number || v.price_number,
    st: v.available === false ? 0 : (v.stock == null ? 99 : v.stock), op: [v.option0, v.option1].filter(Boolean).join(' / ') })) };
}
async function conCupo(lista, n, f) {
  const out = new Array(lista.length); let i = 0;
  await Promise.all(Array.from({ length: n }, async () => { while (i < lista.length) { const k = i++; out[k] = await f(lista[k], k); } }));
  return out;
}

// ── lo que tienen los armadores ──
const num = (l, n) => { const x = new RegExp('\\b' + n + ': (\\d+)\\b').exec(l); return x ? +x[1] : null; };
const txt = (l, n) => (new RegExp('\\b' + n + ": '([^']*)'").exec(l) || [])[1] || '';
function filasDe(archivo, lista) {
  const t = fs.readFileSync(archivo, 'utf8'), lineas = t.split('\n');
  const ini = lineas.findIndex((l) => l.includes('{% set ' + lista + ' = [')); let fin = ini + 1;
  while (fin < lineas.length && !/^\s*\]\s*%\}/.test(lineas[fin])) fin++;
  const out = [];
  for (let i = ini + 1; i < fin; i++) {
    const l = lineas[i]; if (!/^\s*\{ k: '/.test(l)) continue;
    out.push({ archivo, i, k: txt(l, 'k'), n: txt(l, 'n'), cat: txt(l, 'cat'), id: num(l, 'id'), v: num(l, 'v'), p: num(l, 'p'), a: num(l, 'a'), st: num(l, 'st'), url: txt(l, 'url'), tipo: txt(l, 'tipo') });
  }
  return out;
}
function basesDe() {
  const t = fs.readFileSync(ARMAR, 'utf8'), lineas = t.split('\n');
  const ini = lineas.findIndex((l) => l.includes('{% set pnt_a3_bases = [')); const out = [];
  for (let i = ini + 1; i < lineas.length && !/^\s*\]\s*%\}/.test(lineas[i]); i++) {
    const l = lineas[i]; if (!/^\s*\{ k: '/.test(l)) continue;
    let j = i; while (!/talles: \[/.test(lineas[j])) j++;
    const talles = [...lineas[j].matchAll(/\{ t: '([^']+)', v: (\d+), st: (\d+) \}/g)].map((m) => ({ t: m[1], v: +m[2], st: +m[3] }));
    out.push({ archivo: ARMAR, i, iT: j, k: txt(l, 'k'), n: txt(l, 'n'), id: num(l, 'id'), p: num(l, 'p'), a: num(l, 'a'), url: txt(l, 'url'), talles });
  }
  return out;
}
const bases = basesDe(), charms = filasDe(ARMAR, 'pnt_a3_charms'), aros = filasDe(OREJA, 'pnt_or_aros');
console.log(`Armadores: ${bases.length} pulseras, ${charms.length} charms, ${aros.length} aritos (con pares y ear cuffs)`);

// ── la tienda ──
const todas = [...bases, ...charms, ...aros];
const leidos = await conCupo(todas, 4, (f) => producto(rutaDe(f.url)));
const malLeidos = todas.filter((f, i) => leidos[i].error);
for (const f of malLeidos) { await espera(1500); leidos[todas.indexOf(f)] = await producto(rutaDe(f.url)); }

const cambios = [], fuera = [], errores = [];
todas.forEach((f, i) => {
  const d = leidos[i];
  if (d.error) { errores.push(f); return; }
  if (d.noExiste) { fuera.push({ f, motivo: 'la página ya NO EXISTE (borrado u oculto)' }); return; }
  if (d.id !== f.id) { fuera.push({ f, motivo: `el link ahora es de OTRO producto (id ${d.id})` }); return; }
  const dif = [];
  if (f.talles) {      // pulsera: precio de la primera variante y stock de cada talle
    const v0 = d.variantes[0];
    if (v0 && f.p !== v0.p) dif.push(`precio ${f.p} → ${v0.p}`);
    if (v0 && f.a !== v0.a) dif.push(`anterior ${f.a} → ${v0.a}`);
    for (const t of f.talles) {
      const v = d.variantes.find((x) => x.v === t.v);
      if (!v) dif.push(`talle ${t.t}: su variante ya no existe`);
      else if (v.st !== t.st) dif.push(`talle ${t.t}: stock ${t.st} → ${v.st}`);
    }
    const nuevas = d.variantes.filter((v) => !f.talles.some((t) => t.v === v.v));
    if (nuevas.length) dif.push('talles NUEVOS en la tienda: ' + nuevas.map((v) => `${v.op} (stock ${v.st})`).join(', '));
  } else {
    const v = d.variantes.find((x) => x.v === f.v);
    if (!v) { fuera.push({ f, motivo: `su variante cambió (${f.v} → ${d.variantes.map((x) => x.v).join(', ')}): el carrito fallaría` }); return; }
    if (f.p !== v.p) dif.push(`precio ${f.p} → ${v.p}`);
    if (f.a !== v.a) dif.push(`anterior ${f.a} → ${v.a}`);
    if (f.st !== v.st) dif.push(`stock ${f.st} → ${v.st}`);
  }
  if (dif.length) cambios.push({ f, d, dif });
});

const titulo = (f) => (f.talles ? 'pulsera' : f.archivo === ARMAR ? 'charm' : f.cat === 'Pares' ? 'par' : f.tipo === 'cuff' ? 'ear cuff' : 'arito');
console.log('\n── PRECIOS Y STOCK QUE CAMBIARON ──');
if (!cambios.length) console.log('Ninguno.');
for (const c of cambios) console.log(`  [${titulo(c.f)}] ${c.f.k.padEnd(5)} ${c.f.n.padEnd(32)} ${c.dif.join(' · ')}`);
console.log('\n── YA NO SE PUEDEN VENDER COMO ESTÁN ──');
if (!fuera.length) console.log('Ninguno.');
// (2026-12-01) una pulsera está sin stock en el armador cuando TODOS sus talles tienen st: 0 (su fila no tiene st propio)
const yaSinStock = (f) => (f.talles ? f.talles.every((t) => t.st === 0) : (f.st ?? 1) === 0);
for (const x of fuera) console.log(`  [${titulo(x.f)}] ${x.f.k.padEnd(5)} ${x.f.n.padEnd(32)} ${x.motivo}` + (yaSinStock(x.f) ? ' (ya está sin stock en el armador)' : ''));
if (errores.length) console.log('\nNO SE PUDIERON LEER: ' + errores.map((f) => f.k).join(', '));

// ── productos de la tienda que no están en los armadores ──
console.log('\n── EN LA TIENDA PERO NO EN LOS ARMADORES (con stock) ──');
const urls = new Set(todas.map((f) => rutaDe(f.url))), ids = new Set(todas.map((f) => f.id));
for (const [nombre, cat] of Object.entries(CATEGORIAS)) {
  const lista = [];
  for (let n = 1; n <= 15; n++) {
    const html = await pagina(cat + '?page=' + n); if (!html) break;
    const antes = lista.length;
    for (const bloque of html.split('js-item-product').slice(1)) {
      const m = /href="(?:https?:\/\/[^"\/]+)?(\/productos\/[^"?#]+\/?)/.exec(bloque);
      if (m) { const u = rutaDe(m[1]); if (!lista.includes(u)) lista.push(u); }
    }
    if (lista.length === antes) break;
  }
  const sinEstar = lista.filter((u) => !urls.has(u));
  const datos = await conCupo(sinEstar, 4, producto);
  const faltan = [];
  sinEstar.forEach((u, i) => {
    const d = datos[i]; if (!d || d.error || d.noExiste || ids.has(d.id)) return;
    const conStock = d.variantes.filter((v) => v.st > 0);
    if (conStock.length) faltan.push(`${d.nombre} · $${conStock[0].p} · stock ${conStock.map((v) => (v.op ? v.op + ': ' : '') + v.st).join(', ')} · ${u}`);
  });
  console.log(`  ${nombre} (${lista.length} en la categoría): ` + (faltan.length ? '\n    ' + faltan.join('\n    ') : 'ninguno'));
}

// ── aplicar ──
if (APLICAR && (cambios.length || fuera.length)) {
  const textos = { [ARMAR]: fs.readFileSync(ARMAR, 'utf8').split('\n'), [OREJA]: fs.readFileSync(OREJA, 'utf8').split('\n') };
  for (const c of cambios) {
    const L = textos[c.f.archivo];
    if (c.f.talles) {
      const v0 = c.d.variantes[0];
      L[c.f.i] = L[c.f.i].replace(/\bp: \d+/, 'p: ' + v0.p).replace(/\ba: \d+/, 'a: ' + v0.a);
      L[c.f.iT] = L[c.f.iT].replace(/\{ t: '([^']+)', v: (\d+), st: (\d+) \}/g, (m0, t, v, st) => {
        const x = c.d.variantes.find((y) => y.v === +v); return `{ t: '${t}', v: ${v}, st: ${x ? x.st : 0} }`;
      });
    } else {
      const v = c.d.variantes.find((x) => x.v === c.f.v);
      L[c.f.i] = L[c.f.i].replace(/\bp: \d+/, 'p: ' + v.p).replace(/\ba: \d+/, 'a: ' + v.a).replace(/\bst: \d+/, 'st: ' + v.st);
    }
  }
  for (const x of fuera) {
    const L = textos[x.f.archivo];
    if (x.f.talles) L[x.f.iT] = L[x.f.iT].replace(/st: \d+/g, 'st: 0'); else L[x.f.i] = L[x.f.i].replace(/\bst: \d+/, 'st: 0');
  }
  for (const [a, L] of Object.entries(textos)) fs.writeFileSync(a, L.join('\n'));
  console.log('\n✔ Aplicado en armar.tpl y oreja.tpl (precios, stock y sin stock a lo que ya no se vende).');
}
