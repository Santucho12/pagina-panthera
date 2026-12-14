import { abrir, espera, enA3 } from './comun.mjs';
const { browser, page, avisos } = await abrir({ ancho: 1440, alto: 900, query: 'a3debug' });
await page.waitForSelector('[data-pnt-a3]', { timeout: 60000 }); await espera(4000);
const r = await enA3(page, (raiz) => { const ks=[...raiz.querySelectorAll('[data-k]')].map(e=>e.dataset.k); return { n: ks.length, ks: ks.join(',') }; });
const pedidas = process.argv[2].split(',');
console.log('tarjetas', r.n, 'faltan:', pedidas.filter(k => !r.ks.split(',').includes(k)).join(',') || 'ninguna');
console.log('avisos', avisos);
await browser.close(); process.exit(0);
