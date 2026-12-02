# Pares de aros (2026-11-23): baja las fotos de cada par de la tienda (todas) y arma una hoja de contacto para elegir cuál recortar.
# Lee los productos de pares.json ({k, n, url, pid, vid, p, a, st}); deja las fotos en pares/<k>-<i>.webp y la hoja en pares/hoja-*.jpg.
# Solo lee la tienda (GET), no escribe nada.
import os, re, sys, json, io, urllib.request, html
from PIL import Image, ImageDraw

AQUI = os.path.dirname(os.path.abspath(__file__))
DIR = os.path.join(AQUI, 'pares'); os.makedirs(DIR, exist_ok=True)
PARES = json.load(open(os.path.join(AQUI, 'pares.json'), encoding='utf-8'))


def baja(url):
    q = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    return urllib.request.urlopen(q, timeout=60).read()


def fotos(url):
    h = baja(url).decode('utf-8', 'replace')
    # las fotos del producto (la galería), en orden y sin repetir; se ignoran las de "te puede interesar" (van después del form)
    corte = h.find('js-product-form')
    h = h[:corte] if corte > 0 else h
    vistos, out = set(), []
    for m in re.finditer(r'//acdn-us\.mitiendanube\.com/stores/001/276/084/products/([^"\s]+?)-(?:480|640|1024)-(?:0|1024)\.(webp|jpg|png)', h):
        b = m.group(1)
        if b not in vistos: vistos.add(b); out.append((b, m.group(2)))
    return out


if __name__ == '__main__':
    filas = []
    for p in PARES:
        try:
            fs = fotos('https://pantherajoyeria.com.ar' + p['url'])
        except Exception as e:
            print(p['k'], 'ERROR', e); continue
        p['fotos'] = [b for b, _ in fs]; p['ext'] = [x for _, x in fs]
        ims = []
        for i, (b, x) in enumerate(fs[:5]):
            ruta = os.path.join(DIR, f"{p['k']}-{i}.webp")
            if not os.path.exists(ruta):
                Image.open(io.BytesIO(baja(f'https://acdn-us.mitiendanube.com/stores/001/276/084/products/{b}-640-0.{x}'))).convert('RGB').save(ruta, 'WEBP', quality=92)
            ims.append(Image.open(ruta))
        filas.append((p, ims))
        print(p['k'], len(fs), 'fotos', flush=True)
    json.dump(PARES, open(os.path.join(AQUI, 'pares.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    T = 200
    for h0 in range(0, len(filas), 9):
        parte = filas[h0:h0 + 9]
        hoja = Image.new('RGB', (130 + 5 * (T + 6), len(parte) * (T + 6)), 'white'); d = ImageDraw.Draw(hoja)
        for j, (p, ims) in enumerate(parte):
            y = j * (T + 6)
            d.text((4, y + 4), p['k'], fill='black'); d.text((4, y + 20), p['n'][:20], fill='black')
            for i, im in enumerate(ims):
                t = im.copy(); t.thumbnail((T, T)); hoja.paste(t, (130 + i * (T + 6), y)); d.text((132 + i * (T + 6), y + 2), str(i), fill='red')
        hoja.save(os.path.join(DIR, f'hoja-{h0 // 9 + 1}.jpg'), quality=85)
