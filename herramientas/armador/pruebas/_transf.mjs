// (2026-11-26) Lee el precio y el precio con transferencia que muestran las tarjetas de los dos armadores (tiene que ser el % de la tienda).
import { createRequire } from 'module';
import { CHROME, PREVIEW } from './comun.mjs';
const require = createRequire(import.meta.url);
const puppeteer = require('puppeteer-core');
const browser = await puppeteer.launch({ executablePath: CHROME, headless: 'new', args: ['--no-sandbox'] });
const page = await browser.newPage();
await page.setViewport({ width: 1536, height: 864 });
await page.setRequestInterception(true);
page.on('request', (r) => (/__recarga|__version/.test(r.url()) ? r.abort() : r.continue()));
await page.goto(PREVIEW + '/', { waitUntil: 'domcontentloaded', timeout: 120000 });
const lee = (sel) => page.evaluate((sel) => {
  const h = document.querySelector(sel); const r = h && h.shadowRoot; if (!r) return null;
  return Array.from(r.querySelectorAll('.card')).slice(0, 3).map((c) => (c.textContent || '').replace(/\s+/g, ' ').trim().slice(0, 140));
}, sel);
let a3 = null, or = null;
for (let i = 0; i < 60 && !(a3 && a3.length && or && or.length); i++) { await new Promise((r) => setTimeout(r, 1000)); a3 = await lee('[data-pnt-a3]'); or = await lee('[data-pnt-or]'); }
console.log('PULSERA', JSON.stringify(a3, null, 1)); console.log('ARITOS', JSON.stringify(or, null, 1));
await browser.close();
