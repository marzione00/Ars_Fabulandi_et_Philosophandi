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
// Two stretches of the intermediate series, examined also on their own.
const ESTENSIONI = `shalabhasana 10; Cinque respiri con le braccia lungo i fianchi, cinque con le mani a terra accanto alla vita.
bhekasana 5
dhanurasana 5
parsva-dhanurasana 5 2
dhanurasana 5
ustrasana 5
laghu-vajrasana 5
kapotasana 10; Cinque respiri con le mani ai piedi, cinque con le braccia distese.
supta-vajrasana 5; Nella serie si esegue dal loto, con la presa degli alluci.`;
const APPOGGI = `tittibhasana 5
tittibhasana-b 10; Forma B in piedi, poi forma C camminando con le mani legate.
pincha-mayurasana 5
karandavasana 5
mayurasana 5
nakrasana 5`;
const SECONDA = `pasasana 5 2
krounchasana 5 2
${ESTENSIONI}
bakasana 10; Forma A dalla posizione accosciata, forma B con un balzo.
bharadvajasana 5 2
ardha-matsyendrasana 5 2
eka-pada-sirsasana 5 2
dwi-pada-sirsasana 5
yoganidrasana 5
${APPOGGI}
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

export const GRUPPI = traduci(['Saluti', 'Serie dell’Ashtanga', 'Dai testi']);
export const TEMI = traduci({
  saluti: 'saluti',
  piedi: 'posizioni in piedi',
  flessioni: 'flessioni',
  estensioni: 'estensioni',
  torsioni: 'torsioni',
  braccia: 'appoggi sulle braccia',
  inversioni: 'inversioni',
  riposo: 'riposo',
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
    id: 'sedute',
    temi: ['flessioni', 'torsioni'],
    gruppo: 1,
    titolo: 'Prima serie, posizioni sedute',
    figura: 'janu-sirsasana',
    uso: 'Da Daṇḍāsana a Setu Bandhāsana.',
    testo:
      'La parte della prima serie compresa fra le posizioni in piedi e la chiusura, nella quale le flessioni in avanti si alternano alle torsioni di Marīcyāsana e alle posizioni con le gambe divaricate.',
    sezioni: [sezione('Prima serie', 1, PRIMA, PASSAGGIO)],
  },
  {
    id: 'estensioni',
    temi: ['estensioni'],
    gruppo: 1,
    titolo: 'Serie intermedia, estensioni',
    figura: 'ustrasana',
    uso: 'Da Śalabhāsana a Supta Vajrāsana.',
    testo:
      'Le estensioni della schiena della serie intermedia, nell’ordine in cui la scuola le insegna: prima in posizione prona, poi sulle ginocchia.',
    sezioni: [sezione('Estensioni', 1, ESTENSIONI, PASSAGGIO)],
  },
  {
    id: 'appoggi',
    temi: ['braccia', 'inversioni'],
    gruppo: 1,
    titolo: 'Serie intermedia, appoggi sulle braccia',
    figura: 'pincha-mayurasana',
    uso: 'Da Ṭiṭṭibhāsana a Nakrāsana.',
    testo:
      'La parte della serie intermedia affidata alle mani e agli avambracci, della quale fa parte anche Ṭiṭṭibhāsana B, eseguita in piedi.',
    sezioni: [sezione('Appoggi sulle braccia', 1, APPOGGI, PASSAGGIO)],
  },
  {
    id: 'chiusura',
    temi: ['inversioni', 'riposo'],
    gruppo: 1,
    titolo: 'Sequenza di chiusura',
    figura: 'sarvangasana',
    uso: 'Archi, inversioni e riposo.',
    testo: 'Da Ūrdhva Dhanurāsana a Śavāsana, con la candela e la verticale sulla testa.',
    sezioni: [ARCHI(), INVERSIONI(), LOTO()],
  },
  {
    id: 'hatha',
    temi: ['testi'],
    gruppo: 2,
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
