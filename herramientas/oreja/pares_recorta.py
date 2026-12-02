# Pares de aros (2026-11-23): recorta UN aro del par desde su foto (la puesta en la oreja, de perfil como la del armador, o la de
# estudio). Caja a mano por par (CAJAS: foto, x0, y0, x1, y1 en fracciones de la foto de 640), agrandada ×4 con Real-ESRGAN, rembg
# (isnet-general-use) para la silueta y la pieza principal. Deja aros/<k>.webp (tarjeta), aros-hd/<k>.webp (+ -n relieve) en
# artefacto/ y una hoja de control (pares/control.jpg) con cada recorte sobre azul.
# Uso: python pares_recorta.py [k1,k2,...]
import os, sys, json, subprocess, time
import numpy as np
from scipy import ndimage as ndi
from PIL import Image, ImageDraw, ImageFilter

AQUI = os.path.dirname(os.path.abspath(__file__))
SALIDA = os.path.join(AQUI, 'artefacto')
TMP = os.path.join(AQUI, 'tmp')
ESRGAN = os.path.join(AQUI, '..', 'armador', 'realesrgan', 'realesrgan-ncnn-vulkan.exe')
for d in (os.path.join(SALIDA, 'aros'), os.path.join(SALIDA, 'aros-hd'), TMP): os.makedirs(d, exist_ok=True)
sys.path.insert(0, os.path.join(AQUI, '..', 'armador'))
from recorte import relieve  # noqa: E402
from recorta_aros import principal, contorno  # noqa: E402

CAJAS = json.load(open(os.path.join(AQUI, 'pares-cajas.json'), encoding='utf-8'))
SES = None


def mascara(im):
    global SES
    from rembg import new_session, remove
    if SES is None: SES = new_session('isnet-general-use')
    return np.asarray(remove(im, session=SES, only_mask=True)).astype(np.float32) / 255


def forma(figuras, foto_wh, origen, rec_wh, grande_wh, espejo):
    """(2026-11-26) Máscara a mano para las fotos puestas donde rembg se lleva piel de la oreja (la plata refleja la piel y por color no
    se puede separar): figuras en píxeles de la foto de 640 → ["e", cx, cy, rx, ry] elipse, ["c", x1, y1, x2, y2, r] tramo con
    puntas redondas, ["r", x0, y0, x1, y1] rectángulo redondeado. Se dibuja sobre el recorte de la caja, se espeja igual que la foto y
    se agranda al tamaño de la imagen ×4."""
    s = foto_wh[0] / 640
    m = Image.new('L', rec_wh, 0); d = ImageDraw.Draw(m)
    P = lambda x, y: ((x * s) - origen[0], (y * s) - origen[1])
    for f in figuras:
        if f[0] == 'e':
            (cx, cy), rx, ry = P(f[1], f[2]), f[3] * s, f[4] * s
            d.ellipse((cx - rx, cy - ry, cx + rx, cy + ry), fill=255)
        elif f[0] == 'c':
            p1, p2, r = P(f[1], f[2]), P(f[3], f[4]), f[5] * s
            d.line([p1, p2], fill=255, width=round(2 * r))
            for (x, y) in (p1, p2): d.ellipse((x - r, y - r, x + r, y + r), fill=255)
        elif f[0] == 'r':
            (ax, ay), (bx, by) = P(f[1], f[2]), P(f[3], f[4])
            d.rounded_rectangle((ax, ay, bx, by), radius=4 * s, fill=255)
    if espejo: m = m.transpose(Image.FLIP_LEFT_RIGHT)
    m = m.resize(grande_wh, Image.BILINEAR).filter(ImageFilter.GaussianBlur(2))
    return np.asarray(m).astype(np.float32) / 255


def recorta(k):
    f, x0, y0, x1, y1 = CAJAS[k][:5]
    foto = Image.open(os.path.join(AQUI, 'pares', f'{k}-{f}.webp')).convert('RGB')
    W, H = foto.size
    rec = foto.crop((round(x0 * W), round(y0 * H), round(x1 * W), round(y1 * H)))
    if len(CAJAS[k]) > 5 and CAJAS[k][5]: rec = rec.transpose(Image.FLIP_LEFT_RIGHT)   # foto puesta: la oreja mira al revés que la del armador
    ent, x4 = os.path.join(TMP, k + '-in.png'), os.path.join(TMP, k + '-x4.png')
    rec.save(ent)
    subprocess.run([ESRGAN, '-i', ent, '-o', x4, '-n', 'realesrgan-x4plus', '-s', '4', '-t', '128', '-j', '1:1:1'], check=True, capture_output=True)
    grande = Image.open(x4).convert('RGB')
    os.remove(ent); os.remove(x4)
    fz = 1400 / max(grande.size)
    if fz < 1: grande = grande.resize((round(grande.width * fz), round(grande.height * fz)), Image.LANCZOS)
    a = mascara(grande)
    a = np.clip((a - 0.10) / 0.75, 0, 1)
    if len(CAJAS[k]) > 6 and CAJAS[k][6]: a *= forma(CAJAS[k][6], (W, H), (round(x0 * W), round(y0 * H)), rec.size, grande.size, len(CAJAS[k]) > 5 and CAJAS[k][5])
    pieza = principal(a, 0.45)
    a = a * ndi.binary_dilation(pieza, iterations=3)
    c = np.asarray(grande).astype(np.float32)
    ys, xs = np.where(a > 0.04)
    if not len(ys): raise RuntimeError('rembg no encontró nada')
    rgba = np.dstack([c, a * 255])[ys.min():ys.max() + 1, xs.min():xs.max() + 1].round().astype(np.uint8)
    hd = Image.fromarray(rgba, 'RGBA')
    if max(hd.size) > 1024: s = 1024 / max(hd.size); hd = hd.resize((round(hd.width * s), round(hd.height * s)), Image.LANCZOS)
    hd.save(os.path.join(SALIDA, 'aros-hd', k + '.webp'), 'WEBP', quality=90, alpha_quality=100, method=6)
    relieve(hd).save(os.path.join(SALIDA, 'aros-hd', k + '-n.webp'), 'WEBP', quality=92, method=6)
    t = hd.copy(); t.thumbnail((400, 400), Image.LANCZOS)
    t.save(os.path.join(SALIDA, 'aros', k + '.webp'), 'WEBP', quality=86, alpha_quality=100, method=6)
    return {'k': k, 'asp': round(hd.width / hd.height, 4), 'px': list(hd.size), 'cont': contorno(hd)}


def hoja(ks):
    T = 220
    cols = 7
    filas = (len(ks) + cols - 1) // cols
    out = Image.new('RGB', (cols * (T + 8), filas * (T + 24)), 'white'); d = ImageDraw.Draw(out)
    for i, k in enumerate(ks):
        ruta = os.path.join(SALIDA, 'aros-hd', k + '.webp')
        if not os.path.exists(ruta): continue
        im = Image.open(ruta); im.thumbnail((T, T))
        fondo = Image.new('RGBA', (T, T), (60, 120, 200, 255)); fondo.alpha_composite(im, ((T - im.width) // 2, (T - im.height) // 2))
        x, y = (i % cols) * (T + 8), (i // cols) * (T + 24)
        out.paste(fondo.convert('RGB'), (x, y + 20)); d.text((x + 2, y + 4), k, fill='black')
    out.save(os.path.join(AQUI, 'pares', 'control.jpg'), quality=88)


if __name__ == '__main__':
    ks = sys.argv[1].split(',') if len(sys.argv) > 1 else list(CAJAS)
    ruta = os.path.join(AQUI, 'pares-meta.json')
    meta = json.load(open(ruta, encoding='utf-8')) if os.path.exists(ruta) else {}
    for k in ks:
        t0 = time.time()
        try:
            meta[k] = recorta(k); print(k, meta[k]['px'], 'asp', meta[k]['asp'], 'huecos', len(meta[k]['cont']) - 1, round(time.time() - t0, 1), 's', flush=True)
        except Exception as e:
            print(k, 'ERROR', e, flush=True)
        json.dump(meta, open(ruta, 'w', encoding='utf-8'), ensure_ascii=False)
    hoja(list(CAJAS))
