// (2026-11-26) Elige aritos TOCANDO sus tarjetas en "Armá tu oreja" (preview) y toca "Agregar al carrito" con los pedidos atajados:
// dice qué variantes se mandarían al carrito, el contador de piezas y el total. No toca el carrito real.
// Uso: node herramientas/oreja/pruebas/elegir.mjs k1,k2,...   (en Git Bash no hace falta MSYS_NO_PATHCONV)
import { createRequire } from 'module';
const require = createRequire(import.meta.url);
const puppeteer = require('../../../node_modules/puppeteer-core');
const KS = (process.argv[2] || 'a110,cver').split(',');
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
const b = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: 'new',
  args: ['--no-sandbox', '--enable-gpu', '--ignore-gpu-blocklist', '--use-angle=d3d11'] });
const avisos = [], pedidos = [];
try {
  const p = await b.newPage();
  p.on('pageerror', (e) => avisos.push('pageerror: ' + String(e).slice(0, 300)));
  await p.setRequestInterception(true);
  p.on('request', (r) => {
    if (/\/__(recarga|version)/.test(r.url())) return r.abort();
    if (r.url().includes('/comprar') && r.method() === 'POST') { pedidos.push(r.postData() || ''); return r.respond({ status: 200, contentType: 'application/json', body: '{"success":true}' }); }
    if (r.url().includes('/comprar')) return r.respond({ status: 200, contentType: 'text/html', body: '<html><body>carrito</body></html>' });
    r.continue();
  });
  await p.setViewport({ width: 1440, height: 900 });
  await p.emulateMediaFeatures([{ name: 'prefers-reduced-motion', value: 'no-preference' }]);
  await p.goto('http://localhost:5700/?ordebug', { waitUntil: 'domcontentloaded', timeout: 90000 });
  const ir = () => p.evaluate(() => {
    const h = document.querySelector('[data-pnt-or]'); if (!h || !h.shadowRoot) return false;
    const y = h.getBoundingClientRect().top + scrollY - 10;
    if (window.lenis) { window.lenis.stop(); window.lenis.scrollTo(y, { immediate: true, force: true }); } scrollTo(0, y);
    const c = h.shadowRoot.getElementById('cargando'); return !!(window.__or && c && c.classList.contains('listo'));
  });
  let ok = false; for (let i = 0; i < 120 && !ok; i++) { ok = await ir(); if (!ok) await espera(500); }
  if (!ok) throw new Error('el 3D no cargó');
  await espera(2500);
  for (const k of KS) {
    const r = await p.evaluate((k) => {
      const raiz = document.querySelector('[data-pnt-or]').shadowRoot;
      const todos = [...raiz.querySelectorAll('.chip')].find((c) => c.dataset.c === 'Todos'); if (todos) todos.click();
      const card = raiz.querySelector('.card[data-k="' + k + '"]'); if (!card) return 'NO HAY TARJETA';
      card.scrollIntoView({ block: 'center' }); card.click(); return card.getAttribute('aria-pressed');
    }, k);
    console.log('toco', k, '→ aria-pressed', r);
    await espera(1800);
  }
  const estado = await p.evaluate(() => {
    const raiz = document.querySelector('[data-pnt-or]').shadowRoot;
    const txt = (s) => ((raiz.querySelector(s) || {}).textContent || '').replace(/\s+/g, ' ').trim();
    return { contador: txt('#cuenta') || txt('.cuenta') || txt('[id*=cuenta]'), total: txt('#total') || txt('.total') };
  });
  await espera(5000); await p.evaluate(()=>{const h=document.querySelector("[data-pnt-or]");scrollTo(0,h.getBoundingClientRect().top+scrollY-10)}); await espera(1500); await p.screenshot({path: process.env.FOTO});
  console.log('estado:', JSON.stringify(estado).slice(0, 400));
  await p.evaluate(() => { const raiz = document.querySelector('[data-pnt-or]').shadowRoot;
    const bt = [...raiz.querySelectorAll('button')].find((x) => /agregar/i.test(x.textContent) && x.offsetParent !== null); if (bt) bt.click(); });
  await espera(4000);
  console.log('al carrito:', pedidos.map((d) => (/variant_id=(\d+)/.exec(d) || /add_to_cart=(\d+)/.exec(d) || [, d.slice(0, 80)])[1]).join(', ') || 'nada');
} finally { await b.close(); }
console.log(avisos.length ? 'AVISOS:\n  ' + avisos.join('\n  ') : 'sin errores');
