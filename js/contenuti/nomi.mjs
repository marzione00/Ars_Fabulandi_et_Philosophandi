// Names and forms that parted from each other: which figure an ancient source calls with a given name.
//   antico  the name, as the source writes it
//   senso   what it means, for the names that no card explains
//   forma   the asana that has the form
//   fonte   the source, with the abbreviations of SIGLE
//   oggi    the asana that bears the name today, if it is another one
//   affine  the form agrees in the main traits only
import {traduci} from '../nucleo/lingua.mjs';
import {asana} from '../nucleo/repertorio.mjs';

export const NOMI_ANTICHI = traduci([
  {antico: 'Kāyotsarga', senso: 'abbandono del corpo', forma: 'tadasana', fonte: 'YŚ 4.133'},
  {antico: 'Gajāsana', senso: 'elefante', forma: 'adho-mukha-svanasana', fonte: 'HAP 25, ŚT'},
  {antico: 'Pādukāsana', senso: 'sandali', forma: 'padahastasana', fonte: 'HAP 67, ŚT', affine: true},
  {
    antico: 'Dhruvāsana',
    senso: 'stella polare',
    forma: 'utthita-hasta-padangusthasana',
    fonte: 'HAP 89, ŚT',
    affine: true,
  },
  {antico: 'Kāñcyāsana', senso: 'cintura', forma: 'malasana', fonte: 'ŚT', affine: true},
  {antico: 'Bhadrāsana', senso: 'propizio', forma: 'baddha-konasana', fonte: 'YŚ 4.130, HYP, GhS'},
  {antico: 'Vetālāsana', senso: 'vetāla, spirito dei cadaveri', forma: 'baddha-padmasana', fonte: 'YŚ 4.127'},
  {antico: 'Guptāsana', senso: 'segreto', forma: 'siddhasana', fonte: 'HYP 1.37'},
  {antico: 'Yonyāsana', senso: 'grembo', forma: 'mulabandhasana', fonte: 'ŚT'},
  {
    antico: 'Kāmadahanāsana',
    senso: 'colui che arse il dio dell’amore',
    forma: 'mulabandhasana',
    fonte: 'HR 3.49',
    affine: true,
  },
  {
    antico: 'Uttāna Kūrmāsana',
    senso: 'tartaruga rovesciata',
    forma: 'garbha-pindasana',
    fonte: 'HYP 1.24, HAP 19, ŚT',
    affine: true,
  },
  {antico: 'Ardha Paścimottānāsana', senso: 'mezzo allungamento posteriore', forma: 'janu-sirsasana', fonte: 'ŚT'},
  {antico: 'Ekapādaka', senso: 'un solo piede', forma: 'eka-pada-sirsasana', fonte: 'HR 3.64'},
  {antico: 'Phaṇīndrāsana', senso: 'signore dei serpenti', forma: 'dwi-pada-sirsasana', fonte: 'HR 3.65', affine: true},
  {antico: 'Araṇya Caṭakāsana', senso: 'passero di foresta', forma: 'dwi-pada-sirsasana', fonte: 'ŚT', affine: true},
  {antico: 'Aṅkuśāsana', senso: 'pungolo per elefanti', forma: 'bhairavasana', fonte: 'HAP 5, ŚT'},
  {antico: 'Kandukāsana', senso: 'palla', forma: 'ananda-balasana', fonte: 'HAP 18, ŚT', affine: true},
  {antico: 'Saraṭāsana', senso: 'lucertola', forma: 'bhujangasana', fonte: 'HAP 23'},
  {antico: 'Sarpāsana', senso: 'serpente', forma: 'bhujangasana', fonte: 'ŚT'},
  {antico: 'Paryaṅkāsana', senso: 'giaciglio', forma: 'urdhva-dhanurasana', fonte: 'HAP 16, ŚT'},
  {antico: 'Kāmapīṭhāsana', senso: 'seggio dell’amore', forma: 'setu-bandha-sarvangasana', fonte: 'ŚT'},
  {
    antico: 'Viparītanṛtya',
    senso: 'danza rovesciata',
    forma: 'adho-mukha-vrksasana',
    fonte: 'HAP 43, ŚT',
    affine: true,
  },
  {
    antico: 'Duryodhanāsana',
    senso: 'Duryodhana, principe dei Kaurava',
    forma: 'sirsasana',
    fonte: 'YŚ 4.133',
  },
  {antico: 'Kapālāsana', senso: 'cranio', forma: 'sirsasana', fonte: 'ŚT'},
  {antico: 'Narakāsana', senso: 'mondo infernale', forma: 'sarvangasana', fonte: 'HAP 14, ŚT', affine: true},
  {antico: 'Lāṅgalāsana', senso: 'aratro', forma: 'halasana', fonte: 'HAP 15, ŚT'},
  {antico: 'Luṭhanāsana', senso: 'rotolamento', forma: 'halasana', fonte: 'HAP 22', affine: true},
  // The names that another asana bears today.
  {antico: 'Mālāsana', oggi: 'malasana', forma: 'tittibhasana', fonte: 'HAP 57, ŚT'},
  {antico: 'Trivikramāsana', oggi: 'trivikramasana', forma: 'durvasasana', fonte: 'HAP 81, ŚT'},
  {antico: 'Dhanurāsana', oggi: 'dhanurasana', forma: 'akarna-dhanurasana', fonte: 'HYP 1.25, ŚT'},
  {antico: 'Anantāsana', oggi: 'anantasana', forma: 'bhairavasana', fonte: 'HAP 4, ŚT', affine: true},
  {antico: 'Vajrāsana', oggi: 'vajrasana', forma: 'baddha-padmasana', fonte: 'YŚ 4.127'},
  {antico: 'Vajrāsana', oggi: 'vajrasana', forma: 'siddhasana', fonte: 'HYP 1.37, ŚT'},
  {antico: 'Vīrāsana', oggi: 'virasana', forma: 'ardha-padmasana', fonte: 'V, VS 1.72'},
  {antico: 'Vīrāsana', oggi: 'virasana', forma: 'padmasana', fonte: 'YŚ 4.126, ŚT'},
  {antico: 'Padmāsana', oggi: 'padmasana', forma: 'baddha-padmasana', fonte: 'VS 1.71, HYP 1.44, ŚT'},
  {antico: 'Muktāsana', oggi: 'muktasana', forma: 'siddhasana', fonte: 'HYP 1.37'},
  {antico: 'Gorakṣāsana', oggi: 'gorakshasana', forma: 'bhadrasana', fonte: 'HYP 1.53–54'},
  {antico: 'Utkaṭāsana', oggi: 'utkatasana', forma: 'malasana', fonte: 'YŚ 4.132, ŚT', affine: true},
  {antico: 'Ardha Candrāsana', oggi: 'ardha-chandrasana', forma: 'vrksasana', fonte: 'ŚT', affine: true},
  {antico: 'Kapotāsana', oggi: 'kapotasana', forma: 'anuvittasana', fonte: 'HAP 77, ŚT', affine: true},
  {antico: 'Naukāsana', oggi: 'naukasana', forma: 'navasana', fonte: 'HAP 11, ŚT', affine: true},
  {antico: 'Uttāna Pādāsana', oggi: 'uttana-padasana', forma: 'samakonasana', fonte: 'ŚT', affine: true},
  {antico: 'Matsyāsana', oggi: 'matsyasana', forma: 'chaturanga-dandasana', fonte: 'HAP 24, ŚT', affine: true},
]);

/** The names whose ancient form has no figure in the repertoire: k is the asana that bears the name today. */
export const FORME_PERDUTE = traduci([
  {
    k: 'kurmasana',
    fonte: 'VS 1.80',
    descrizione: 'Seduta con le caviglie incrociate sotto il bacino, a contrasto del perineo.',
  },
  {
    k: 'garudasana',
    fonte: 'GhS 2.37',
    descrizione: 'Seduta con gambe e cosce premute al suolo e le mani sulle ginocchia.',
  },
  {
    k: 'gorakshasana',
    fonte: 'GhS 2.24–25',
    descrizione: 'Seduta con i piedi rivolti in alto fra ginocchia e cosce e i malleoli coperti dalle mani.',
  },
  {
    k: 'garbha-pindasana',
    fonte: 'BH 4.7',
    descrizione: 'Seduta sui piedi sovrapposti, con il capo fra le ginocchia e le mani sulle orecchie.',
  },
  {k: 'bharadvajasana', fonte: 'HAP 36, ŚT', descrizione: 'Equilibrio sulle mani con le gambe nel loto.'},
  {k: 'hamsasana', fonte: 'HAP 58, ŚT', descrizione: 'Dalla posizione del gallo le cosce salgono fino alle spalle.'},
  {
    k: 'pasasana',
    fonte: 'HAP 61, ŚT',
    descrizione: 'Accosciata nella quale le braccia, dietro la schiena, legano le cosce alle caviglie.',
  },
  {k: 'ustrasana', fonte: 'HAP 91, ŚT', descrizione: 'In punta di piedi, con le braccia levate.'},
  {k: 'krounchasana', fonte: 'HAP 103, ŚT', descrizione: 'Salita lungo due corde con un peso trattenuto fra i denti.'},
  {
    k: 'parighasana',
    fonte: 'HAP 2, ŚT',
    descrizione: 'Supini a gambe tese, con le mani dietro il collo e il respiro trattenuto.',
  },
  {
    k: 'uttanasana',
    fonte: 'ŚT',
    descrizione: 'Supini, ginocchia raccolte e braccia attorno al collo, con un movimento di dondolio.',
  },
]);

/** The same figure under another name. */
export const sinonimi = () => NOMI_ANTICHI.filter(x => !x.oggi);
/** The same name for other figures: [[the asana that bears it today, its ancient forms]]. */
export const omonimi = () => {
  const v = new Map();
  for (const x of NOMI_ANTICHI) if (x.oggi) v.set(x.oggi, [...(v.get(x.oggi) ?? []), x]);
  return [...v];
};

/** The relation between names and forms: every pair collected here, and the present name of every form that occurs in it. */
export function relazione() {
  const coppie = NOMI_ANTICHI.map(({antico, forma}) => ({nome: antico, forma, antica: true}));
  for (const k of new Set(NOMI_ANTICHI.flatMap(x => [x.forma, x.oggi]).filter(Boolean))) {
    coppie.push({nome: asana(k).n, forma: k, antica: false});
  }
  return coppie;
}
/** The connected components of the relation, from the largest: [{nomi, forme, coppie}]. */
export function componenti(coppie = relazione()) {
  const insiemi = [];
  for (const c of coppie) {
    const toccati = insiemi.filter(i => i.nomi.has(c.nome) || i.forme.has(c.forma));
    const unione = {nomi: new Set([c.nome]), forme: new Set([c.forma]), coppie: [c]};
    for (const i of toccati) {
      i.nomi.forEach(x => unione.nomi.add(x));
      i.forme.forEach(x => unione.forme.add(x));
      unione.coppie.push(...i.coppie);
      insiemi.splice(insiemi.indexOf(i), 1);
    }
    insiemi.push(unione);
  }
  const peso = i => i.nomi.size + i.forme.size;
  return insiemi.sort((a, b) => peso(b) - peso(a));
}
