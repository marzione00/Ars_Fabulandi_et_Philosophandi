// The sequences that the site examines. One line per asana: key, duration, options.
//   duration: 5 = breaths, 5m = minutes, i = one movement breathing in, e = one movement breathing out
//   options:  2 = both sides, d = right side, s = left side; the rest of the line after «;» is the note
import {pulita} from '../nucleo/sequenza.mjs';
import {RITMO, comeSequenza, durata, totale} from '../nucleo/tempi.mjs';
import {tr, traduci} from '../nucleo/lingua.mjs';

const riga = testo => {
  const [capo, nota = ''] = testo.split(';').map(x => x.trim());
  const [k, d, l = 'n'] = capo.split(/\s+/);
  if (d === 'i' || d === 'e') return {k, r: 1, u: 'v', f: d, l, n: nota};
  return {k, r: parseFloat(d), u: d.endsWith('m') ? 'm' : 'r', f: '', l, n: nota};
};
export const sezione = (t, n, testo, x = '') => ({t, n, x, a: testo.trim().split('\n').map(riga)});

export const SURYA_A = `tadasana 1
urdhva-vrksasana i
uttanasana e
ardha-uttanasana i
chaturanga-dandasana e
urdhva-mukha-svanasana i
adho-mukha-svanasana 5
ardha-uttanasana i
uttanasana e
urdhva-vrksasana i
tadasana e`;
const VINYASA = `chaturanga-dandasana e
urdhva-mukha-svanasana i`;
export const SURYA_B = `tadasana 1
utkatasana i
uttanasana e
ardha-uttanasana i
${VINYASA}
adho-mukha-svanasana e
virabhadrasana-i i d
${VINYASA}
adho-mukha-svanasana e
virabhadrasana-i i s
${VINYASA}
adho-mukha-svanasana 5
ardha-uttanasana i
uttanasana e
utkatasana i
tadasana e`;

export const IN_PIEDI = `padangusthasana 5
padahastasana 5
trikonasana 5 2
parivrtta-trikonasana 5 2
parsvakonasana 5 2
parivrtta-parsvakonasana 5 2
prasarita-padottanasana-a 5
prasarita-padottanasana-b 5
prasarita-padottanasana-c 5
prasarita-padottanasana-d 5
parsvottanasana 5 2
utthita-hasta-padangusthasana 5 2
utthita-parsvasahita 5 2
ardha-baddha-padmottanasana 5 2
utkatasana 5
virabhadrasana-i 5 2
virabhadrasana-ii 5 2`;
export const PRIMA = `dandasana 5
paschimottanasana 15; Cinque respiri per ciascuna delle tre prese: alluci, bordi dei piedi, polso oltre le piante.
purvottanasana 5
ardha-baddha-padma-paschimottanasana 5 2
trianga-mukhaikapada-paschimottanasana 5 2
janu-sirsasana 5 2
janu-sirsasana-b 5 2
janu-sirsasana-c 5 2
marichyasana-a 5 2
marichyasana-b 5 2
marichyasana-c 5 2
marichyasana-d 5 2
navasana 25; Cinque ripetizioni di cinque respiri, con un sollevamento a gambe incrociate fra l’una e l’altra.
bhujapidasana 5
kurmasana 5
supta-kurmasana 5
garbha-pindasana 5; Nove rotolamenti sulla schiena, seguiti dal passaggio in Kukkuṭāsana.
kukkutasana 5
baddha-konasana 10
upavistha-konasana 5
urdhva-upavistha-konasana 5
supta-konasana 5
supta-padangusthasana 5 2
supta-parsvasahita 5 2
ubhaya-padangusthasana 5
urdhva-mukha-paschimottanasana 5
setu-bandhasana 5`;
const SECONDA = `pasasana 5 2
krounchasana 5 2
shalabhasana 10; Cinque respiri con le braccia lungo i fianchi, cinque con le mani a terra accanto alla vita.
bhekasana 5
dhanurasana 5
parsva-dhanurasana 5 2
dhanurasana 5
ustrasana 5
laghu-vajrasana 5
kapotasana 10; Cinque respiri con le mani ai piedi, cinque con le braccia distese.
supta-vajrasana 5; Nella serie si esegue dal loto, con la presa degli alluci.
bakasana 10; Forma A dalla posizione accosciata, forma B con un balzo.
bharadvajasana 5 2
ardha-matsyendrasana 5 2
eka-pada-sirsasana 5 2
dwi-pada-sirsasana 5
yoganidrasana 5
tittibhasana 5
tittibhasana-b 10; Forma B in piedi, poi forma C camminando con le mani legate.
pincha-mayurasana 5
karandavasana 5
mayurasana 5
nakrasana 5
vatayanasana 5 2
parighasana 5 2
gomukhasana 10 2
sirsasana-ii 5; Prima delle sette verticali sulla testa: Mukta Hasta Śīrṣāsana A.
mukta-hasta-sirsasana 10; Forme B e C.
baddha-hasta-sirsasana 20; Forme A, B, C e D.`;
export const ARCHI = () => sezione('Archi', 3, 'urdhva-dhanurasana 5');
export const INVERSIONI = () =>
  sezione(
    'Inversioni',
    1,
    `paschimottanasana 10
sarvangasana 15
halasana 8
karnapidasana 8
urdhva-padmasana 8
pindasana 8
matsyasana 8
uttana-padasana 8
sirsasana 15
urdhva-dandasana 5
balasana 5`,
  );
export const LOTO = () =>
  sezione(
    'Loto e riposo',
    1,
    `yoga-mudrasana 10
padmasana 10
tolasana 10
savasana 5m`,
  );
export const PASSAGGIO =
  'Fra un lato e l’altro e fra una posizione e la successiva si inserisce il vinyāsa: Caturaṅga Daṇḍāsana, Ūrdhva Mukha Śvānāsana, Adho Mukha Śvānāsana.';
const MEZZO_GIRO = (primo, secondo, luna = '') => `pranamasana 1
hasta-uttanasana i
padahastasana e
ashwa-sanchalanasana i ${primo}
${luna && `${luna} ${primo}; Nella Scuola di Bihar questa forma si chiama Ardha Candrāsana.\n`}adho-mukha-svanasana e; Nella Scuola di Bihar: Parvatāsana.
ashtanga-namaskara e; Il respiro rimane sospeso a polmoni vuoti. Nelle forme semplificate la respirazione rimane libera.
bhujangasana i
adho-mukha-svanasana e
ashwa-sanchalanasana i ${secondo}
${luna && `${luna} ${secondo}\n`}padahastasana e
hasta-uttanasana i
pranamasana e`;

export const GRUPPI = traduci(['Saluti', 'Serie dell’Ashtanga', 'Costruzioni per lo studio', 'Dai testi']);
export const TEMI = traduci({
  saluti: 'saluti',
  piedi: 'posizioni in piedi',
  flessioni: 'flessioni',
  estensioni: 'estensioni',
  torsioni: 'torsioni',
  anche: 'anche',
  braccia: 'appoggi sulle braccia',
  inversioni: 'inversioni',
  riposo: 'riposo',
  respiro: 'respiro',
  testi: 'dai testi',
});
/** The groups are places in GRUPPI, the themes keys of TEMI, the levels keys of LIVELLI.
 * @type {import('../tipi').Blocco[]} */
export const BLOCCHI = traduci([
  {
    id: 'surya-a',
    temi: ['saluti'],
    gruppo: 0,
    titolo: 'Sūrya Namaskāra A',
    figura: 'surya-namaskara',
    uso: 'Nove vinyāsa.',
    testo:
      'Nel primo saluto al sole dell’Ashtanga a ogni inspirazione e a ogni espirazione corrisponde un movimento, con la sola eccezione di Adho Mukha Śvānāsana, che è tenuta cinque respiri.',
    sezioni: [sezione('Sūrya Namaskāra A', 5, SURYA_A)],
  },
  {
    id: 'surya-b',
    temi: ['saluti'],
    gruppo: 0,
    titolo: 'Sūrya Namaskāra B',
    figura: 'virabhadrasana-i',
    uso: 'Diciassette vinyāsa.',
    testo: 'Il secondo saluto, con Utkaṭāsana e Vīrabhadrāsana I a destra e a sinistra.',
    sezioni: [sezione('Sūrya Namaskāra B', 3, SURYA_B)],
  },
  {
    id: 'bihar',
    temi: ['saluti'],
    gruppo: 0,
    titolo: 'Saluto al sole in dodici passi',
    figura: 'ashtanga-namaskara',
    uso: 'La forma della Scuola di Bihar.',
    testo:
      'Le gambe sono portate indietro una per volta e la discesa prevede otto appoggi a terra, cosicché due mezzi giri, uno per lato, formano un giro completo.',
    sezioni: [
      sezione('Primo mezzo giro', 3, MEZZO_GIRO('d', 's')),
      sezione('Secondo mezzo giro', 3, MEZZO_GIRO('s', 'd')),
    ],
  },
  {
    id: 'luna',
    temi: ['saluti'],
    gruppo: 0,
    titolo: 'Candra Namaskāra',
    figura: 'chandra-namaskara',
    uso: 'Il saluto alla luna in quattordici posizioni.',
    testo:
      'Derivato dal saluto in dodici passi, se ne distingue in quanto dopo ciascun affondo le braccia si sollevano ad arco.',
    sezioni: [
      sezione('Primo mezzo giro', 2, MEZZO_GIRO('d', 's', 'anjaneyasana 1')),
      sezione('Secondo mezzo giro', 2, MEZZO_GIRO('s', 'd', 'anjaneyasana 1')),
    ],
  },
  {
    id: 'in-piedi',
    temi: ['piedi'],
    gruppo: 1,
    titolo: 'Posizioni in piedi',
    figura: 'trikonasana',
    uso: 'La sequenza fondamentale dell’Ashtanga.',
    testo: 'Da Pādāṅguṣṭhāsana a Vīrabhadrāsana II, nell’ordine della prima serie.',
    sezioni: [sezione('Posizioni in piedi', 1, IN_PIEDI)],
  },
  {
    id: 'serie-1',
    temi: ['piedi', 'flessioni', 'torsioni', 'inversioni'],
    gruppo: 1,
    titolo: 'Prima serie completa',
    figura: 'marichyasana-c',
    uso: 'Yoga Cikitsā, dall’apertura al riposo.',
    testo:
      'La serie comprende i saluti, le posizioni in piedi, le posizioni sedute e la chiusura; la durata indicata esclude i vinyāsa di passaggio, che la prolungano sensibilmente.',
    sezioni: [
      sezione('Sūrya Namaskāra A', 5, SURYA_A),
      sezione('Sūrya Namaskāra B', 3, SURYA_B),
      sezione('Posizioni in piedi', 1, IN_PIEDI),
      sezione('Prima serie', 1, PRIMA, PASSAGGIO),
      ARCHI(),
      INVERSIONI(),
      LOTO(),
    ],
  },
  {
    id: 'serie-2',
    temi: ['estensioni', 'torsioni', 'braccia', 'inversioni'],
    gruppo: 1,
    titolo: 'Serie intermedia',
    figura: 'kapotasana',
    uso: 'Nāḍī Śodhana, limitatamente al nucleo centrale.',
    testo:
      'Nell’insegnamento della scuola segue i saluti e le posizioni in piedi e precede la chiusura. È omessa Supta Ūrdhva Pāda Vajrāsana, che nella serie è collocata fra Gomukhāsana e le verticali.',
    sezioni: [sezione('Serie intermedia', 1, SECONDA, PASSAGGIO)],
  },
  {
    id: 'chiusura',
    temi: ['inversioni'],
    gruppo: 1,
    titolo: 'Sequenza di chiusura',
    figura: 'sarvangasana',
    uso: 'Archi, inversioni e riposo.',
    testo: 'Da Ūrdhva Dhanurāsana a Śavāsana, con la candela e la verticale sulla testa.',
    sezioni: [ARCHI(), INVERSIONI(), LOTO()],
  },
  {
    id: 'breve',
    temi: ['piedi', 'flessioni', 'inversioni'],
    gruppo: 2,
    titolo: 'Sequenza abbreviata',
    figura: 'padmasana',
    uso: 'Un modello ridotto, dall’apertura al riposo.',
    testo:
      'Riproduce in forma abbreviata la successione di saluti, posizioni in piedi, posizioni sedute, inversione e riposo, della quale consente di esaminare la struttura.',
    sezioni: [
      sezione('Apertura', 1, 'sukhasana 10'),
      sezione('Sūrya Namaskāra A', 3, SURYA_A),
      sezione(
        'In piedi',
        1,
        `trikonasana 5 2
parsvakonasana 5 2
prasarita-padottanasana-a 5
parsvottanasana 5 2
vrksasana 5 2`,
      ),
      sezione(
        'A terra',
        1,
        `dandasana 5
paschimottanasana 10
purvottanasana 5
janu-sirsasana 5 2
marichyasana-c 5 2
navasana 5
baddha-konasana 10`,
      ),
      sezione(
        'Chiusura',
        1,
        `setu-bandha-sarvangasana 5
sarvangasana 15
halasana 8
matsyasana 5
padmasana 10
savasana 5m`,
      ),
    ],
  },
  {
    id: 'dolce',
    temi: ['riposo'],
    gruppo: 2,
    titolo: 'Sequenza a terra',
    figura: 'viparita-karani',
    uso: 'Oscillazioni della schiena, poi posizioni tenute a lungo.',
    testo:
      'Costruita per esaminare il passaggio da una fase di movimento alternato a una di quiete, con il baricentro in prossimità del suolo.',
    sezioni: [
      sezione('Apertura', 1, 'supta-baddha-konasana 3m'),
      sezione(
        'Mobilità della schiena',
        8,
        `bitilasana i
marjaryasana e`,
      ),
      sezione(
        'A terra',
        1,
        `parsva-balasana 8 2
balasana 10
salamba-bhujangasana 10
adho-mukha-kapotasana 10 2
paschimottanasana 15`,
      ),
      sezione(
        'Chiusura',
        1,
        `apanasana 10
supta-matsyendrasana 10 2
viparita-karani 5m
savasana 8m`,
      ),
    ],
  },
  {
    id: 'mattino',
    temi: ['piedi', 'saluti'],
    gruppo: 2,
    titolo: 'Salita e discesa',
    figura: 'virabhadrasana-ii',
    uso: 'Dai quattro appoggi all’equilibrio su una gamba, poi al suolo.',
    testo: 'Costruita per esaminare un profilo dell’altezza del baricentro che raggiunge il massimo in Vṛkṣāsana.',
    sezioni: [
      sezione(
        'Mobilità',
        5,
        `bitilasana i
marjaryasana e`,
      ),
      sezione('Sūrya Namaskāra A', 3, SURYA_A),
      sezione(
        'In piedi',
        1,
        `virabhadrasana-ii 5 2
parsvakonasana 5 2
trikonasana 5 2
prasarita-padottanasana-a 5
vrksasana 8 2`,
      ),
      sezione(
        'A terra',
        1,
        `setu-bandha-sarvangasana 8
supta-matsyendrasana 8 2
savasana 4m`,
      ),
    ],
  },
  {
    id: 'schiena',
    temi: ['estensioni'],
    gruppo: 2,
    titolo: 'Aperture della schiena',
    figura: 'natarajasana',
    uso: 'Dal cobra a Naṭarājāsana.',
    testo: 'Una successione di estensioni della schiena, conclusa da una flessione.',
    sezioni: [
      sezione(
        'Aperture della schiena',
        1,
        `bhujangasana 5
urdhva-mukha-svanasana 5
adho-mukha-svanasana 5
anjaneyasana 5 2
setu-bandha-sarvangasana 5
ustrasana 5
urdhva-dhanurasana 5
eka-pada-rajakapotasana 5 2
natarajasana 5 2
balasana 10`,
      ),
    ],
  },
  {
    id: 'anche',
    temi: ['anche'],
    gruppo: 2,
    titolo: 'Verso il loto',
    figura: 'agnistambhasana',
    uso: 'Rotazione delle anche.',
    testo: 'Una successione di posizioni accomunate dalla rotazione dell’anca, che culmina in Padmāsana.',
    sezioni: [
      sezione(
        'Verso il loto',
        1,
        `malasana 8
skandasana 5 2
utthan-pristhasana 8 2
adho-mukha-kapotasana 10 2
baddha-konasana 10
hindolasana 5 2
agnistambhasana 8 2
gomukhasana 5 2
ardha-padmasana 10 2
padmasana 10
dandasana 5
savasana 5m`,
      ),
    ],
  },
  {
    id: 'torsioni',
    temi: ['torsioni'],
    gruppo: 2,
    titolo: 'Torsioni',
    figura: 'ardha-matsyendrasana',
    uso: 'In piedi, in posizione seduta e supina.',
    testo:
      'Torsioni in piedi, sedute e supine, ripetute sui due lati, accanto alle posizioni che secondo le schede le preparano.',
    sezioni: [
      sezione(
        'Torsioni',
        1,
        `anjaneyasana 5 2
parivrtta-anjaneyasana 5 2
trikonasana 5 2
parivrtta-trikonasana 5 2
prasarita-padottanasana-a 5
virasana 5
bharadvajasana 5 2
marichyasana-c 5 2
ardha-matsyendrasana 5 2
paschimottanasana 10
supta-matsyendrasana 10 2
savasana 5m`,
      ),
    ],
  },
  {
    id: 'braccia',
    temi: ['braccia'],
    gruppo: 2,
    titolo: 'Appoggi sulle braccia',
    figura: 'bakasana',
    uso: 'Dalla tavola alla gru e agli equilibri asimmetrici.',
    testo: 'Sei equilibri sulle mani, preceduti da posizioni che caricano gradualmente polsi e spalle.',
    sezioni: [
      sezione(
        'Preparazione',
        1,
        `bharmanasana 5
phalakasana 5
makara-adho-mukha-svanasana 5
adho-mukha-svanasana 5
malasana 8
vasisthasana 5 2`,
      ),
      sezione(
        'Equilibri',
        1,
        `kakasana 5
bakasana 5
parsva-bakasana 5 2
bhujapidasana 5
eka-hasta-bhujasana 5 2
astavakrasana 5 2`,
      ),
      sezione(
        'Ritorno',
        1,
        `purvottanasana 5
balasana 10`,
      ),
    ],
  },
  {
    id: 'respiro',
    temi: ['respiro', 'riposo'],
    gruppo: 2,
    titolo: 'Respiro e raccoglimento',
    figura: 'dhyana',
    uso: 'Posizioni sedute e tecniche del respiro.',
    testo: 'Quattro tecniche prive di ritenzioni, alle quali segue Śavāsana.',
    sezioni: [
      sezione(
        'Respiro e raccoglimento',
        1,
        `sukhasana 10
ujjayi 5m
nadi-shodhana 6m
bhramari 10
dhyana 10m
savasana 5m`,
      ),
    ],
  },
  {
    id: 'hatha',
    temi: ['testi'],
    gruppo: 3,
    titolo: 'Le āsana della Haṭhapradīpikā',
    figura: 'mayurasana',
    uso: 'Quattordici posizioni del primo capitolo.',
    testo:
      'L’ordine segue quello del testo, composto nel XV secolo, che descrive quindici posizioni, delle quali è omessa Uttāna Kūrmāsana, e prescinde pertanto dai criteri con cui si compone una pratica. Le figure rappresentano le forme moderne, che in alcuni casi, come Vīrāsana, Kūrmāsana e Dhanurāsana, differiscono da quelle descritte.',
    sezioni: [
      sezione(
        'Haṭhapradīpikā, capitolo I',
        1,
        `svastikasana 5
gomukhasana 5 2
virasana 5
kurmasana 5
kukkutasana 5
dhanurasana 5
ardha-matsyendrasana 5 2
paschimottanasana 5
mayurasana 5
savasana 3m
siddhasana 10
padmasana 10
simhasana 5
bhadrasana 5`,
      ),
    ],
  },
]);

export const blocco = id => BLOCCHI.find(b => b.id === id);
export const chiavi = b => b.sezioni.flatMap(s => s.a.map(a => a.k));
export const misura = b => tr`${chiavi(b).length} passaggi, ${durata(totale(comeSequenza(b.sezioni)))}`;
/** A copy that can be changed freely. */
export const sequenzaDa = b => pulita({titolo: b.titolo, ritmo: RITMO, sezioni: structuredClone(b.sezioni)});
