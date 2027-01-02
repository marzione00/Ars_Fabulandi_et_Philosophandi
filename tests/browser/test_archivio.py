import json
import re
import subprocess
import sys
from pathlib import Path
import pytest
from playwright.sync_api import expect

ROOT = Path(__file__).resolve().parents[2]


@pytest.mark.parametrize('lang', ['', 'en/'])
def test_soglia(nuova_visita, lang):
    """The pages about yoga open after the declaration, which lasts for the visit even if the browser cannot keep it."""
    v = nuova_visita(accettate=False)
    p = v.p
    p.add_init_script("Object.defineProperty(window,'localStorage',{get(){throw Error('disabled')}})")
    p.goto(v.sito + lang + '#sequenza=legacy')
    expect(p.locator('.choices a[href="#india"]')).to_be_visible()
    assert p.url.endswith('#home')
    p.locator('.choices a[href="#india"]').click()
    p.locator('main a[href="#repertorio"]').click()
    expect(p.locator('#soglia h1')).to_be_focused()
    expect(p.locator('#menu [aria-current]')).to_have_text('India')
    expect(p.get_by_role('searchbox')).to_have_count(0)
    p.locator('#soglia summary').click()
    expect(p.locator('#testo-avvertenze h2')).to_have_count(10)
    expect(p.locator('#testo-avvertenze p').first).to_be_visible()
    p.locator('#soglia summary').click()
    submit = p.locator('#modulo-soglia button')
    expect(submit).to_be_disabled()
    declarations = p.get_by_role('checkbox')
    expect(declarations).to_have_count(2)
    declarations.first.check()
    expect(submit).to_be_disabled()
    declarations.last.check()
    expect(submit).to_be_enabled()
    declarations.first.uncheck()
    expect(submit).to_be_disabled()
    declarations.first.check()
    submit.click()
    expect(p.locator('main h1')).to_be_focused()
    expect(p.get_by_role('searchbox')).to_be_visible()
    expect(p.locator('#soglia')).to_have_count(0)
    p.locator('.gallery a').first.click()
    expect(p.locator('#soglia')).to_have_count(0)
    assert p.url.split('#')[1].startswith('asana-')
    p.locator('#theme').click()
    expect(p.locator('html')).to_have_attribute('data-theme', 'chiaro')


def test_pagine_libere(nuova_visita):
    """Myths, tales and philosophy ask for nothing; yoga does, at any address, and lets the reader go back."""
    v = nuova_visita(accettate=False)
    libere = 'home india grecia confronti dialoghi miti mappa mappa-siva mito-kicaka filosofia-fumo fonti avvertenze'
    for id in libere.split():
        p = v.vai(id)
        p.wait_for_selector(f"body[data-pronto='{id}']")
        expect(p.locator('#soglia')).to_have_count(0)
    chiuse = 'repertorio forze asana-garudasana lezione-storia lezione-filosofia lezione-nomi lezione-cronologia'
    for id in (chiuse + ' lezione-nomi-antichi dialogo-nomi').split():
        p = v.vai(id)
        p.wait_for_selector(f"body[data-pronto='{id}']")
        expect(p.locator('main > *')).to_have_count(1)
        expect(p.locator('#soglia')).to_be_visible()
    p.locator('#modulo-soglia a[href="#home"]').click()
    expect(p.locator('.choices')).to_have_count(3)


@pytest.mark.parametrize('lang', ['', 'en/'])
def test_versione_avvertenze(nuova_visita, lang):
    v = nuova_visita(accettate=False, viewport={'width': 320, 'height': 810})
    p = v.p
    p.goto(v.sito + lang + '#forze')
    p.evaluate("""localStorage.setItem('ars-fabulandi-avvertenze', JSON.stringify({versione: '2026-12-29-ars'}))""")
    p.reload()
    expect(p.locator('#soglia')).to_be_visible()
    p.locator('#soglia summary').click()
    expect(p.locator('#testo-avvertenze h2')).to_have_count(10)
    assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
    testo = p.locator('#testo-avvertenze').inner_text().strip()
    for box in p.get_by_role('checkbox').all():
        box.check()
    p.locator('#modulo-soglia button').click()
    expect(p.locator('#soglia')).to_have_count(0)
    p.reload()
    expect(p.locator('main h1')).to_be_visible()
    expect(p.locator('#soglia')).to_have_count(0)
    p.goto(v.sito + lang + '#avvertenze')
    p.wait_for_selector("body[data-pronto='avvertenze']")
    assert p.locator('main').inner_text().strip().endswith(testo)


def test_indirizzi_e_lingua(visita):
    p = visita.vai('compositore')
    assert p.url.endswith('#home')
    p.locator('.choices a[href="#india"]').click()
    expect(p.locator('#menu [aria-current]')).to_have_text('India')
    p.locator('main a[href="#repertorio"]').click()
    p.get_by_role('searchbox').fill('garudasana')
    expect(p.locator('.gallery li')).to_have_count(1)
    p.locator('.gallery a').click()
    expect(p.locator('main h1')).to_be_focused()
    p.locator('#lingua').click()
    expect(p.locator('main h1')).to_have_text('Garuḍāsana')
    assert p.url.endswith('/en/#asana-garudasana')
    expect(p.locator('main')).to_contain_text('History of the name')
    p.locator('main button').click()
    expect(p.locator('#mito')).to_be_focused()
    p.evaluate("document.getElementById('salta').focus()")
    p.keyboard.press('Enter')
    expect(p.locator('main')).to_be_focused()
    assert p.url.endswith('#asana-garudasana')


def test_filtri(visita):
    p = visita.vai('repertorio')
    rows = p.locator('.gallery li')
    expect(rows).to_have_count(222)
    p.locator('select').first.select_option('miti')
    expect(rows).to_have_count(54)
    p.locator('select').first.select_option('forze')
    expect(rows).to_have_count(30)
    p.get_by_role('searchbox').fill('<img src=x>')
    expect(rows).to_have_count(0)
    expect(p.locator('main img')).to_have_count(0)


@pytest.mark.parametrize(('lang', 'width'), [('', 320), ('en/', 320), ('', 1280), ('en/', 1280)])
def test_tutte_le_pagine(nuova_visita, lang, width):
    v = nuova_visita(viewport={'width': width, 'height': 810})
    p = v.p
    p.goto(v.sito + lang)
    p.wait_for_selector('body[data-pronto]')
    p.evaluate('document.fonts.ready')
    ids = [
        'home',
        'confronti',
        'india',
        'grecia',
        'dialoghi',
        *[
            'dialogo-' + k
            for k in ('panini', 'metrica', 'nomi', 'guna', 'memoria', 'maya', 'condizioni', 'yuga', 'siva')
        ],
        'lezione-mitologia',
        'lezione-filosofia',
        'lezione-cronologia',
        'lezione-nomi',
        'lezione-storia',
        'lezione-nomi-antichi',
        'repertorio',
        'fonti',
        'forze',
        'crediti',
        'avvertenze',
        'miti',
        'mappa',
    ]
    sorgente = {
        k: (ROOT / f'js/contenuti/racconti/{k}.mjs').read_text(encoding='utf8')
        for k in ('indice', 'cicli', 'personaggi')
    }
    ids += ['mito-' + k for k in re.findall(r"^    id: '([^']+)'", sorgente['indice'], re.M)]
    ids += ['mappa-' + f.stem for f in (ROOT / 'js/mappa').glob('*.mjs')]
    ids += ['filosofia-' + f.stem for f in (ROOT / 'js/filosofia').glob('*.mjs')]
    ids += ['miti-' + k for k in re.findall(r"^    id: '([^']+)'", sorgente['cicli'], re.M)]
    ids += ['personaggio-' + k for k in re.findall(r'^  (\w+): \{', sorgente['personaggi'], re.M)]
    assert len(ids) > 90
    ids += ['asana-' + a['k'] for a in json.loads((ROOT / 'dati/repertorio.json').read_text(encoding='utf8'))['asana']]
    errors = p.evaluate(
        r"""async ids=>{
    const errors=[];
    for(const id of ids){
       if(location.hash!=='#'+id)await new Promise(r=>{addEventListener('hashchange',r,{once:true});location.hash=id});
       for(let i=0;i<200&&document.body.dataset.pronto!==id;i++)await new Promise(r=>setTimeout(r,10));
       const q=document.querySelector('main');
       q.querySelectorAll('details').forEach(e=>e.open=true);
       if(document.body.dataset.pronto!==id||!document.getElementById('guasto').hidden||document.documentElement.scrollWidth>innerWidth||!q.innerText||/undefined|\[object Object\]/.test(q.innerText))errors.push(id);
       if(q.querySelector('canvas,video,iframe,[download],input:not([type=search]),svg path'))errors.push(id);
       for(const a of q.querySelectorAll('a[href^="#"]')) if(!ids.includes(a.hash.slice(1)))errors.push(a.hash);
    }
    return errors}""",
        ids,
    )
    assert not errors


def test_forze_non_disponibili(visita):
    p = visita.p
    p.route('**/forze.json', lambda r: r.fulfill(status=200, body='{}', content_type='application/json'))
    visita.vai('asana-sirsasana')
    expect(p.locator('main')).to_contain_text('Dati numerici non disponibili')
    p.locator('#menu a[href="#india"]').click()
    p.locator('main a[href="#lezione-filosofia"]').click()
    expect(p.locator('main')).to_contain_text('Patañjali')


def test_dizionario_e_recupero(visita):
    p = visita.p
    p.route('**/sito.json', lambda r: r.fulfill(status=200, body='{', content_type='application/json'), times=1)
    p.goto(visita.sito + 'en/')
    expect(p.locator('#riprova')).to_be_visible()
    p.locator('#riprova').click()
    expect(p.locator('main h1')).to_be_visible()


def test_pubblicazione(tmp_path):
    out = tmp_path / 'site'
    old = out / 'v' / 'obsolete'
    old.mkdir(parents=True)
    (old / 'old.txt').write_text('legacy')
    (out / 'index.html').write_text('legacy')
    version = subprocess.check_output([sys.executable, str(ROOT / 'tools/pubblica.py'), str(out)], text=True).strip()
    assert list((out / 'v').iterdir()) == [out / version]
    assets = out / version
    assert {x.name for x in (assets / 'dati').iterdir()} == {'forze.json', 'repertorio.json', 'schede.json'}
    assert not (out / 'latex').exists()
    for path in ('js/compositore', 'js/idee', 'js/stampa', 'lingue/en/idee'):
        assert not any((assets / path).glob('**/*.*'))
    for lang in ('', 'en'):
        assert version + '/js/avvio.mjs' in (out / lang / 'index.html').read_text(encoding='utf8')


def test_dialoghi(visita):
    p = visita.vai('india')
    p.locator('main a[href="#dialoghi"]').click()
    expect(p.locator('.dialogue-list a')).to_have_count(9)
    expect(p.locator('main a')).to_have_count(9)
    p.locator('a[href="#dialogo-metrica"]').click()
    expect(p.locator('main h1')).to_be_focused()
    expect(p.locator('blockquote')).to_have_attribute('lang', 'sa-Latn')
    expect(p.locator('main > p')).to_contain_text(['Il secondo conteggio produce numeri oggi detti di Fibonacci.'])
    rows = p.locator('.counts tbody tr').evaluate_all('rows=>rows.map(r=>Array.from(r.cells,c=>Number(c.textContent)))')

    def count(n):
        return 1 if n < 2 else count(n - 1) + count(n - 2)

    assert rows == [[n, 2**n, count(n)] for n in range(1, 6)]
    p.locator('#lingua').click()
    expect(p.locator('.passage')).to_contain_text('Two heavy syllables')
    expect(p.locator('main > p')).to_contain_text(['The second count yields numbers now known as Fibonacci numbers.'])
    assert p.url.endswith('/en/#dialogo-metrica')
    expect(p.locator('#menu [aria-current]')).to_have_text('Comparisons')
    p.locator('main a[href="#dialoghi"]').first.click()
    p.locator('a[href="#dialogo-condizioni"]').click()
    expect(p.locator('blockquote')).to_have_attribute('lang', 'pi-Latn')
    expect(p.locator('main')).to_contain_text('Pāli source')
    expect(p.locator('main nav.related a')).to_have_text('The clay and the pot')
    p.locator('#lingua').click()
    expect(p.locator('main h1')).to_have_text('Origine dipendente e grafi causali')
    expect(p.locator('main')).to_contain_text('Fonte in pāli')


def test_filosofia(nuova_visita):
    """An essay opens without the disclaimer, leads to the one on yoga through it, and has the same page in English."""
    p = nuova_visita(accettate=False).vai('india')
    saggi = p.locator('main a[href^="#filosofia-"]')
    expect(saggi).to_have_count(12)
    p.locator('main a[href="#filosofia-spettatore"]').click()
    expect(p.locator('main h1')).to_have_text('Lo spettatore e la danzatrice')
    expect(p.locator('#menu [aria-current]')).to_have_text('India')
    expect(p.locator('main .readings a')).to_have_count(4)
    p.locator('#lingua').click()
    expect(p.locator('main h1')).to_have_text('The spectator and the dancer')
    expect(p.locator('main')).to_contain_text('The lame man and the blind man')
    p.locator('main nav.turn a').last.click()
    expect(p.locator('main h1')).to_have_text('The clay and the pot')
    p.locator('main a[href="#filosofia-essere"]').first.click()
    expect(p.locator('main nav.turn a')).to_have_count(1)
    p.go_back()
    p.go_back()
    p.locator('main .readings a[href="#lezione-filosofia"]').click()
    expect(p.locator('#soglia')).to_be_visible()


def test_racconti(visita):
    p = visita.vai('home')
    p.locator('#menu a[href="#miti"]').click()
    expect(p.locator('#menu [aria-current]')).to_have_text('Racconti')
    cicli = p.locator('.cycles details')
    voci = p.locator('.cycles .dialogue-list a')
    tutti = voci.count()
    assert cicli.count() >= 11 and tutti >= 128
    expect(p.locator('.cycles details[open]')).to_have_count(0)
    # The search reaches a character of few stories; the menus narrow the list and open the cycles.
    p.get_by_role('searchbox').fill('sandhya')
    expect(voci.locator('strong')).to_have_text(['Il Crepuscolo diviene Arundhatī', 'Brahmā maledice Śiva e Kāma'])
    p.get_by_role('searchbox').fill('')
    p.get_by_label('Personaggio').select_option('kama')
    expect(voci).to_have_count(7)
    expect(p.locator('.cycles details:not([open])')).to_have_count(0)
    p.get_by_label('Personaggio').select_option('')
    p.get_by_label('Tradizione').select_option('grecia')
    expect(voci).to_have_count(7)
    p.get_by_label('Tradizione').select_option('')
    p.get_by_label('Ciclo').select_option('siva')
    voci.filter(has_text='La morte di Satī').click()
    expect(p.locator('main h1')).to_have_text('La morte di Satī')
    expect(p.locator('main h1')).to_be_focused()
    expect(p.locator('.turn a')).to_have_count(2)
    p.locator('.cast a', has_text='Durvāsas').click()
    expect(p.locator('main h1')).to_have_text('Durvāsas')
    expect(p.locator('main .dialogue-list a')).to_have_count(4)
    # From the lexicon to the story and back, then in the other language.
    visita.vai('asana-garudasana')
    p.locator('main a[href="#mito-garuda"]').click()
    expect(p.locator('.gallery a[href="#asana-garudasana"]')).to_have_count(1)
    visita.vai('mito-sthanu')
    p.locator('#lingua').click()
    expect(p.locator('main')).to_contain_text('He held his own power within himself')
    assert p.url.endswith('/en/#mito-sthanu')


def test_tavole(visita):
    """A tale in chapters, its plates in the colours of both themes, and the old address of a tale it has taken in."""
    p = visita.vai('mito-nahusa')
    expect(p.locator('main h1')).to_have_text('Il patto con il serpente')
    titoli = p.locator('main h2[tabindex]')
    tavole = p.locator('main .figure')
    assert titoli.count() == p.locator('.chapters button').count() >= 15
    assert tavole.count() >= 4
    # Far from the reader a plate has its place on the page and no drawing yet.
    expect(tavole.last.locator('use')).to_have_count(0)
    p.locator('main summary').first.click()
    p.locator('.chapters button', has_text='Lo Sbadiglio').click()
    expect(titoli.filter(has_text='Lo Sbadiglio')).to_be_focused()
    vicina = tavole.filter(has_text='Lo Sbadiglio')
    expect(vicina.locator('use')).to_have_count(1)
    p.wait_for_function(
        "() => [...document.querySelectorAll('.figure use')].some(u => u.getBBox().width > 300 && u.getBBox().height > 300)"
    )
    tinte = "() => ['p3', 'e5', 'c5'].map(k => getComputedStyle(document.documentElement).getPropertyValue('--f-' + k))"
    scure = p.evaluate(tinte)
    p.locator('#theme').click()
    assert all(a and b and a != b for a, b in zip(scure, p.evaluate(tinte), strict=True))


def test_tradizioni(visita):
    """Each tradition has its symbol. Those without texts are announced, in the menu too, and have no link."""
    p = visita.vai('home')
    righe = p.locator('.choices li')
    expect(righe).to_have_count(7)
    assert p.locator('.choices use').evaluate_all('u=>u.every(x=>x.getBBox().width>20)')
    annunciate = p.locator('.choices li.soon')
    expect(annunciate.locator('a')).to_have_count(0)
    assert annunciate.count() == p.locator('#menu .soon').count()
    p.locator('.choices a[href="#grecia"]').click()
    expect(p.locator('main h1')).to_be_focused()
    p.locator('main a[href="#mito-er"]').click()
    expect(p.locator('main')).to_contain_text('Odisseo')
    expect(p.locator('#menu [aria-current]')).to_have_text('Grecia e Roma')


def test_mappa(visita):
    """The map opens on its chapters, searches through all of them and leads to the tales told at length."""
    p = visita.vai('india')
    p.locator('main a[href="#mappa"]').click()
    expect(p.locator('#menu [aria-current]')).to_have_text('India')
    expect(p.locator('main .readings a')).to_have_count(16)
    p.locator('main input[type=search]').fill('agastya vatapi')
    trovata = p.locator('main details', has_text='Ilvala').first
    expect(trovata).to_have_attribute('open', '')
    expect(trovata.locator('.sources')).to_contain_text('Mahābhārata 3.')
    p.locator('main input[type=search]').fill('')
    expect(p.locator('main .readings a')).to_have_count(16)
    p.locator('main select').select_option('C')
    expect(p.locator('main [role=status]')).to_contain_text('Voci trovate')
    p.locator('main h2 a').first.click()
    p.get_by_role('button', name='Aprire tutte le voci').click()
    expect(p.locator('main details:not([open])')).to_have_count(0)
    p.locator('main details a[href^="#mito-"]').first.click()
    expect(p.locator('main h2', has_text='Passi e fonti')).to_be_visible()


def test_racconto_non_raggiungibile(visita):
    p = visita.vai('miti')
    p.route('**/racconti/siva.mjs', lambda r: r.abort())
    p.locator('.cycles summary').nth(4).click()
    p.locator('a[href="#mito-sthanu"]').first.click()
    expect(p.locator('#guasto')).to_be_visible()
    visita.errori.clear()
