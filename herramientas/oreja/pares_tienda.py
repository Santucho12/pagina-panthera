# Pares de aros (2026-11-23) → la tienda LOCAL (no sube nada). Pedido del usuario (2026-11-14): "que se coloque solo 1 en la oreja
# porque el otro iría del otro lado, pero que diga que es un par y vienen 2".
# - Copia las fotos (artefacto/aros, aros-hd) a tienda/static/panthera/oreja/.
# - Suma los contornos a tienda/static/panthera/oreja/contornos.js (para el volumen en 3D).
# - Escribe una fila por par en tienda/snipplets/panthera/oreja.tpl (entre los aritos y los ear cuffs), con par: 1 y sa: 1 (sin argolla
#   3D: la foto es el aro entero) y pas: 1 en los pasantes. Si ya estaban, las reemplaza.
# Datos (precio, stock, ids) de pares.json (leídos de la tienda el 2026-11-23). Medidas a mano en MEDIDAS (alto en cm de la parte
# visible y el punto del que cuelga, cx/ag en fracciones de la foto recortada). Uso: python pares_tienda.py
import os, re, json, shutil

AQUI = os.path.dirname(os.path.abspath(__file__))
TIENDA = os.path.normpath(os.path.join(AQUI, '..', '..', 'tienda'))
EST = os.path.join(TIENDA, 'static', 'panthera', 'oreja')
TPL = os.path.join(TIENDA, 'snipplets', 'panthera', 'oreja.tpl')
PARES = json.load(open(os.path.join(AQUI, 'pares.json'), encoding='utf-8'))
META = json.load(open(os.path.join(AQUI, 'pares-meta.json'), encoding='utf-8'))

# k: (alto cm, cx, ag, pasante)
MEDIDAS = {
    'pcgb': (2.0, 0.80, 0.02, 0), 'pcgm': (1.7, 0.80, 0.02, 0), 'pcgs': (1.4, 0.80, 0.02, 0),
    'pcsb': (2.0, 0.80, 0.02, 0), 'pcsm': (1.7, 0.80, 0.02, 0), 'pcss': (1.4, 0.80, 0.02, 0),
    'pgcr': (2.4, 0.62, 0.06, 1), 'pesp': (2.4, 0.45, 0.05, 1), 'ppin': (2.0, 0.55, 0.10, 1),
    'pgco': (2.2, 0.55, 0.05, 1), 'pgic': (2.2, 0.55, 0.08, 1), 'pcbp': (2.2, 0.50, 0.30, 1),
    'pfvm': (1.6, 0.85, 0.02, 0), 'pfvs': (1.3, 0.85, 0.02, 0), 'pfvb': (2.0, 0.85, 0.02, 0),
    'pdcc': (1.7, 0.50, 0.01, 0), 'pinm': (1.3, 0.70, 0.03, 0), 'pinc': (1.0, 0.70, 0.03, 0),
    'ppan': (2.4, 0.50, 0.01, 0), 'pmil': (1.5, 0.50, 0.02, 0), 'ptor': (1.6, 0.50, 0.03, 0),
    'pper': (2.3, 0.50, 0.02, 0), 'phoj': (1.4, 0.50, 0.40, 1), 'pcub': (1.5, 0.50, 0.02, 0),
    'pmgr': (1.1, 0.50, 0.02, 0),
}


def fila(p):
    k = p['k']; alto, cx, ag, pas = MEDIDAS[k]
    n = p['n'].replace("'", "’")
    return (f"    {{ k: '{k}', n: '{n}', cat: 'Pares', me: '{p['me']}', id: {p['pid']}, v: {p['vid']}, p: {p['p']}, a: {p['a']}, st: {p['st']}, "
            f"tipo: 'aro', asp: {META[k]['asp']}, ag: {ag}, cx: {cx}, alto: {alto}, url: '{p['url']}', arg: '', par: 1, sa: 1, pas: {pas} }},")


if __name__ == '__main__':
    # fotos
    for p in PARES:
        k = p['k']
        for sub, nombres in (('aros', [k + '.webp']), ('aros-hd', [k + '.webp', k + '-n.webp'])):
            for f in nombres:
                shutil.copyfile(os.path.join(AQUI, 'artefacto', sub, f), os.path.join(EST, sub, f))
    # contornos
    ruta = os.path.join(EST, 'contornos.js')
    js = open(ruta, encoding='utf-8').read()
    m = re.search(r'window\.PNT_OR_CONTORNOS = (\{.*\});\s*$', js, re.S)
    cont = json.loads(m.group(1))
    for p in PARES: cont[p['k']] = META[p['k']]['cont']
    js = js[:m.start(1)] + json.dumps(cont, separators=(',', ':')) + ';\n'
    open(ruta, 'w', encoding='utf-8').write(js)
    # filas en oreja.tpl: fuera las de pares viejas; las nuevas, justo antes del primer ear cuff
    t = open(TPL, encoding='utf-8').read()
    ks = {p['k'] for p in PARES}
    lineas = [l for l in t.split('\n') if not any(l.lstrip().startswith("{ k: '" + k + "'") for k in ks)]
    i = next(i for i, l in enumerate(lineas) if "tipo: 'cuff'" in l)
    lineas[i:i] = [fila(p) for p in PARES]
    t = '\n'.join(lineas)
    # que el <li> pase los datos nuevos
    if 'data-par=' not in t:
        t = t.replace('data-arg="{{ c.arg }}"', 'data-arg="{{ c.arg }}" data-par="{{ c.par }}" data-sa="{{ c.sa }}" data-pas="{{ c.pas }}"', 1)
    open(TPL, 'w', encoding='utf-8').write(t)
    print(len(PARES), 'pares en oreja.tpl, fotos y contornos copiados')
