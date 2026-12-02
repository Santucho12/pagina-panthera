// Captura de "Armá tu oreja" con un ear cuff puesto (y la lupa sobre él), en compu y celular, sobre el preview (localhost:5700).
// Uso: node herramientas/oreja/pruebas/cuff.mjs [cuff=crec] [aritos=estr,chag] [etiqueta=cuff]
// → herramientas/oreja/pruebas/capturas/<etiqueta>/{compu,compu-lupa,celu}.png. El carrito no se toca (no se agrega nada).
import { createRequire } from 'module';
import fs from 'fs'; import path from 'path'; import { fileURLToPath } from 'url';
const require = createRequire(import.meta.url);
const puppeteer = require('../../../node_modules/puppeteer-core');
const AQUI = path.dirname(fileURLToPath(import.meta.url));
const [CUFF = 'crec', ARITOS = 'estr,chag', ETQ = 'cuff'] = process.argv.slice(2);
const DIR = path.join(AQUI, 'capturas', ETQ); fs.mkdirSync(DIR, { recursive: true });
const espera = (ms) => new Promise((r) => setTimeout(r, ms));

async function una(ancho, alto, celular, nombre) {
  const b = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: 'new',
    args: ['--no-sandbox', '--enable-gpu', '--ignore-gpu-blocklist', '--use-angle=d3d11'] });
  const avisos = [];
  try {
    const p = await b.newPage();
    p.on('pageerror', (e) => avisos.push('pageerror: ' + String(e).slice(0, 300)));
    p.on('console', (m) => { if (m.type() === 'error' && !m.text().startsWith('Failed to load resource')) avisos.push(m.text().slice(0, 200)); });
    await p.setRequestInterception(true);
    p.on('request', (r) => (/\/__(recarga|version)/.test(r.url()) || r.url().includes('/comprar') ? r.abort() : r.continue()));
    await p.setViewport({ width: ancho, height: alto, deviceScaleFactor: celular ? 2 : 1, isMobile: celular, hasTouch: celular });
    await p.emulateMediaFeatures([{ name: 'prefers-reduced-motion', value: 'no-preference' }]);
    await p.goto('http://localhost:5700/?ordebug', { waitUntil: 'domcontentloaded', timeout: 90000 });
    const ir = () => p.evaluate(() => {
      const h = document.querySelector('[data-pnt-or]'); if (!h || !h.shadowRoot) return false;
      const st = h.shadowRoot.getElementById('stage'), y = st.getBoundingClientRect().top + scrollY - 140;
      if (window.lenis) { window.lenis.stop(); window.lenis.scrollTo(y, { immediate: true, force: true }); } scrollTo(0, y);
      const c = h.shadowRoot.getElementById('cargando'); return !!(window.__or && c && c.classList.contains('listo'));
    });
    let ok = false; for (let i = 0; i < 120 && !ok; i++) { ok = await ir(); if (!ok) await espera(500); }
    if (!ok) throw new Error('el 3D no cargó');
    await espera(2500);
    await p.evaluate((cuff, ar) => { const o = window.__or; o.vivos.slice().forEach((a) => { if (!a.sale) o.api.quitar(a.k); });
      setTimeout(() => { ar.split(',').forEach((k, j) => o.api.agregar(k, null, 'l' + (j + 1), true)); o.api.agregar(cuff, null, 'cuff', true); }, 900); }, CUFF, ARITOS);
    await espera(4500); await ir(); await espera(400);
    const caja = await p.evaluate(() => { const r = document.querySelector('[data-pnt-or]').shadowRoot.getElementById('stage').getBoundingClientRect();
      return { x: Math.max(0, r.left) + scrollX, y: Math.max(0, r.top) + scrollY, width: Math.min(r.width, innerWidth), height: Math.min(r.bottom, innerHeight) - Math.max(0, r.top) }; });
    await p.screenshot({ path: path.join(DIR, nombre + '.png'), clip: caja });
    if (true) {
      await p.evaluate((k) => window.__or.lupa(k), CUFF); await espera(2600);
      await p.screenshot({ path: path.join(DIR, nombre + '-lupa.png'), clip: caja });
    }
  } finally { await b.close(); }
  console.log(nombre, avisos.length ? 'AVISOS:\n  ' + avisos.join('\n  ') : 'sin errores');
}
await una(1440, 900, false, 'compu');
if (process.env.SOLO !== 'compu') await una(390, 745, true, 'celu');
