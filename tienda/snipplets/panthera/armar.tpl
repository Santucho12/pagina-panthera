{# Panthera — "Armá tu pulsera" en 3D (2026-11-10). Elegís la base (cada una con su cierre), el talle y los charms, y la ves armada
   en 3D; "Agregar al carrito" pone la pulsera (en tu talle) y cada charm juntos en el carrito. Es el armador del artefacto "El riel"
   (vista pulsera) pasado a la tienda: la lógica está en static/panthera/armar3d.js y los estilos en armar3d.css (van adentro del
   componente, en su Shadow DOM, así Lima no los toca). La escena 3D está en static/panthera/armar3d-escena.js (data-escena: la
   pide armar3d.js recién cerca de la sección, con three.js 0.187.0). Fotos: static/panthera/arma/charms (recortadas sin fondo) y arma/bases.

   ⚠️ Los datos de abajo (ids, variantes, precios, stock) son los de la tienda real al 2026-11-10 y están escritos a mano: el tema no
   puede pedirle a la tienda "este producto en particular" desde el inicio. Si cambia un precio o el stock, actualizarlo acá.
   El carrito SIEMPRE cobra el precio real (esto es solo lo que se muestra). Cómo sacar los datos de otro producto: abrir su página;
   el id está en <input name="add_to_cart"> y el id de cada talle (variante), en data-variants.
   - p = precio, a = precio de antes (tachado), st = stock (1 = "Última"; 0 = sin stock, el talle aparece tachado).
   - Charms: tipo 'c' = de cuenta (la cadena lo atraviesa por el medio) o 'd' = colgante; ag = altura del agujero (fracción desde
     arriba de la foto recortada; en los colgantes, el centro del agujero de su aro); alto = tamaño en 3D; asp = ancho/alto de la
     foto. Si se cambia una foto, recalcular asp. hueco (opcional): el 3D busca solo el agujero que se ve en la foto;
     la cadena pasa por DELANTE del borde por donde entra, se mete en el agujero y queda tapada por el otro lado de la pieza
     (2026-11-12). Si lo encuentra mal: 'no' = sin agujero a la vista (la cadena pasa por detrás de la pieza);
     'cx,cy,rx,ry' lo fija a mano (centro y radios del agujero en fracciones de la foto) y 'cx,cy,rx,ry,lado' dice además de
     qué lado entra la cadena (1: por la izquierda de la foto; -1: por la derecha; es el lado del aro que se ve de frente).
     Para revisar todos: node herramientas/armador/pruebas/agujeros.mjs (lista los que quedaron sin agujero) y enhebrado.mjs.
     Cada charm tiene además su foto en alta y su relieve (arma/charms-hd/) y su contorno (arma/contornos.js): los genera
     herramientas/armador/recorte.py (ver su LEEME). El 3D los usa para darle volumen; las tarjetas usan la foto liviana.
   - Bases: cierre = el modelo 3D del cierre (flor, corazon, barril, circulos, arbol, rosa, rigida); rad = grosor de la cadena.

   ⚠️ Preparado en local: NO subido. #}
{% set pnt_a3_bases = [
    { k: 'hart', n: 'Heart cristales', id: 229441882, url: '/productos/pulsera-heart-cristales-3163/', p: 135600, a: 135600, cierre: 'corazon', desc: 'Cierre de corazón con cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1011717499, st: 1 }, { t: '18 cm', v: 1011717500, st: 4 }, { t: '19 cm', v: 1333665671, st: 4 }, { t: '20 cm', v: 1333665680, st: 0 }, { t: '21 cm', v: 1333665689, st: 0 }] },
    { k: 'crys', n: 'Crystal', id: 229442340, url: '/productos/pulsera-crystal-456/', p: 135600, a: 135600, cierre: 'barril', desc: 'Cierre de barril con cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1126371830, st: 0 }, { t: '18 cm', v: 1011719192, st: 0 }, { t: '19 cm', v: 1011719190, st: 2 }, { t: '20 cm', v: 1126371836, st: 1 }, { t: '21 cm', v: 1333670274, st: 1 }] },
    { k: 'circ', n: 'Broche de cristales circulares', id: 229444911, url: '/productos/pulsera-broche-de-cristales-circulares-3136/', p: 81400, a: 135600, cierre: 'circulos', desc: 'Cierre redondo con anillos de cristales', rad: 0.054,
      talles: [{ t: '17 cm', v: 1011735983, st: 0 }, { t: '18 cm', v: 1011735984, st: 0 }, { t: '19 cm', v: 1011735985, st: 0 }] },
    { k: 'silv', n: 'Silver Flower', id: 253322375, url: '/productos/pulsera-silver-flower-454/', p: 81400, a: 135600, cierre: 'flor', desc: 'Cierre redondo esmaltado con flor', rad: 0.062,
      talles: [{ t: '17 cm', v: 1472532222, st: 0 }, { t: '18 cm', v: 1472532219, st: 0 }, { t: '19 cm', v: 1472532221, st: 0 }] },
    { k: 'arbo', n: 'Cierre árbol family', id: 127010328, url: '/productos/pulsera-cierre-arbol-family-19-cm-1499/', p: 135600, a: 135600, cierre: 'arbol', desc: 'Cierre de corazón con el árbol de la familia', rad: 0.062,
      talles: [{ t: '18 cm', v: 1511896752, st: 4 }, { t: '19 cm', v: 1511896754, st: 0 }, { t: '20 cm', v: 1540958128, st: 1 }, { t: '21 cm', v: 1540958131, st: 0 }] },
    { k: 'rosb', n: 'Cierre de rosa', id: 339464352, url: '/productos/pulsera-cierre-de-rosa-3901-1b3ws/', p: 135600, a: 135600, cierre: 'rosa', desc: 'Cierre en forma de rosa', rad: 0.062,
      talles: [{ t: '17 cm', v: 1508699622, st: 1 }, { t: '18 cm', v: 1508699623, st: 1 }, { t: '19 cm', v: 1508699624, st: 5 }, { t: '20 cm', v: 1655585815, st: 1 }, { t: '21 cm', v: 1655585816, st: 1 }] },
    { k: 'rigi', n: 'Rígida broche de circonios azules', id: 339456487, url: '/productos/pulsera-broche-de-circonios-azules-q6cim/', p: 135600, a: 135600, cierre: 'rigida', desc: 'Rígida, con cierre de cristales azules', rad: 0.05,
      talles: [{ t: '18 cm', v: 1508669179, st: 1 }, { t: '19 cm', v: 1508669180, st: 0 }] },
    { k: 'flex', n: 'Silver Flex', id: 229443081, url: '/productos/pulsera-silver-flex-3164/', p: 135600, a: 135600, cierre: 'liso', desc: 'Cierre de barril liso', rad: 0.062,
      talles: [{ t: '17 cm', v: 1011723383, st: 0 }, { t: '18 cm', v: 1011723387, st: 3 }, { t: '19 cm', v: 1011723391, st: 1 }, { t: '20 cm', v: 1340108557, st: 0 }, { t: '21 cm', v: 1333658573, st: 0 }] },
    { k: 'hoja', n: 'Hojita crystal and rose', id: 229441143, url: '/productos/pulsera-hojita-crystal-and-rose-3154/', p: 135600, a: 135600, cierre: 'hojas', desc: 'Cierre grabado con hojas, con una hojita rosé y una de plata colgando', rad: 0.062,
      talles: [{ t: '17 cm', v: 1011714013, st: 0 }, { t: '18 cm', v: 1011714017, st: 0 }, { t: '19 cm', v: 1011714024, st: 0 }, { t: '20 cm', v: 1540944901, st: 1 }, { t: '21 cm', v: 1011714028, st: 0 }] },
    { k: 'flow', n: 'Flores white', id: 126999923, url: '/productos/pulsera-flores-white-19-cm-1496/', p: 135600, a: 135600, cierre: 'flores', desc: 'Cierre con flores esmaltadas en blanco y una margarita colgando', rad: 0.062,
      talles: [{ t: '17 cm', v: 1471746968, st: 0 }, { t: '18 cm', v: 1471746969, st: 1 }, { t: '19 cm', v: 1471746971, st: 2 }, { t: '20 cm', v: 1471746972, st: 1 }] },
    { k: 'star', n: 'Cierre Star', id: 126999648, url: '/productos/pulsera-cierre-star-1489/', p: 135600, a: 135600, cierre: 'estrella', desc: 'Cierre de estrella con cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1287239139, st: 1 }, { t: '18 cm', v: 1287239145, st: 4 }, { t: '19 cm', v: 1287239149, st: 4 }, { t: '20 cm', v: 1287239153, st: 0 }] },
    { k: 'tbar', n: 'Stars', id: 212662830, url: '/productos/stars/', p: 135600, a: 135600, cierre: 'tbarra', desc: 'Cierre en T con una estrella de cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1540950525, st: 1 }, { t: '18 cm', v: 1652872891, st: 2 }, { t: '19 cm', v: 927050704, st: 2 }] },
    { k: 'luna', n: 'Luna con estrellas', id: 339460950, url: '/productos/pulsera-cierre-de-luna-con-estrellas-colgantes-azul-y-cristal-3898-tat2e/', p: 135600, a: 135600, cierre: 'luna', desc: 'Cierre de luna azul noche con dos estrellas colgando', rad: 0.062,
      talles: [{ t: '17 cm', v: 1508686019, st: 0 }, { t: '18 cm', v: 1508686020, st: 0 }, { t: '19 cm', v: 1508686021, st: 2 }] },
    { k: 'ccir', n: 'Cierre corazón con circonio', id: 339454287, url: '/productos/pulsera-cierre-corazon-con-circonio-3788-mujr6/', p: 135600, a: 135600, cierre: 'corazonLiso', desc: 'Cierre de corazón de plata con circonios', rad: 0.062,
      talles: [{ t: '17 cm', v: 1508661927, st: 1 }, { t: '18 cm', v: 1508661928, st: 4 }, { t: '19 cm', v: 1508661929, st: 4 }, { t: '20 cm', v: 1655582936, st: 0 }] },
    { k: 'rflo', n: 'Rígida cierre flor', id: 386373926, url: '/productos/pulsera-rigida-cierre-flor-wo1qc/', p: 135600, a: 135600, cierre: 'florBlanca', cadena: 'rigida', desc: 'Rígida, con cierre de flor esmaltada en blanco y cristales', rad: 0.05,
      talles: [{ t: '18 cm', v: 1655555425, st: 2 }, { t: '19 cm', v: 1655555426, st: 0 }, { t: '20 cm', v: 1655555427, st: 1 }] },
    { k: 'ctor', n: 'Flex Crystal torzada', id: 386373153, url: '/productos/pulsera-flex-crystal-torzada-1bxvi/', p: 135600, a: 135600, cierre: 'barril', cadena: 'torzada', desc: 'Cadena torzada con cierre de barril con cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1655553736, st: 1 }, { t: '18 cm', v: 1655553737, st: 2 }, { t: '19 cm', v: 1655553738, st: 3 }] },
    { k: 'htor', n: 'Heart cristales torzada', id: 386372798, url: '/productos/pulsera-heart-cristales-torzada-b151g/', p: 135600, a: 135600, cierre: 'corazon', cadena: 'torzada', desc: 'Cadena torzada con cierre de corazón con cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1655552944, st: 0 }, { t: '18 cm', v: 1655552945, st: 1 }, { t: '19 cm', v: 1655552946, st: 2 }] },
    { k: 'mtor', n: 'Cierre Minnie torzada', id: 386372331, url: '/productos/pulsera-cierre-minnie-torzada-144de/', p: 135600, a: 135600, cierre: 'minnie', cadena: 'torzada', desc: 'Cadena torzada con cierre de Minnie', rad: 0.062,
      talles: [{ t: '17 cm', v: 1655551809, st: 1 }, { t: '18 cm', v: 1655551810, st: 1 }, { t: '19 cm', v: 1655551811, st: 2 }] },
    { k: 'cmin', n: 'Cierre Minnie', id: 387745405, url: '/productos/pulsera-cierre-minnie-bnmfe/', p: 135600, a: 135600, cierre: 'minnie', desc: 'Cierre de Minnie con moño de cristales', rad: 0.062,
      talles: [{ t: '17 cm', v: 1659046694, st: 0 }, { t: '18 cm', v: 1659046695, st: 1 }, { t: '19 cm', v: 1659046696, st: 0 }] },
    { k: 'rfl2', n: 'Rígida flor', id: 387743456, url: '/productos/pulsera-rigida-flor-vhjh0/', p: 135600, a: 135600, cierre: 'florBlanca', cadena: 'rigida', desc: 'Rígida, con cierre de flor esmaltada en blanco y cristales', rad: 0.05,
      talles: [{ t: '18 cm', v: 1659041100, st: 1 }, { t: '19 cm', v: 1659041101, st: 0 }, { t: '20 cm', v: 1659041102, st: 1 }] },
    { k: 'clv2', n: 'Cierre love', id: 387742860, url: '/productos/pulsera-cierre-love-64i4i/', p: 135600, a: 135600, cierre: 'corazon', desc: 'Cierre de corazón con cristales', rad: 0.062,
      talles: [{ t: '18 cm', v: 1659039333, st: 1 }, { t: '19 cm', v: 1659039334, st: 0 }, { t: '20 cm', v: 1659039335, st: 0 }] },
    { k: 'rcor', n: 'Rígida corazones', id: 387743938, url: '/productos/pulsera-rigida-corazones-16lqs/', p: 136500, a: 136500, cierre: 'corazonLiso', cadena: 'rigida', desc: 'Rígida, con cierre de corazón de plata grabado', rad: 0.05,
      talles: [{ t: '17 cm', v: 1659042421, st: 1 }, { t: '18 cm', v: 1659042422, st: 0 }, { t: '19 cm', v: 1659042423, st: 0 }] }
] %}
{# 2026-11-16: me: 'oro' = charm dorado (filtro por metal del armador; sin me = plateado). Sacado de las fotos: Flor rose cristal (rose gold), Travel lover, Árbol gold y Mickey gold. #}
{# 2026-11-11: se sumaron los 35 charms/dijes que faltaban (62 en total, todos los de la categoría Charms/Dijes de la tienda ese día) #}
{% set pnt_a3_charms = [
    { k: 'vali', n: 'Valija rosa', cat: 'Viajes', me: 'oro', id: 129656252, v: 507888073, p: 98000, a: 98000, st: 0, tipo: 'c', ag: 0.5583, alto: 0.4532, asp: 0.9547, url: '/productos/valija-rosa-love-traels-1537/', hueco: 'no' },
    { k: 'adve', n: 'Adventure', cat: 'Viajes', id: 95732339, v: 364652442, p: 72880, a: 91100, st: 0, tipo: 'd', ag: 0.1825, alto: 0.9863, asp: 0.4554, url: '/productos/adventure-816/', hueco: 'no' },
    { k: 'stit', n: 'Stitch', cat: 'Disney', id: 168374749, v: 636613295, p: 98000, a: 98000, st: 1, tipo: 'c', ag: 0.4921, alto: 0.5072, asp: 0.761, url: '/productos/stitch-1806/' },
    { k: 'mmb', n: 'Mickey manitos', cat: 'Disney', id: 168376469, v: 636621706, p: 89440, a: 111800, st: 0, tipo: 'd', ag: 0.209, alto: 0.7842, asp: 0.6009, url: '/productos/mickey-manitos-blancas-2199/', hueco: '0.45,0.209,0.055,0.1035' },
    { k: 'mom', n: 'Mom', cat: 'Amor y familia', id: 173334738, v: 660102566, p: 98000, a: 98000, st: 4, tipo: 'd', ag: 0.221, alto: 0.8352, asp: 0.4812, url: '/productos/mom-con-corazon-nacar-rosa-1545/' },
    { k: 'home', n: 'Home happy place', cat: 'Amor y familia', id: 138273485, v: 536659306, p: 98000, a: 98000, st: 4, tipo: 'c', ag: 0.4667, alto: 0.4731, asp: 1.0688, url: '/productos/home-happy-place-1826/', hueco: '0.156,0.564,0.085,0.17,1' },
    { k: 'broc', n: 'Broche Mickey y Minnie', cat: 'Disney', id: 168465036, v: 637087476, p: 104800, a: 104800, st: 1, tipo: 'c', ag: 0.4973, alto: 0.4054, asp: 0.936, url: '/productos/broche-minnie-mickey-2196/' },
    { k: 'cora', n: 'Corazón red & silver', cat: 'Amor y familia', id: 173333360, v: 660096873, p: 98000, a: 98000, st: 3, tipo: 'd', ag: 0.198, alto: 0.8481, asp: 0.4978, url: '/productos/corazon-red-and-silver-1519/' },
    { k: 'wood', n: 'Woody', cat: 'Disney', id: 149138013, v: 571511556, p: 102900, a: 102900, st: 1, tipo: 'd', ag: 0.163, alto: 1.15, asp: 0.2821, url: '/productos/woody-1934/' },
    { k: 'jess', n: 'Jessie', cat: 'Disney', id: 209884900, v: 876361534, p: 102900, a: 102900, st: 1, tipo: 'd', ag: 0.15, alto: 1.1387, asp: 0.2937, url: '/productos/jessie-1933/', hueco: '0.336,0.15,0.06,0.078,1' },
    { k: 'ange', n: 'Angelito celeste', cat: 'Amor y familia', id: 173473022, v: 660772310, p: 94800, a: 94800, st: 1, tipo: 'c', ag: 0.4744, alto: 0.436, asp: 1.1393, url: '/productos/angelito-celeste-1975/' },
    { k: 'buzz', n: 'Buzz Lightyear', cat: 'Disney', id: 149152220, v: 571539890, p: 102900, a: 102900, st: 1, tipo: 'd', ag: 0.161, alto: 0.9831, asp: 0.4138, url: '/productos/buzz-lightyear-1932/' },
    { k: 'flor', n: 'Flor rose cristal', cat: 'Brillos y cielo', me: 'oro', id: 363804266, v: 1585855381, p: 100300, a: 100300, st: 2, tipo: 'd', ag: 0.153, alto: 0.7481, asp: 0.5581, url: '/productos/flor-rose-cristal-y-violeta-2426-90y16/', hueco: '0.5,0.153,0.155,0.09,1' },
    { k: 'rosa', n: 'Super rosa crystal', cat: 'Brillos y cielo', id: 363800372, v: 1585842951, p: 117300, a: 117300, st: 2, tipo: 'c', ag: 0.5065, alto: 0.4936, asp: 0.9677, url: '/productos/super-rosa-crystal-3545-z6y2n/', hueco: 'no' },
    { k: 'fam', n: 'Family forever', cat: 'Amor y familia', id: 363797957, v: 1585834719, p: 96300, a: 96300, st: 8, tipo: 'c', ag: 0.5054, alto: 0.4749, asp: 1.0396, url: '/productos/family-forever-cristal-3293-gjvco/' },
    { k: 'ceni', n: 'Cenicienta', cat: 'Disney', id: 363772724, v: 1585768576, p: 112900, a: 112900, st: 4, tipo: 'd', ag: 0.163, alto: 1.0152, asp: 0.3333, url: '/productos/princesa-cenicienta-con-vestido-magico-3291-m6c3x/' },
    { k: 'minp', n: 'Minnie patinadora', cat: 'Disney', id: 363768392, v: 1585756706, p: 111800, a: 111800, st: 1, tipo: 'd', ag: 0.175, alto: 1.1, asp: 0.2958, url: '/productos/minnie-patinadora-3774-1lhip/' },
    { k: 'gato', n: 'Gato de Alicia', cat: 'Disney', id: 363718658, v: 1585614772, p: 102500, a: 102500, st: 1, tipo: 'c', ag: 0.4887, alto: 0.529, asp: 0.7384, url: '/productos/gato-de-alicia-3961-z9ugb/' },
    { k: 'mone', n: 'Moneda sun', cat: 'Brillos y cielo', id: 363718149, v: 1585613760, p: 100300, a: 100300, st: 1, tipo: 'd', ag: 0.185, alto: 0.84, asp: 0.5178, url: '/productos/moneda-sun-3759-7izic/' },
    { k: 'estr', n: 'Estrellita pink', cat: 'Brillos y cielo', id: 356629270, v: 1562399117, p: 77200, a: 77200, st: 1, tipo: 'd', ag: 0.212, alto: 0.625, asp: 0.6, url: '/productos/estrellita-pink-mini-1553-93kgi/' },
    { k: 'glob', n: 'Globo aerostático', cat: 'Viajes', id: 356615834, v: 1562367366, p: 98000, a: 98000, st: 1, tipo: 'd', ag: 0.2845, alto: 0.6959, asp: 0.6316, url: '/productos/globo-aerostatico-red-and-white-1541-1jve3/' },
    { k: 'bruj', n: 'Brújula', cat: 'Viajes', id: 340282263, v: 1512008788, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.120, alto: 0.8475, asp: 0.5912, url: '/productos/brujula-3943-14yv6/', hueco: 'no' },
    { k: 'rued', n: 'Rueda zodiacal', cat: 'Brillos y cielo', id: 340281034, v: 1512005850, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.160, alto: 0.8444, asp: 0.7057, url: '/productos/rueda-zodiacal-3929-24vst/', hueco: 'no' },
    { k: 'jaz', n: 'Jazmín', cat: 'Disney', id: 168376007, v: 636619051, p: 102900, a: 102900, st: 1, tipo: 'd', ag: 0.161, alto: 1.1346, asp: 0.2593, url: '/productos/jazmin-1940/' },
    { k: 'moon', n: 'The Moon', cat: 'Brillos y cielo', id: 297821903, v: 1329356713, p: 110400, a: 110400, st: 1, tipo: 'd', ag: 0.175, alto: 0.9726, asp: 0.493, url: '/productos/the-moon-3695/', hueco: '0.458,0.175,0.025,0.09,-1' },
    { k: 'mick', n: 'Mickey Shine', cat: 'Disney', id: 321472178, v: 1424916310, p: 111800, a: 111800, st: 2, tipo: 'c', ag: 0.5047, alto: 0.4755, asp: 0.9711, url: '/productos/mickey-shine-2420-1c6la/' },
    { k: 'minn', n: 'Minnie moño rosa', cat: 'Disney', id: 321471199, v: 1424913170, p: 111800, a: 111800, st: 2, tipo: 'd', ag: 0.144, alto: 0.8482, asp: 0.5, url: '/productos/silueta-de-minnie-con-mono-rosa-shine-3819-1jl18/' },
    { k: 'bboy', n: 'Baby boy', cat: 'Amor y familia', id: 95668727, v: 364366708, p: 95200, a: 95200, st: 6, tipo: 'c', ag: 0.5, alto: 0.56, asp: 0.625, url: '/productos/baby-boy-490/', hueco: '0.123,0.486,0.087,0.128,1' },
    { k: 'bgir', n: 'Baby girl', cat: 'Amor y familia', id: 95668801, v: 364367095, p: 84600, a: 84600, st: 1, tipo: 'c', ag: 0.55, alto: 0.56, asp: 1.2151, url: '/productos/baby-girl-489/', hueco: 'no' },
    { k: 'luci', n: 'Luciérnaga', cat: 'Amor y familia', id: 173231618, v: 659482590, p: 100400, a: 100400, st: 2, tipo: 'd', ag: 0.17, alto: 1.05, asp: 0.7829, url: '/productos/luciernaga-especial-830/', hueco: 'no' },
    { k: 'huel', n: 'Huella crystal', cat: 'Amor y familia', id: 95731568, v: 364648179, p: 95200, a: 95200, st: 3, tipo: 'c', ag: 0.5, alto: 0.46, asp: 1.2926, url: '/productos/huella-crystal-494/', hueco: '0.171,0.5,0.1,0.2,1' },
    { k: 'magi', n: 'Magic', cat: 'Brillos y cielo', id: 95731697, v: 364649196, p: 57200, a: 95200, st: 0, tipo: 'd', ag: 0.247, alto: 0.92, asp: 0.8778, url: '/productos/magic-485/' },
    { k: 'pain', n: 'Painter', cat: 'Varios', id: 95734365, v: 364662907, p: 95200, a: 95200, st: 1, tipo: 'd', ag: 0.186, alto: 0.95, asp: 0.4184, url: '/productos/painter-471/' },
    { k: 'fmly', n: 'Family', cat: 'Amor y familia', id: 95733698, v: 364659118, p: 54700, a: 91100, st: 0, tipo: 'd', ag: 0.202, alto: 1.0, asp: 0.471, url: '/productos/family-475/' },
    { k: 'hcri', n: 'Huellita de cristal', cat: 'Amor y familia', id: 216878798, v: 949255173, p: 95200, a: 95200, st: 2, tipo: 'd', ag: 0.13, alto: 0.95, asp: 0.4459, url: '/productos/huellita-de-cristal-3544/' },
    { k: 'dama', n: 'Dama y el vagabundo', cat: 'Disney', id: 173447216, v: 660658754, p: 98000, a: 98000, st: 1, tipo: 'd', ag: 0.13, alto: 0.98, asp: 0.5126, url: '/productos/dama-y-el-vagabundo-1805/' },
    { k: 'frie', n: 'Friends', cat: 'Amor y familia', id: 117872332, v: 454629348, p: 98000, a: 98000, st: 2, tipo: 'd', ag: 0.13, alto: 0.95, asp: 0.6914, url: '/productos/friends-818/', hueco: 'no' },
    { k: 'mcol', n: 'Cadena de seguridad Mickey', cat: 'Disney', id: 209049854, v: 872951359, p: 98320, a: 122900, st: 0, tipo: 'd', ag: 0.15, alto: 1.15, asp: 0.7458, url: '/productos/mickey-colgando-2421/', hueco: 'no' },
    { k: 'pali', n: 'Palito silver', cat: 'Varios', id: 102391504, v: 392938162, p: 84600, a: 84600, st: 1, tipo: 'c', ag: 0.5, alto: 0.42, asp: 0.4857, url: '/productos/palito-silver-527/', hueco: 'no' },
    { k: 'mmce', n: 'Mickey y Minnie corazón', cat: 'Disney', id: 168376819, v: 636623875, p: 111800, a: 111800, st: 1, tipo: 'd', ag: 0.15, alto: 1.0, asp: 0.6816, url: '/productos/mickey-and-minnie-corazon-esmaltado-2203/' },
    { k: 'drea', n: 'Dreams', cat: 'Brillos y cielo', id: 209885408, v: 876363464, p: 97000, a: 97000, st: 0, tipo: 'c', ag: 0.36, alto: 0.62, asp: 0.8168, url: '/productos/dreams-2759/' },
    { k: 'rayi', n: 'Rayito yellow', cat: 'Brillos y cielo', id: 363820947, v: 1585895858, p: 68480, a: 85600, st: 0, tipo: 'd', ag: 0.12, alto: 0.78, asp: 0.251, url: '/productos/rayito-yellow-mini-3944-1dolf/' },
    { k: 'cesp', n: 'Corazón esmaltado pink', cat: 'Amor y familia', id: 363819461, v: 1585891532, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.1, alto: 0.86, asp: 0.7218, url: '/productos/corazon-esmaltado-pink-3922-1mast/', hueco: 'no' },
    { k: 'ruea', n: 'Around the world', cat: 'Viajes', id: 363806433, v: 1585861425, p: 102200, a: 102200, st: 1, tipo: 'c', ag: 0.35, alto: 0.47, asp: 0.9966, url: '/productos/ruedita-arround-the-world-3651-1ay9l/' },
    { k: 'vaqu', n: 'Vaquita de San Antonio', cat: 'Varios', id: 363782492, v: 1585793608, p: 78400, a: 98000, st: 0, tipo: 'd', ag: 0.13, alto: 0.9, asp: 0.4303, url: '/productos/vaquita-de-san-antonio-silver-roja-860-id6ht/' },
    { k: 'trav', n: 'Travel lover', cat: 'Viajes', me: 'oro', id: 363757082, v: 1585727691, p: 98000, a: 98000, st: 1, tipo: 'd', ag: 0.187, alto: 1.05, asp: 0.7387, url: '/productos/travel-lover-avion-maleta-planetario-gold-3941-w4i0b/', hueco: '0.505,0.187,0.062,0.11' },
    { k: 'demo', n: 'Demogorgon', cat: 'Varios', id: 363717127, v: 1585611844, p: 113200, a: 113200, st: 1, tipo: 'd', ag: 0.19, alto: 1.0, asp: 0.7064, url: '/productos/demogorgon-3891-1ru1x/', hueco: '0.565,0.19,0.012,0.08,-1' },
    { k: 'arbo', n: 'Árbol gold', cat: 'Amor y familia', id: 356631150, v: 1562404103, p: 84500, a: 84500, st: 3, tipo: 'd', ag: 0.208, alto: 0.62, asp: 0.474, url: '/productos/arbol-gold-con-circonios-3346-pqj1v/' },
    { k: 'cpin', n: 'Corazón pink mini', cat: 'Amor y familia', id: 356628942, v: 1562398413, p: 77200, a: 77200, st: 1, tipo: 'd', ag: 0.176, alto: 0.6, asp: 0.522, url: '/productos/corazon-pink-mini-ms35c/' },
    { k: 'bstr', n: 'Broche blue star', cat: 'Brillos y cielo', id: 356606983, v: 1562344639, p: 100300, a: 100300, st: 1, tipo: 'c', ag: 0.5, alto: 0.42, asp: 1.048, url: '/productos/broche-de-seguridad-blue-star-1003-1w4i1/' },
    { k: 'mmre', n: 'Mickey y Minnie reversible', cat: 'Disney', id: 356602760, v: 1562334034, p: 104700, a: 104700, st: 2, tipo: 'c', ag: 0.5, alto: 0.48, asp: 1.0041, url: '/productos/mickey-y-minnie-corazon-reversible-813-12cqg/' },
    { k: 'lmul', n: 'Love multicolor', cat: 'Amor y familia', id: 340281189, v: 1512006360, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.12, alto: 0.82, asp: 0.6208, url: '/productos/love-multicolor-big-3945-1f12q/', hueco: '0.433,0.12,0.037,0.085,1' },
    { k: 'efug', n: 'Estrella fugaz', cat: 'Brillos y cielo', id: 340279309, v: 1512000154, p: 68480, a: 85600, st: 0, tipo: 'd', ag: 0.17, alto: 0.65, asp: 0.5132, url: '/productos/estrella-fugaz-mini-3938-1bj8u/', hueco: '0.44,0.17,0.065,0.105,1' },
    { k: 'medi', n: 'Medalla infinito', cat: 'Amor y familia', id: 340278329, v: 1511996738, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.171, alto: 0.95, asp: 0.6452, url: '/productos/medalla-infinito-3930-smbru/' },
    { k: 'solr', n: 'Sol reluciente', cat: 'Brillos y cielo', id: 340273327, v: 1511982310, p: 77200, a: 77200, st: 1, tipo: 'd', ag: 0.185, alto: 0.62, asp: 0.5235, url: '/productos/sol-reluciente-mini-1550-1re64/', hueco: '0.42,0.185,0.075,0.115,1' },
    { k: 'timo', n: 'Timón y Pumba', cat: 'Disney', id: 338537447, v: 1504619480, p: 151800, a: 151800, st: 2, tipo: 'd', ag: 0.18, alto: 0.95, asp: 0.7443, url: '/productos/timon-y-pumba-3768-j56m9/', hueco: 'no' },
    { k: 'cmic', n: 'Mickey gold', cat: 'Disney', me: 'oro', id: 321469353, v: 1424907840, p: 103500, a: 103500, st: 4, tipo: 'd', ag: 0.18, alto: 0.8, asp: 0.5333, url: '/productos/contorno-mickey-gold-3698-1k42t/', hueco: '0.49,0.18,0.06,0.085,-1' },
    { k: 'clov', n: 'Love silver', cat: 'Amor y familia', id: 321458131, v: 1424874890, p: 105600, a: 105600, st: 1, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.1739, url: '/productos/contorno-love-silver-1820-uvgcy/', hueco: '0.15,0.47,0.05,0.15,1' },
    { k: 'ping', n: 'Pingüino', cat: 'Varios', id: 321062471, v: 1423019123, p: 98000, a: 98000, st: 1, tipo: 'c', ag: 0.52, alto: 0.62, asp: 0.6641, url: '/productos/pinguino-3823-7ju9l/' },
    { k: 'drca', n: 'Color dream catcher', cat: 'Brillos y cielo', id: 267390559, v: 1186454914, p: 88300, a: 88300, st: 1, tipo: 'd', ag: 0.1, alto: 1.1, asp: 0.4933, url: '/productos/color-dream-catcher-4741/', hueco: 'no' },
    { k: 'dgal', n: 'Dona galaxia', cat: 'Brillos y cielo', id: 173226541, v: 659450501, p: 116000, a: 116000, st: 2, tipo: 'c', ag: 0.5, alto: 0.48, asp: 0.8754, url: '/productos/dona-galaxia-845/' },
    { k: 'strs', n: 'Stars', cat: 'Brillos y cielo', id: 117879415, v: 454654101, p: 104800, a: 104800, st: 3, tipo: 'd', ag: 0.15, alto: 0.95, asp: 0.8319, url: '/productos/stars-850/' },
    { k: 'mins', n: 'Minnie Shine', cat: 'Disney', id: 209046788, v: 872939982, p: 111800, a: 111800, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8262, url: '/productos/minnie-shine-2419/' },
    { k: 'tral', n: 'Travel lover silver', cat: 'Viajes', id: 95730947, v: 364645512, p: 98000, a: 98000, st: 3, tipo: 'd', ag: 0.12, alto: 0.92, asp: 0.7311, url: '/productos/travel-lover-495/' },
    { k: 'micx', n: 'Mickey', cat: 'Disney', id: 139499681, v: 540775154, p: 98000, a: 98000, st: 5, tipo: 'c', ag: 0.4, alto: 0.62, asp: 0.7457, url: '/productos/mickey-1808/' },
    { k: 'gati', n: 'Gatitos', cat: 'Varios', id: 123687895, v: 482035681, p: 98000, a: 98000, st: 2, tipo: 'd', ag: 0.1, alto: 0.9, asp: 0.8598, url: '/productos/gatitos-817/' },
    { k: 'bell', n: 'Bella y Bestia', cat: 'Disney', id: 168375015, v: 636614299, p: 102900, a: 102900, st: 2, tipo: 'd', ag: 0.1, alto: 0.95, asp: 0.6742, url: '/productos/bella-y-bestia-1931/' },
    { k: 'brux', n: 'Brújula colgante', cat: 'Viajes', id: 133787820, v: 523371606, p: 95200, a: 95200, st: 3, tipo: 'd', ag: 0.1, alto: 1.1, asp: 0.4168, url: '/productos/brujula-1525/' },
    { k: 'minx', n: 'Minnie silver', cat: 'Disney', id: 209048659, v: 872945908, p: 111800, a: 111800, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.9035, url: '/productos/minnie-silver-2413/' },
    { k: 'arbg', n: 'Árbol galaxia', cat: 'Brillos y cielo', id: 117792950, v: 454265706, p: 100400, a: 100400, st: 3, tipo: 'd', ag: 0.1, alto: 0.95, asp: 0.792, url: '/productos/arbol-galaxia-1352/' },
    { k: 'magm', n: 'Magic Mickey', cat: 'Disney', id: 297822492, v: 1329361278, p: 102200, a: 102200, st: 1, tipo: 'c', ag: 0.47, alto: 0.62, asp: 0.8162, url: '/productos/magic-mickey-3646/' },
    { k: 'min2', n: 'Minnie', cat: 'Disney', id: 139499377, v: 540773973, p: 98000, a: 98000, st: 3, tipo: 'c', ag: 0.42, alto: 0.62, asp: 0.6851, url: '/productos/minnie-1807/' },
    { k: 'gala', n: 'Galaxia redondo', cat: 'Brillos y cielo', id: 117871721, v: 454626618, p: 95200, a: 95200, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.1429, url: '/productos/galaxia-redondo-1176/' },
    { k: 'arie', n: 'Ariel', cat: 'Disney', id: 213129583, v: 931080464, p: 111800, a: 111800, st: 1, tipo: 'c', ag: 0.33, alto: 0.62, asp: 0.7742, url: '/productos/ariel-2885/' },
    { k: 'prin', n: 'Princesa Jazmín', cat: 'Disney', id: 212806919, v: 929965013, p: 111800, a: 111800, st: 1, tipo: 'c', ag: 0.35, alto: 0.62, asp: 0.7493, url: '/productos/princesa-jazmin-2881-jwvqp/' },
    { k: 'cohe', n: 'Cohete espacial', cat: 'Varios', id: 216875162, v: 949235296, p: 104800, a: 104800, st: 3, tipo: 'd', ag: 0.1, alto: 1.05, asp: 0.4962, url: '/productos/cohete-espacial-2933/' },
    { k: 'mic2', n: 'Mickey silver', cat: 'Disney', id: 209048038, v: 872943840, p: 111800, a: 111800, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8602, url: '/productos/mickey-silver-2411/' },
    { k: 'lilo', n: 'Lilo y Stitch doble chapita', cat: 'Disney', id: 173452775, v: 660684535, p: 102900, a: 102900, st: 0, tipo: 'd', ag: 0.12, alto: 0.98, asp: 0.633, url: '/productos/lilo-y-stich-doble-chapita-1938/' },
    { k: 'blue', n: 'Blue star', cat: 'Brillos y cielo', id: 95734520, v: 364664056, p: 95200, a: 95200, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.9306, url: '/productos/blue-star-521/' },
    { k: 'cenx', n: 'Princesa Cenicienta', cat: 'Disney', id: 213133369, v: 931089378, p: 111800, a: 111800, st: 3, tipo: 'c', ag: 0.32, alto: 0.62, asp: 0.6629, url: '/productos/cenicienta-2882/' },
    { k: 'cade', n: 'Cadena de seguridad estrellita', cat: 'Brillos y cielo', id: 117873164, v: 454632468, p: 100400, a: 100400, st: 2, tipo: 'd', ag: 0.15, alto: 1.15, asp: 0.9004, hueco: 'no', url: '/productos/cadena-de-seguridad-estrellita-826/' },
    { k: 'olaf', n: 'Olaf', cat: 'Disney', id: 216882287, v: 949261412, p: 102600, a: 102600, st: 1, tipo: 'd', ag: 0.1, alto: 1.15, asp: 0.2455, url: '/productos/olaf-2948/' },
    { k: 'prit', n: 'Princesa Tiana', cat: 'Disney', id: 212807177, v: 929966100, p: 111800, a: 111800, st: 1, tipo: 'c', ag: 0.35, alto: 0.62, asp: 0.5879, url: '/productos/princesa-tiana-2883/' },
    { k: 'corr', n: 'Corazón rosa con alas silver', cat: 'Amor y familia', id: 200391803, v: 823531666, p: 105800, a: 105800, st: 3, tipo: 'd', ag: 0.1, alto: 0.95, asp: 0.8257, url: '/productos/corazon-rosa-con-alas-silver-2731/' },
    { k: 'avio', n: 'Avión y cielo', cat: 'Viajes', id: 173334492, v: 660101223, p: 95200, a: 95200, st: 3, tipo: 'd', ag: 0.1, alto: 0.94, asp: 0.7043, url: '/productos/avion-y-cielo-1539/' },
    { k: 'cari', n: 'Carita gatito', cat: 'Varios', id: 168282725, v: 636247764, p: 91100, a: 91100, st: 5, tipo: 'c', ag: 0.55, alto: 0.5, asp: 0.8787, url: '/productos/carita-gatito-1514/' },
    { k: 'micc', n: 'Mickey Crystal', cat: 'Disney', id: 332603010, v: 1479705353, p: 98000, a: 98000, st: 1, tipo: 'd', ag: 0.1, alto: 1.13, asp: 0.4694, url: '/productos/mikey-crystal-1hp3z/' },
    { k: 'floc', n: 'Flor de cristal con circonios', cat: 'Brillos y cielo', id: 321465387, v: 1424894710, p: 104800, a: 104800, st: 6, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.0795, url: '/productos/flor-de-cristal-con-circonios-3816-1ffse/' },
    { k: 'infi', n: 'Infinit pink', cat: 'Varios', id: 209883495, v: 876356480, p: 91100, a: 91100, st: 3, tipo: 'd', ag: 0.1, alto: 1.11, asp: 0.4875, url: '/productos/infinit-pink-512/' },
    { k: 'the', n: 'The Sun', cat: 'Brillos y cielo', id: 216915241, v: 949369127, p: 95000, a: 95000, st: 1, tipo: 'd', ag: 0.1, alto: 1.09, asp: 0.5091, url: '/productos/dije-the-sun-557/' },
    { k: 'gat2', n: 'Gatito ovillo de lana', cat: 'Varios', id: 138666264, v: 537936614, p: 95200, a: 95200, st: 3, tipo: 'c', ag: 0.45, alto: 0.62, asp: 0.531, url: '/productos/gatito-ovillo-de-lana-1511/' },
    { k: 'dog', n: 'Dog lover', cat: 'Varios', id: 95734756, v: 364665345, p: 84600, a: 84600, st: 3, tipo: 'd', ag: 0.1, alto: 1.0, asp: 0.5209, url: '/productos/dog-lover-929/' },
    { k: 'sol', n: 'Sol con circonios', cat: 'Brillos y cielo', id: 386370616, v: 1655547021, p: 95000, a: 95000, st: 1, tipo: 'd', ag: 0.1, alto: 1, asp: 0.5112, url: '/productos/sol-con-circonios-557-1fs62/' },
    { k: 'core', n: 'Corazón con estrellas', cat: 'Amor y familia', id: 386369808, v: 1655545220, p: 94000, a: 94000, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.1165, url: '/productos/corazon-con-estrellas-4194-10n6p/' },
    { k: 'cads', n: 'Cadena de seguridad cristales', cat: 'Brillos y cielo', id: 386369224, v: 1655543965, p: 117300, a: 117300, st: 3, tipo: 'd', ag: 0.15, alto: 1.15, asp: 0.6832, hueco: 'no', url: '/productos/cadena-de-seguridad-cristales-3690-1m63p/' },
    { k: 'bob', n: 'Bob Esponja', cat: 'Varios', id: 386368373, v: 1655542051, p: 98000, a: 98000, st: 0, tipo: 'c', ag: 0.42, alto: 0.62, asp: 0.8566, url: '/productos/bob-esponja-4185-1wjtj/' },
    { k: 'min1', n: 'Minnie 100 aniversario', cat: 'Disney', id: 386362545, v: 1655523234, p: 105000, a: 105000, st: 1, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.078, url: '/productos/minnie-100th-aniversary-4180-1j9nd/' },
    { k: 'arbv', n: 'Árbol de la vida rosa', cat: 'Amor y familia', id: 386362062, v: 1655521170, p: 99400, a: 99400, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.1768, url: '/productos/arbol-de-la-vida-con-circonios-rosas-3914-sfuh8/' },
    { k: 'spri', n: 'Springs', cat: 'Brillos y cielo', id: 385869489, v: 1654019215, p: 105000, a: 105000, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.9835, url: '/productos/springs-4187-9gpyp/' },
    { k: 'crys', n: 'Crystal shine', cat: 'Brillos y cielo', id: 385868402, v: 1654015775, p: 105000, a: 105000, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8387, url: '/productos/crystal-shine-4186-lizmz/' },
    { k: 'boli', n: 'Bolita primavera', cat: 'Brillos y cielo', id: 385867845, v: 1654014503, p: 98000, a: 98000, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.9588, url: '/productos/bolita-primavera-3300-1a2nn/' },
    { k: 'rata', n: 'Ratatouille', cat: 'Disney', id: 385848317, v: 1653961719, p: 98000, a: 98000, st: 0, tipo: 'd', ag: 0.1, alto: 1.05, asp: 0.3533, url: '/productos/ratatouille-4183-k9ig8/' },
    { k: 'bamb', n: 'Bambi navideño', cat: 'Disney', id: 386361526, v: 1655519095, p: 98000, a: 98000, st: 0, tipo: 'd', ag: 0.1, alto: 0.98, asp: 0.6341, url: '/productos/bambi-y-conejo-happy-christmas-4184-1w23g/' },
    { k: 'micn', n: 'Mickey navideño', cat: 'Disney', id: 386360728, v: 1655516504, p: 105000, a: 105000, st: 1, tipo: 'c', ag: 0.38, alto: 0.62, asp: 0.7156, url: '/productos/mickey-navideno-4178-1wmgz/' },
    { k: 'mina', n: 'Minnie navideña', cat: 'Disney', id: 386359999, v: 1655513799, p: 105000, a: 105000, st: 1, tipo: 'c', ag: 0.38, alto: 0.62, asp: 0.6763, url: '/productos/minnie-navidena-4179-olmr9/' },
    { k: 'star', n: 'Star Blue', cat: 'Brillos y cielo', id: 385869734, v: 1654020083, p: 105000, a: 105000, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.0275, url: '/productos/star-blue-4188-14lae/' },
    { k: 'momm', n: 'Mom Minnie', cat: 'Disney', id: 385869081, v: 1654017755, p: 104700, a: 104700, st: 1, tipo: 'c', ag: 0.5, alto: 0.45, asp: 1.6975, url: '/productos/mom-minnie-4083-aosy2/' },
    { k: 'past', n: 'Pasaporte “The world is yours”', cat: 'Viajes', id: 385851578, v: 1653968946, p: 98000, a: 98000, st: 3, tipo: 'd', ag: 0.1, alto: 1.1, asp: 0.4517, url: '/productos/pasaporte-the-word-is-yours-4191-1ovdp/' },
    { k: 'dado', n: 'Dado', cat: 'Varios', id: 385851013, v: 1653967488, p: 98000, a: 98000, st: 3, tipo: 'c', ag: 0.5, alto: 0.45, asp: 0.9697, url: '/productos/dado-4192-5n2tm/' },
    { k: 'olax', n: 'Olaf colgante', cat: 'Disney', id: 385849971, v: 1653965154, p: 105000, a: 105000, st: 1, tipo: 'd', ag: 0.1, alto: 1, asp: 0.7559, url: '/productos/olaf-colgante-4181-v9s4s/' },
    { k: 'wall', n: 'Wall-E', cat: 'Disney', id: 385849128, v: 1653963484, p: 98000, a: 98000, st: 0, tipo: 'd', ag: 0.12, alto: 1, asp: 0.8909, url: '/productos/walle-4182-1m3vx/' },
    { k: 'skat', n: 'Skater boy', cat: 'Varios', id: 385847032, v: 1653957904, p: 98000, a: 98000, st: 0, tipo: 'c', ag: 0.35, alto: 0.62, asp: 0.6787, url: '/productos/skater-boy-836-odlay/' },
    { k: 'girl', n: 'Nena con trenzas', cat: 'Varios', id: 385846656, v: 1653956544, p: 98000, a: 98000, st: 1, tipo: 'c', ag: 0.35, alto: 0.62, asp: 0.7192, url: '/productos/girl-trenzas-4126-zd3jg/' },
    { k: 'amst', n: 'Amstrong', cat: 'Varios', id: 117791990, v: 454261622, p: 109100, a: 109100, st: 3, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.3752, url: '/productos/amstrong-833/' },
    { k: 'blum', n: 'Blue moon', cat: 'Brillos y cielo', id: 117879899, v: 454655596, p: 109100, a: 109100, st: 2, tipo: 'd', ag: 0.17, alto: 0.97, asp: 0.6431, url: '/productos/blue-moon-834/' },
    { k: 'rule', n: 'Ruleta Mickey', cat: 'Disney', id: 173447945, v: 660662028, p: 98000, a: 98000, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.877, url: '/productos/ruleta-mouse-1817/' },
    { k: 'prir', n: 'Princesa Rapunzel', cat: 'Disney', id: 212807375, v: 929966698, p: 111800, a: 111800, st: 2, tipo: 'c', ag: 0.35, alto: 0.62, asp: 0.7373, url: '/productos/princesa-rapunzel/' },
    { k: 'minm', n: 'Minnie y Mickey kiss', cat: 'Disney', id: 200392024, v: 823533134, p: 111800, a: 111800, st: 1, tipo: 'd', ag: 0.17, alto: 1.1, asp: 0.4937, url: '/productos/minnie-y-mickey-kiss-22051/' },
    { k: 'flam', n: 'Flamenco pink mini', cat: 'Varios', id: 340273150, v: 1511981562, p: 77200, a: 77200, st: 1, tipo: 'd', ag: 0.17, alto: 1.14, asp: 0.4647, url: '/productos/flamenco-pink-1552-81p5n/' },
    { k: 'huec', n: 'Huellita de crystal', cat: 'Varios', id: 167962610, v: 634929899, p: 95200, a: 95200, st: 1, tipo: 'd', ag: 0.17, alto: 0.92, asp: 0.7368, url: '/productos/huellita-de-crystal-2193/' },
    { k: 'best', n: 'Best friend cat', cat: 'Varios', id: 123687578, v: 482031661, p: 91100, a: 91100, st: 2, tipo: 'd', ag: 0.17, alto: 1.0, asp: 0.6123, url: '/productos/best-friend-cat-539/' },
    { k: 'hech', n: 'Hechicero', cat: 'Varios', id: 297823624, v: 1329369675, p: 111800, a: 111800, st: 1, tipo: 'd', ag: 0.17, alto: 1.02, asp: 0.5779, url: '/productos/hechicero-3661/' },
    { k: 'reno', n: 'Reno de Papá Noel', cat: 'Varios', id: 387856688, v: 1659268837, p: 89700, a: 89700, st: 1, tipo: 'd', ag: 0.17, alto: 1.03, asp: 0.5672, url: '/productos/reno-de-papa-noel-3784-ga6b6/' },
    { k: 'mune', n: 'Muñeco de nieve', cat: 'Varios', id: 387840445, v: 1659217584, p: 89700, a: 89700, st: 1, tipo: 'c', ag: 0.6, alto: 0.6, asp: 0.5934, url: '/productos/muneco-de-nieve-3783-10c2j/' },
    { k: 'icec', n: 'Ice cream', cat: 'Varios', id: 387572591, v: 1658678212, p: 84000, a: 84000, st: 3, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.3429, url: '/productos/icecream-4051-1tjxd/' },
    { k: 'gali', n: 'Galaxia i love you', cat: 'Amor y familia', id: 387570885, v: 1658674231, p: 105600, a: 105600, st: 3, tipo: 'd', ag: 0.17, alto: 1.12, asp: 0.4783, url: '/productos/galaxia-i-love-you-2758-67cg4/' },
    { k: 'sant', n: 'Santa nocturno', cat: 'Varios', id: 387570254, v: 1658672881, p: 105000, a: 105000, st: 1, tipo: 'd', ag: 0.17, alto: 1.02, asp: 0.5863, url: '/productos/santa-nocturno-4190-1orne/' },
    { k: 'flob', n: 'Flor blue', cat: 'Varios', id: 387569781, v: 1658671134, p: 89500, a: 89500, st: 3, tipo: 'd', ag: 0.17, alto: 0.99, asp: 0.6202, url: '/productos/flor-blue-2678-omt35/' },
    { k: 'arbf', n: 'Árbol family', cat: 'Amor y familia', id: 387568780, v: 1658668152, p: 96600, a: 96600, st: 2, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.4037, url: '/productos/arbol-family-3551-34iq9/' },
    { k: 'fami', n: 'Family', cat: 'Amor y familia', id: 387568466, v: 1658667123, p: 111800, a: 111800, st: 3, tipo: 'd', ag: 0.12, alto: 0.95, asp: 0.8203, url: '/productos/family-2482-2h8pa/' },
    { k: 'dumb', n: 'Dumbo doble chapita', cat: 'Disney', id: 387567804, v: 1658665556, p: 103500, a: 103500, st: 1, tipo: 'd', ag: 0.17, alto: 0.98, asp: 0.6399, url: '/productos/dumbo-doble-chapita-4050-1g7li/' },
    { k: 'marg', n: 'Margarita celeste', cat: 'Varios', id: 387567410, v: 1658664687, p: 95000, a: 95000, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.0568, url: '/productos/margarita-celeste-4195-1v7io/' },
    { k: 'bros', n: 'Broche de seguridad blue', cat: 'Varios', id: 387565665, v: 1658661448, p: 105000, a: 105000, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8203, url: '/productos/broche-de-seguridad-blue-4189-454ft/' },
    { k: 'huep', n: 'Huellita paw', cat: 'Varios', id: 387564964, v: 1658659985, p: 102500, a: 102500, st: 3, tipo: 'd', ag: 0.12, alto: 0.95, asp: 1.1514, url: '/productos/huellita-paw-2942-18hkr/' },
    { k: 'stad', n: 'Star dark', cat: 'Brillos y cielo', id: 387564342, v: 1658658570, p: 103500, a: 103500, st: 3, tipo: 'd', ag: 0.17, alto: 1.12, asp: 0.4815, url: '/productos/star-dark-3549-10jkj/' },
    { k: 'bro2', n: 'Broche de seguridad stars', cat: 'Brillos y cielo', id: 387563175, v: 1658655667, p: 96900, a: 96900, st: 3, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8859, url: '/productos/broche-de-seguridad-stars-2757-7kcp4/' },
    { k: 'libe', n: 'Libélulas', cat: 'Varios', id: 387561876, v: 1658652423, p: 97800, a: 97800, st: 3, tipo: 'd', ag: 0.17, alto: 0.96, asp: 0.6711, url: '/productos/libelulas-4127-1izvq/' },
    { k: 'moml', n: 'Mom love', cat: 'Amor y familia', id: 387561190, v: 1658651112, p: 102400, a: 102400, st: 2, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.4245, url: '/productos/mom-love-4082-e5hhj/' },
    { k: 'noch', n: 'Noche rosada', cat: 'Varios', id: 387560157, v: 1658648732, p: 84000, a: 84000, st: 2, tipo: 'd', ag: 0.17, alto: 1.01, asp: 0.5943, url: '/productos/noche-rosada-4055-1k2hb/' },
    { k: 'coen', n: 'Corazones entrelazados', cat: 'Amor y familia', id: 387559509, v: 1658647678, p: 85600, a: 85600, st: 4, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.4088, url: '/productos/corazones-entrelazados-3919-1lrvn/' },
    { k: 'corm', n: 'Corazón con mini corazones', cat: 'Amor y familia', id: 387558712, v: 1658646090, p: 92000, a: 92000, st: 2, tipo: 'c', ag: 0.5, alto: 0.5, asp: 1.1796, url: '/productos/corazon-con-mini-corazones-1972-1731w/' },
    { k: 'corf', n: 'Corazón fucsia', cat: 'Amor y familia', id: 387558229, v: 1658644970, p: 105600, a: 105600, st: 3, tipo: 'c', ag: 0.5, alto: 0.45, asp: 1.2057, url: '/productos/corazon-fucsia-4084-ldsul/' },
    { k: 'medn', n: 'Media navideña', cat: 'Varios', id: 387557713, v: 1658643442, p: 89700, a: 89700, st: 1, tipo: 'd', ag: 0.17, alto: 1.15, asp: 0.4217, url: '/productos/media-navidena-3781-lvmpi/' },
    { k: 'brca', n: 'Broche y cadena de seguridad', cat: 'Varios', id: 387557124, v: 1658641841, p: 117300, a: 117300, st: 3, tipo: 'd', ag: 0.15, alto: 1.15, asp: 0.8278, hueco: 'no', url: '/productos/broche-y-cadena-de-seguridad-3690-vvt3d/' },
    { k: 'jeng', n: 'Casita de jengibre', cat: 'Varios', id: 387556460, v: 1658639825, p: 89700, a: 89700, st: 1, tipo: 'c', ag: 0.5, alto: 0.5, asp: 0.8438, url: '/productos/jengibre-house-3780-f1pxm/' },
    { k: 'subm', n: 'Submarino pink', cat: 'Varios', id: 387555481, v: 1658636936, p: 84000, a: 84000, st: 3, tipo: 'd', ag: 0.17, alto: 0.97, asp: 0.6545, url: '/productos/submarino-pink-4052-xeulk/' },
    { k: 'mini', n: 'Mini mariposa', cat: 'Varios', id: 387555157, v: 1658635934, p: 85600, a: 85600, st: 1, tipo: 'd', ag: 0.17, alto: 0.92, asp: 0.7394, url: '/productos/mini-mariposa-3920-y07wv/' },
    { k: 'moth', n: 'Mother and daughter', cat: 'Varios', id: 387554798, v: 1658634959, p: 117300, a: 117300, st: 1, tipo: 'd', ag: 0.12, alto: 0.95, asp: 0.7559, url: '/productos/mother-and-daughter-4087-1c37g/' },
    { k: 'love', n: 'Love holográfico', cat: 'Amor y familia', id: 387554298, v: 1658633655, p: 97800, a: 97800, st: 6, tipo: 'd', ag: 0.17, alto: 1.02, asp: 0.5787, url: '/productos/love-holografic-4086-pbqbk/' },
    { k: 'drec', n: 'Dream catcher heart', cat: 'Varios', id: 123688539, v: 482045448, p: 94000, a: 94000, st: 3, tipo: 'c', ag: 0.27, alto: 0.85, asp: 0.4707, url: '/productos/silver-lover-837/' },
    { k: 'stab', n: 'Star blue con brillos', cat: 'Brillos y cielo', id: 267386284, v: 1186426370, p: 103500, a: 103500, st: 3, tipo: 'd', ag: 0.17, alto: 1.12, asp: 0.4815, url: '/productos/star-blue-con-brillos-3549/' }
] %}

{# data-wa-evitar (2026-11-11): el cartel de WhatsApp de la tienda no se abre encima del armador (en compu tapaba el panel) #}
<section class="pnt-s pnt-a3" id="armar-pulsera" aria-labelledby="pnt-a3-t" data-wa-evitar>
    <div class="pnt-s-caja">
        {# Cabecera igual a la de "Mundo Disney" y "Los más elegidos" (pedido 2026-11-10): título en mayúsculas y una frase chica abajo.
           Va afuera del 3D (adentro se pisaba con la pulsera). #}
        <header class="pnt-a3-cab pnt-rv">
            <h2 class="pnt-s-titulo" id="pnt-a3-t">Armá tu pulsera</h2>
            <p class="pnt-a3-sub">Tu historia, charm a charm: elegí la pulsera y el talle, sumá charms y mirala armada antes de comprar.</p>
        </header>
        <div class="pnt-a3-host" data-pnt-a3 data-cuotas="100000:6" data-poster-de="hart|18 cm|pain,mick,stit" data-carrito="{{ store.cart_url ?: '/comprar/' }}" data-three="{{ 'panthera/three/three-0.187.0.module.js' | static_url }}" data-escena="{{ 'panthera/armar3d-escena.js' | static_url }}?v=20261207a" data-contornos="{{ 'panthera/arma/contornos.js' | static_url }}?v=20261213a">
            <template>
<link rel="stylesheet" href="{{ 'panthera/armar3d.css' | static_url }}?v=20261124c">
<ul hidden data-a3-bases>
{% for b in pnt_a3_bases %}<li data-k="{{ b.k }}" data-n="{{ b.n }}" data-id="{{ b.id }}" data-p="{{ b.p }}" data-a="{{ b.a }}" data-cierre="{{ b.cierre }}" data-cadena="{{ b.cadena|default('') }}" data-desc="{{ b.desc }}" data-rad="{{ b.rad }}" data-url="{{ b.url }}" data-img="{{ ('panthera/arma/bases/' ~ b.k ~ '.webp') | static_url }}" data-talles="{% for t in b.talles %}{{ t.t }}|{{ t.v }}|{{ t.st }}{% if not loop.last %};{% endif %}{% endfor %}"></li>
{% endfor %}</ul>
<ul hidden data-a3-charms>
{% for c in pnt_a3_charms %}<li data-k="{{ c.k }}" data-n="{{ c.n }}" data-cat="{{ c.cat }}" data-me="{{ c.me }}" data-id="{{ c.id }}" data-v="{{ c.v }}" data-p="{{ c.p }}" data-a="{{ c.a }}" data-st="{{ c.st }}" data-tipo="{{ c.tipo }}" data-ag="{{ c.ag }}" data-alto="{{ c.alto }}" data-asp="{{ c.asp }}" data-hueco="{{ c.hueco }}" data-url="{{ c.url }}" data-img="{{ ('panthera/arma/charms/' ~ c.k ~ '.webp') | static_url }}" data-hd="{{ ('panthera/arma/charms-hd/' ~ c.k ~ '.webp') | static_url }}" data-hdn="{{ ('panthera/arma/charms-hd/' ~ c.k ~ '-n.webp') | static_url }}"></li>
{% endfor %}</ul>
<div class="app">
  <section class="stage" id="stage" aria-label="Vista 3D de tu pulsera">
    <canvas id="c" aria-hidden="true"></canvas>
    <div class="cargando" id="cargando">
      <picture><source media="(max-width: 699px)" srcset="{{ 'panthera/arma/poster-m.webp' | static_url }}?v=20261207a"><img class="poster" src="{{ 'panthera/arma/poster.webp' | static_url }}?v=20261207a" alt="" decoding="async" loading="lazy"></picture>
      <i></i><p>Preparando tu pulsera…</p>
    </div>
    <p class="vacio" id="vacio" hidden>Tocá un charm (o arrastralo) para sumarlo</p>
    <div class="etiqueta" id="etiqueta" hidden></div>
    <div class="vitrina" id="vitrina" aria-live="polite"><img alt=""><div><b></b><span></span></div></div>
    <p class="medida" id="medida" aria-live="polite"></p>
    <div class="cuenta"><b id="cuenta">0</b><span id="cuenta-l">charms</span></div>
    <div class="st-pie"><p class="hint" id="hint"></p></div>
    <div class="total" aria-live="polite">
      <p class="t-cab" id="t-lbl"></p>
      <span class="p-linea"></span>
      <p class="p-lista" id="t-lista"></p>
      <p class="p-transf"><b id="t-tr"></b><span>Con transferencia</span></p>
      <p class="p-cuotas"><svg viewBox="0 0 20 14" aria-hidden="true"><rect x=".75" y=".75" width="18.5" height="12.5" rx="2.2" fill="none" stroke="currentColor" stroke-width="1.5"/><rect x="1" y="3.6" width="18" height="2.2" fill="currentColor"/></svg><span><span id="t-ncuotas">3</span> cuotas sin interés de <span id="t-cuota"></span></span></p>
      <button type="button" class="cta" id="cta"><span id="cta-t">Agregar al carrito</span><svg class="bolsa" viewBox="0 0 565 512" aria-hidden="true"><path d="M528.22,422.85l-37.53-230.4c-6.05-37.16-38.15-64.45-75.8-64.45h-4.65C410.24,57.31,352.93,0,282.24,0S154.24,57.31,154.24,128h-4.65c-37.65,0-69.75,27.29-75.8,64.45l-37.53,230.4c-7.61,46.73,28.46,89.15,75.8,89.15H452.42c47.34,0,83.42-42.42,75.8-89.15ZM282.24,51.2c42.42,0,76.8,34.38,76.8,76.8H205.44c0-42.42,34.38-76.8,76.8-76.8Zm170.18,409.6H112.05c-15.78,0-27.8-14.14-25.27-29.72l37.53-230.4c2.02-12.39,12.72-21.48,25.27-21.48h4.65v51.2h51.2v-51.2h153.6v51.2h51.2v-51.2h4.65c12.55,0,23.25,9.1,25.27,21.48l37.53,230.4c2.54,15.58-9.48,29.72-25.27,29.72Z"/></svg></button>
    </div>
    <div class="nogl" id="nogl" hidden><p>Tu navegador no muestra 3D. Igual podés elegir charms y ver el total.</p></div>
    <div class="lupa" id="lupa" hidden role="dialog" aria-labelledby="lupa-n">
      <button type="button" class="lupa-x" id="lupa-x" aria-label="Cerrar"><svg viewBox="0 0 24 24"><path d="M6 6l12 12M18 6L6 18"/></svg></button>
      <p class="lupa-t" id="lupa-t">De cerca</p>
      <p class="lupa-n" id="lupa-n"></p>
      <p class="lupa-d" id="lupa-d"></p>
      <div class="lupa-p" id="lupa-p"></div>
      <button type="button" class="lupa-sacar" id="lupa-sacar">Sacar de la pulsera</button>
    </div>
  </section>

  <section class="dock" aria-labelledby="dock-t">
    <div class="dock-cab">
      <div><h2 id="dock-t"><i class="dock-n" aria-hidden="true">3</i><span class="dock-tm">Elegí tus charms</span><span class="dock-td">Sumá tus charms</span></h2><p id="dock-s"></p></div>
      <div class="filtro" id="filtro">
        <button type="button" class="filtro-b" id="filtro-b" aria-haspopup="true" aria-expanded="false" aria-controls="chips"><svg viewBox="0 0 20 20" aria-hidden="true"><path d="M3 5h14M6 10h8M8.5 15h3"/></svg><span id="filtro-t">Filtrar</span></button>
        <div class="chips" id="chips" role="group" aria-label="Filtrar por tema" hidden></div>
      </div>
      <span class="desliza" id="desliza-ch" aria-hidden="true" hidden><span class="desliza-t">Deslizá<svg viewBox="0 0 24 24"><path d="M5 12h14M13 6l6 6-6 6"/></svg></span><span class="desliza-p"></span></span>{# (2026-11-15) celular: "Deslizá" en la fila de "Filtrar" (armar3d.js → desliza) #}
    </div>
    <div class="tira-caja">
      <button type="button" class="flecha izq" id="t-izq" aria-label="Charms anteriores"><svg viewBox="0 0 24 24"><path d="M15 5l-7 7 7 7"/></svg></button>
      <div class="tira" id="tira"></div>
      <button type="button" class="flecha der" id="t-der" aria-label="Más charms"><svg viewBox="0 0 24 24"><path d="M9 5l7 7-7 7"/></svg></button>
    </div>
  </section>

  <aside class="panel" aria-label="Tu pulsera">
    <section class="paso" id="paso1"><h3><i></i>La pulsera<span class="desliza" id="desliza-ba" aria-hidden="true" hidden><span class="desliza-t">Deslizá<svg viewBox="0 0 24 24"><path d="M5 12h14M13 6l6 6-6 6"/></svg></span><span class="desliza-p"></span></span></h3><div class="bases" id="bases"></div><p class="base-n" id="base-n" hidden></p><p class="base-d" id="base-d" hidden></p><p class="base-s" id="base-s" hidden></p></section>
    <section class="paso" id="paso2" hidden><h3><i></i>Tu talle</h3><div class="talles" id="talles"></div><p class="guia">Es el largo de la pulsera. Medí tu muñeca y sumale 2 cm (guía orientativa).</p></section>
    <section class="paso" id="paso3" hidden><h3><i></i>Tu combinación</h3><ol class="lista" id="lista"></ol><p class="orden" id="orden">De izquierda a derecha, como quedan en la pulsera.</p><p class="vacia" id="vacia">Todavía no sumaste charms: tocalos en la lista o arrastralos a la pulsera.</p></section>
    <div class="total-ranura" id="total-ranura"></div>
  </aside>
</div>
<div class="fantasma" id="fantasma" hidden><img alt=""></div>
<div class="toast" id="toast" role="status" aria-live="polite"><span id="toast-t"></span><button type="button" id="toast-b" hidden>Deshacer</button></div>
<div class="barra" id="barra"><div class="barra-p"><span class="p-lista">Ahora <b id="b-total"></b></span><span class="p-transf"><b id="b-tr"></b><span>Con transferencia</span></span></div><button type="button" class="cta" id="b-cta" aria-label="Agregar al carrito"><svg class="bolsa" viewBox="0 0 565 512" aria-hidden="true"><path d="M528.22,422.85l-37.53-230.4c-6.05-37.16-38.15-64.45-75.8-64.45h-4.65C410.24,57.31,352.93,0,282.24,0S154.24,57.31,154.24,128h-4.65c-37.65,0-69.75,27.29-75.8,64.45l-37.53,230.4c-7.61,46.73,28.46,89.15,75.8,89.15H452.42c47.34,0,83.42-42.42,75.8-89.15ZM282.24,51.2c42.42,0,76.8,34.38,76.8,76.8H205.44c0-42.42,34.38-76.8,76.8-76.8Zm170.18,409.6H112.05c-15.78,0-27.8-14.14-25.27-29.72l37.53-230.4c2.02-12.39,12.72-21.48,25.27-21.48h4.65v51.2h51.2v-51.2h153.6v51.2h51.2v-51.2h4.65c12.55,0,23.25,9.1,25.27,21.48l37.53,230.4c2.54,15.58-9.48,29.72-25.27,29.72Z"/></svg><span>Agregar</span></button></div>
            </template>
        </div>
    </div>
</section>
