# Pares (2026-11-23): retoques después de pares_recorta.py.
#  - sin_acrilico k1,k2: saca el acrílico del exhibidor (zonas GRANDES blancas y sin color; los circonios son chicos y quedan).
#  - copia origen destino: el mismo modelo en otro tamaño usa el recorte limpio del grande (el tamaño se da en 3D con su alto).
#  - sin_piel k1,k2 (2026-11-26): saca la piel de la oreja que se coló en el recorte de una foto puesta (zonas rosadas grandes).
# Rehace la tarjeta, la HD y el relieve, y el contorno en pares-meta.json.
import os, sys, json, shutil
import numpy as np, cv2
from scipy import ndimage as ndi
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
A = os.path.join(AQUI, 'artefacto')
sys.path.insert(0, os.path.join(AQUI, '..', 'armador'))
from recorte import relieve  # noqa: E402
from recorta_aros import contorno  # noqa: E402
RUTA = os.path.join(AQUI, 'pares-meta.json')
meta = json.load(open(RUTA, encoding='utf-8'))


def guarda(k, hd):
    ys, xs = np.where(np.asarray(hd)[..., 3] > 10)
    hd = hd.crop((xs.min(), ys.min(), xs.max() + 1, ys.max() + 1))
    hd.save(os.path.join(A, 'aros-hd', k + '.webp'), 'WEBP', quality=90, alpha_quality=100, method=6)
    relieve(hd).save(os.path.join(A, 'aros-hd', k + '-n.webp'), 'WEBP', quality=92, method=6)
    t = hd.copy(); t.thumbnail((400, 400), Image.LANCZOS)
    t.save(os.path.join(A, 'aros', k + '.webp'), 'WEBP', quality=86, alpha_quality=100, method=6)
    meta[k] = {'k': k, 'asp': round(hd.width / hd.height, 4), 'px': list(hd.size), 'cont': contorno(hd)}


def sin_acrilico(k, area_min=0.004):
    im = Image.open(os.path.join(A, 'aros-hd', k + '.webp')).convert('RGBA')
    a = np.asarray(im).astype(np.float32)
    hsv = cv2.cvtColor(a[..., :3].astype(np.uint8), cv2.COLOR_RGB2HSV).astype(np.float32)
    blanco = (hsv[..., 1] < 45) & (hsv[..., 2] > 150) & (a[..., 3] > 10)
    blanco = ndi.binary_opening(blanco, iterations=2)
    lab, n = ndi.label(blanco)
    if n:
        areas = ndi.sum(np.ones_like(blanco), lab, range(1, n + 1))
        grandes = np.isin(lab, [i + 1 for i in range(n) if areas[i] > area_min * blanco.size])
        grandes = ndi.binary_dilation(grandes, iterations=3)
        alfa = a[..., 3] * (1 - cv2.GaussianBlur(grandes.astype(np.float32), (0, 0), 1.5))
        # se queda la pieza más grande (lo que quedó suelto del otro lado del acrílico, afuera)
        lab2, n2 = ndi.label(alfa > 127)
        if n2 > 1:
            ar2 = ndi.sum(np.ones_like(alfa), lab2, range(1, n2 + 1)); g = int(np.argmax(ar2)) + 1
            alfa *= ndi.binary_dilation(lab2 == g, iterations=2)
        a[..., 3] = alfa
        print(k, 'acrílico:', int(grandes.sum()), 'px')
    guarda(k, Image.fromarray(a.round().astype(np.uint8), 'RGBA'))


def sin_piel(k, area_min=0.0015):
    """(2026-11-26) Saca la piel de la oreja que se coló en el recorte de una foto puesta (ear cuffs): zonas rosadas/beige GRANDES
    (tono rojizo con algo de color). El metal plateado casi no tiene color y los reflejos rosados del metal son chicos: quedan."""
    im = Image.open(os.path.join(A, 'aros-hd', k + '.webp')).convert('RGBA')
    a = np.asarray(im).astype(np.float32)
    hsv = cv2.cvtColor(a[..., :3].astype(np.uint8), cv2.COLOR_RGB2HSV).astype(np.float32)
    piel = ((hsv[..., 0] < 18) | (hsv[..., 0] > 160)) & (hsv[..., 1] > 40) & (hsv[..., 2] > 80) & (a[..., 3] > 10)
    piel = ndi.binary_opening(piel, iterations=2)
    lab, n = ndi.label(piel)
    if n:
        areas = ndi.sum(np.ones_like(piel), lab, range(1, n + 1))
        grandes = np.isin(lab, [i + 1 for i in range(n) if areas[i] > area_min * piel.size])
        grandes = ndi.binary_dilation(grandes, iterations=2)
        alfa = a[..., 3] * (1 - cv2.GaussianBlur(grandes.astype(np.float32), (0, 0), 1.2))
        lab2, n2 = ndi.label(alfa > 127)      # se quedan las piezas grandes (lo suelto que quedó entre la piel, afuera)
        if n2 > 1:
            ar2 = ndi.sum(np.ones_like(alfa), lab2, range(1, n2 + 1))
            vale = [i + 1 for i in range(n2) if ar2[i] >= 0.03 * ar2.max()]
            alfa *= ndi.binary_dilation(np.isin(lab2, vale), iterations=2)
        a[..., 3] = alfa
        print(k, 'piel:', int(grandes.sum()), 'px')
    guarda(k, Image.fromarray(a.round().astype(np.uint8), 'RGBA'))


if __name__ == '__main__':
    acc = sys.argv[1]
    if acc == 'sin_acrilico':
        for k in sys.argv[2].split(','): sin_acrilico(k)
    elif acc == 'sin_piel':
        for k in sys.argv[2].split(','): sin_piel(k)
    elif acc == 'copia':
        o, d = sys.argv[2], sys.argv[3]
        guarda(d, Image.open(os.path.join(A, 'aros-hd', o + '.webp')).convert('RGBA'))
        print(d, '= recorte de', o)
    json.dump(meta, open(RUTA, 'w', encoding='utf-8'), ensure_ascii=False)
