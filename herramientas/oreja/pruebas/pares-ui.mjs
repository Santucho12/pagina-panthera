// Pares (2026-11-23): captura de la sección "Armá tu oreja" con el filtro "Pares" puesto y la lupa de un par, en el preview.
// Uso: node herramientas/oreja/pruebas/pares-ui.mjs [k=pcgb] → capturas/pares-ui/{lista,lupa}.png. No agrega nada al carrito.
import { createRequire } from 'module';
import fs from 'fs'; import path from 'path'; import { fileURLToPath } from 'url';
const require = createRequire(import.meta.url);
const puppeteer = require('../../../node_modules/puppeteer-core');
const AQUI = path.dirname(fileURLToPath(import.meta.url));
const K = process.argv[2] || 'pcgb';
const DIR = path.join(AQUI, 'capturas', 'pares-ui'); fs.mkdirSync(DIR, { recursive: true });
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
const b = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: 'new',
  args: ['--no-sandbox', '--enable-gpu', '--ignore-gpu-blocklist', '--use-angle=d3d11'] });
const avisos = [];
try {
  const p = await b.newPage();
  p.on('pageerror', (e) => avisos.push('pageerror: ' + String(e).slice(0, 300)));
  await p.setRequestInterception(true);
  p.on('request', (r) => (/\/__(recarga|version)/.test(r.url()) || r.url().includes('/comprar') ? r.abort() : r.continue()));
  await p.setViewport({ width: 1440, height: 900 });
  await p.emulateMediaFeatures([{ name: 'prefers-reduced-motion', value: 'no-preference' }]);
  await p.goto('http://localhost:5700/?ordebug', { waitUntil: 'domcontentloaded', timeout: 90000 });
  const ir = () => p.evaluate(() => {
    const h = document.querySelector('[data-pnt-or]'); if (!h || !h.shadowRoot) return false;
    const sec = h.closest('section') || h, y = sec.getBoundingClientRect().top + scrollY - 10;
    if (window.lenis) { window.lenis.stop(); window.lenis.scrollTo(y, { immediate: true, force: true }); } scrollTo(0, y);
    const c = h.shadowRoot.getElementById('cargando'); return !!(window.__or && c && c.classList.contains('listo'));
  });
  let ok = false; for (let i = 0; i < 120 && !ok; i++) { ok = await ir(); if (!ok) await espera(500); }
  if (!ok) throw new Error('el 3D no cargó');
  await espera(2500);
  const info = await p.evaluate(() => {
    const r = document.querySelector('[data-pnt-or]').shadowRoot;
    const chip = [...r.querySelectorAll('.chip')].find((c) => c.dataset.c === 'Pares');
    if (chip) chip.click();
    const vis = [...r.querySelectorAll('.card')].filter((c) => !c.hidden);
    return { chip: !!chip, visibles: vis.length, conPar: vis.filter((c) => c.querySelector('.par')).length, dock: (r.getElementById('dock-s') || {}).textContent };
  });
  console.log(JSON.stringify(info));
  await espera(800); await ir(); await espera(300);
  await p.screenshot({ path: path.join(DIR, 'lista.png') });
  await p.evaluate((k) => { const o = window.__or; o.vivos.slice().forEach((a) => { if (!a.sale) o.api.quitar(a.k); }); setTimeout(() => o.api.agregar(k, null, 'l1', true), 900); }, K);
  await espera(3500);
  await p.evaluate((k) => window.__or.lupa(k), K); await espera(2600);
  await p.screenshot({ path: path.join(DIR, 'lupa.png') });
  const txt = await p.evaluate(() => document.querySelector('[data-pnt-or]').shadowRoot.getElementById('lupa-d').textContent);
  console.log('lupa:', txt);
} finally { await b.close(); }
console.log(avisos.length ? 'AVISOS:\n  ' + avisos.join('\n  ') : 'sin errores');
