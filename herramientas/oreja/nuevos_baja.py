# (2026-11-30) Aros nuevos de la tienda: baja datos (producto, variante, precio, anterior, stock) y las fotos de cada uno a
# pares/<k>-<i>.webp, y arma pares/hoja-nuevos.jpg para elegir foto y caja (pares-cajas.json). Solo lee la tienda.
# Uso: python nuevos_baja.py k=/productos/...  k2=/productos/...
import os, re, sys, json, io, html
from PIL import Image, ImageDraw
from pares_hoja import baja, fotos, DIR

filas = []
for arg in sys.argv[1:]:
    k, url = arg.split('=', 1)
    h = baja('https://pantherajoyeria.com.ar' + url).decode('utf-8', 'replace')
    m = re.search(r'data-variants="([^"]+)"', h)
    vs = json.loads(html.unescape(m.group(1))) if m else []
    pid = re.search(r'data-product-id="(\d+)"', h) or re.search(r'"product_id":\s*(\d+)', h)
    v = vs[0] if vs else {}
    print(json.dumps({'k': k, 'url': url, 'id': pid and int(pid.group(1)), 'v': v.get('id'), 'p': v.get('price_number'),
                      'a': v.get('compare_at_price_number'), 'st': v.get('stock'), 'nvars': len(vs),
                      'transf': v.get('price_with_payment_discount')}, ensure_ascii=False), flush=True)
    ims = []
    for i, (b, x) in enumerate(fotos('https://pantherajoyeria.com.ar' + url)[:5]):
        ruta = os.path.join(DIR, f'{k}-{i}.webp')
        if not os.path.exists(ruta):
            Image.open(io.BytesIO(baja(f'https://acdn-us.mitiendanube.com/stores/001/276/084/products/{b}-640-0.{x}'))).convert('RGB').save(ruta, 'WEBP', quality=92)
        ims.append(Image.open(ruta))
    filas.append((k, ims))
T = 300
hoja = Image.new('RGB', (80 + 5 * (T + 6), len(filas) * (T + 6)), 'white'); d = ImageDraw.Draw(hoja)
for j, (k, ims) in enumerate(filas):
    y = j * (T + 6); d.text((4, y + 4), k, fill='black')
    for i, im in enumerate(ims):
        t = im.copy(); t.thumbnail((T, T)); hoja.paste(t, (80 + i * (T + 6), y)); d.text((82 + i * (T + 6), y + 2), str(i), fill='red')
hoja.save(os.path.join(DIR, 'hoja-nuevos.jpg'), quality=88)
