# (2026-11-30) Ear cuffs y aros de foto nuevos → la tienda LOCAL (no sube nada). Como pares_tienda.py pero para ear cuffs recortados
# de su foto puesta con pares_recorta.py: copia fotos y contorno, y escribe/reemplaza su fila en oreja.tpl después del último ear cuff.
# Datos (ids, precios, stock) de nuevos_baja.py. Uso: python cuffs_tienda.py
import os, re, json, shutil

AQUI = os.path.dirname(os.path.abspath(__file__))
TIENDA = os.path.normpath(os.path.join(AQUI, '..', '..', 'tienda'))
EST = os.path.join(TIENDA, 'static', 'panthera', 'oreja')
TPL = os.path.join(TIENDA, 'snipplets', 'panthera', 'oreja.tpl')
META = json.load(open(os.path.join(AQUI, 'pares-meta.json'), encoding='utf-8'))

# k, nombre, metal, producto, variante, precio, anterior, stock, alto (cm), url
NUEVOS = [
    ('sest', 'Ear cuff estrella yellow', 'oro', 384641172, 1650465521, 17200, 28600, 1, 0.75, '/productos/estrella-yellow-grande-38-35b6n/'),
    ('csna', 'Ear cuff silver snake', 'plata', 384636554, 1650447877, 17200, 28600, 1, 0.75, '/productos/ear-cuff-siver-snake-3845-16vxj/'),
    ('cmul', 'Ear cuff florcitas multicolor', 'oro', 384635875, 1650444429, 21600, 35900, 1, 0.68, '/productos/ear-cuff-gold-florcitas-multicolor-de-circonios-3604-zy3m3/'),
    ('cesp', 'Ear cuff doble espiral gold', 'oro', 384635640, 1650443167, 12300, 20500, 2, 0.68, '/productos/ear-cuff-doble-espiral-gold-3276-1i9by/'),
    ('cazu', 'Ear cuff florcitas azules', 'plata', 384634159, 1650436805, 21600, 35900, 1, 0.68, '/productos/ear-cuff-silver-florcitas-azules-de-circonios-3613-o6tzc/'),
]


def fila(x):
    k, n, me, pid, vid, p, a, st, alto, url = x
    return (f"    {{ k: '{k}', n: '{n}', cat: 'Ear cuffs', me: '{me}', id: {pid}, v: {vid}, p: {p}, a: {a}, st: {st}, tipo: 'cuff', "
            f"asp: {META[k]['asp']}, ag: 0.5, cx: 0.5, alto: {alto}, url: '{url}', arg: '' }}")


if __name__ == '__main__':
    for x in NUEVOS:
        k = x[0]
        for sub, nombres in (('aros', [k + '.webp']), ('aros-hd', [k + '.webp', k + '-n.webp'])):
            for f in nombres:
                shutil.copyfile(os.path.join(AQUI, 'artefacto', sub, f), os.path.join(EST, sub, f))
    ruta = os.path.join(EST, 'contornos.js')
    js = open(ruta, encoding='utf-8').read()
    m = re.search(r'window\.PNT_OR_CONTORNOS = (\{.*\});\s*$', js, re.S)
    cont = json.loads(m.group(1))
    for x in NUEVOS: cont[x[0]] = META[x[0]]['cont']
    open(ruta, 'w', encoding='utf-8').write(js[:m.start(1)] + json.dumps(cont, separators=(',', ':')) + ';\n')
    t = open(TPL, encoding='utf-8').read()
    ks = {x[0] for x in NUEVOS}
    lineas = [l for l in t.split('\n') if not any(l.lstrip().startswith("{ k: '" + k + "'") for k in ks)]
    j = max(i for i, l in enumerate(lineas) if "tipo: 'cuff'" in l)
    nuevas = [fila(x) for x in NUEVOS]
    ultima = not lineas[j].rstrip().endswith(',')   # la última fila de la lista va sin coma
    if ultima: lineas[j] = lineas[j].rstrip() + ','
    nuevas = [f + ',' for f in nuevas[:-1]] + [nuevas[-1] + ('' if ultima else ',')]
    lineas[j + 1:j + 1] = nuevas
    open(TPL, 'w', encoding='utf-8').write('\n'.join(lineas))
    print(len(NUEVOS), 'en oreja.tpl; fotos y contornos copiados')
