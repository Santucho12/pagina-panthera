import path from 'path';
import { abrir, irASeccion, esperaListo, espera, capturaEscenario, enA3, AQUI } from './comun.mjs';
const { browser, page, avisos } = await abrir({ ancho: 1440, alto: 900, dpr: 1, query: 'a3debug' });
await page.waitForSelector('[data-pnt-a3]', { timeout: 60000 }); await espera(3000); await irASeccion(page); await esperaListo(page, 6000); await espera(2500);
for (const k of ['cmin','rcor','rfl2','clv2']) {
  await enA3(page, (raiz, k) => raiz.querySelector('.base[data-b="'+k+'"]').click(), k); await espera(4000);
  await capturaEscenario(page, path.join(AQUI, 'capturas', 'base-' + k + '.png'));
}
console.log('avisos', avisos); await browser.close(); process.exit(0);
