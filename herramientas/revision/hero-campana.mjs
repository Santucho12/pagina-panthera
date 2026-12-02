// (2026-11-26) Prueba del hero de la campaña "50 % OFF" en la vista previa (o en la tienda real con URL=…): tamaños de celular/tablet/compu, primera visita
// (aviso de cookies a la vista), medidas de la tarjeta y de lo que podría taparla, franja, orden de secciones y tarjeta roja.
// Uso: node herramientas/revision/hero-campana.mjs [ig,android,se,grande,tablet,laptop,compu,full,bajo]
//      con URL=https://www.pantherajoyeria.com.ar/ prueba la tienda real. Capturas en herramientas/revision/capturas-hero/.
// Ojo: el aviso de cookies es position:fixed (offsetParent null): "cookies" sale null aunque se vea; mirarlo en las capturas.
import { createRequire } from 'module';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
const AQUI = path.dirname(fileURLToPath(import.meta.url));
const require = createRequire(path.join(AQUI, '..', '..', 'package.json'));
const puppeteer = require('puppeteer-core');
const espera = (ms) => new Promise((r) => setTimeout(r, ms));
const DIR = path.join(AQUI, 'capturas-hero') + path.sep;
fs.mkdirSync(DIR, { recursive: true });
const URL = process.env.URL || 'http://localhost:5700/';
const IG = 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22B83 Instagram 356.0.0.36.89 (iPhone14,5; iOS 18_1; es_AR; es-AR; scale=3.00; 1170x2532; 655437227)';
const AND = 'Mozilla/5.0 (Linux; Android 14; SM-A145M) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';
const TAM = {
  ig: [390, 664, IG, true], android: [360, 740, AND, true], se: [375, 548, IG, true], grande: [430, 830, IG, true],
  tablet: [768, 1024, null, false], laptop: [1366, 768, null, false], compu: [1440, 900, null, false], full: [1920, 1080, null, false], bajo: [1280, 640, null, false],
};
const elegidos = (process.argv[2] || Object.keys(TAM).join(',')).split(',');
const b = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: 'new', args: ['--no-sandbox', '--autoplay-policy=no-user-gesture-required'] });
try {
  for (const n of elegidos) {
    const [w, h, ua, movil] = TAM[n];
    const ctx = await b.createBrowserContext();
    const p = await ctx.newPage();
    const errores = [];
    p.on('pageerror', (e) => errores.push(String(e).slice(0, 160)));
    if (ua) await p.setUserAgent(ua);
    await p.setViewport({ width: w, height: h, deviceScaleFactor: movil ? 2 : 1, isMobile: movil, hasTouch: movil });
    await p.setRequestInterception(true);
    p.on('request', (r) => (/\/__(recarga|version)/.test(r.url()) ? r.abort() : r.continue()));
    await p.goto(URL + (URL.includes('?') ? '&' : '?') + 'x=' + Date.now(), { waitUntil: 'domcontentloaded', timeout: 90000 });
    await espera(7000);
    const d = await p.evaluate(() => {
      const R = (e) => { if (!e) return null; const r = e.getBoundingClientRect(); return { t: Math.round(r.top), b: Math.round(r.bottom), l: Math.round(r.left), r: Math.round(r.right) }; };
      const c = document.querySelector('.pnt-hero-oferta');
      const choca = (a, z) => a && z && a.t < z.b && z.t < a.b && a.l < z.r && z.l < a.r;
      const ck = document.querySelector('.js-notification-cookie-banner'); const ckR = ck && ck.offsetParent !== null ? R(ck) : null;
      const wa = R(document.querySelector('a.btn-whatsapp')); const nav = R(document.querySelector('.js-head-main')); const card = R(c);
      const btn = c && c.querySelector('.pnt-hero-cartel-btn');
      const desborda = c ? [...c.querySelectorAll('*')].filter((e) => { const r = e.getBoundingClientRect(); const cr = c.getBoundingClientRect(); return r.width && (r.right > cr.right + 0.5 || r.left < cr.left - 0.5); }).map((e) => e.className || e.tagName) : [];
      const cont = document.querySelector('.js-home-sections-container');
      const orden = cont ? [...cont.children].filter((e) => e.offsetHeight > 0).map((e) => ({ k: e.getAttribute('data-store') || e.className.split(' ')[0], y: Math.round(e.getBoundingClientRect().top + scrollY) })).sort((a, z) => a.y - z.y).map((e) => e.k + '@' + e.y) : [];
      const prod = [...document.querySelectorAll('.js-item-product')].find((e) => e.getBoundingClientRect().height > 50);
      return {
        enCaja: !!(c && c.closest('.pnt-hero-v')), card, alto: card && card.b - card.t, op: c && getComputedStyle(c).opacity,
        // (2026-12-01) el número grande: .pnt-ho-n (campaña 50 %) o .pnt-hon-n (cartel de Navidad, el "3x2")
        n50: c && c.querySelector('.pnt-ho-n, .pnt-hon-n') ? getComputedStyle(c.querySelector('.pnt-ho-n, .pnt-hon-n')).fontSize : null, boton: btn && btn.textContent.trim() + ' → ' + btn.getAttribute('href'),
        nav, wa, cookies: ckR, chocaWa: choca(card, wa), chocaCookies: choca(card, ckR), chocaNav: choca(card, nav), dentroDePantalla: card && card.t >= 0 && card.b <= innerHeight,
        desborda, franja: (document.querySelector('.pnt-barra') || {}).textContent, quieta: !!document.querySelector('.pnt-barra-quieta'),
        portadaRoja: (document.querySelector('.pnt-mv-portada-tit') || {}).textContent, ordenSecciones: orden.slice(0, 4).join(' · '), primerProductoY: prod ? Math.round(prod.getBoundingClientRect().top + scrollY) : null,
      };
    });
    console.log(n, `${w}×${h}`, JSON.stringify(d));
    if (errores.length) console.log('   ERRORES:', errores.join(' | '));
    await p.screenshot({ path: DIR + n + '.png' });
    await ctx.close();
  }
} finally { await b.close(); }
