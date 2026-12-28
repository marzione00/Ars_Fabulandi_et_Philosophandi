"""The pages to read: entry, repertoire, cards, readings, ideas, sequences, lessons."""

import re

IMPRONTA = """() => {
  const c = document.getElementById('saluto');
  const d = c.getContext('2d').getImageData(0, 0, c.width, c.height).data;
  let s = 0;
  for (let i = 3; i < d.length; i += 97) s = (s * 31 + d[i]) >>> 0;
  return s;
}"""
GUASTI = re.compile(r'NaN|undefined|Infinity|\[object|\[\[')


def indirizzi(p, elenco):
    return p.eval_on_selector_all(f'{elenco} a', 'v => v.map(a => a.getAttribute("href").slice(1))')


def test_apertura(visita):
    p = visita.vai('home', 300)
    visita.foto('home', full_page=True)
    prima = p.evaluate(IMPRONTA)
    p.wait_for_timeout(400)
    assert p.evaluate(IMPRONTA) != prima, 'la figura si muove'
    p.click('#ferma-saluto')
    ferma = p.evaluate(IMPRONTA)
    p.wait_for_timeout(300)
    assert p.evaluate(IMPRONTA) == ferma, 'la figura si ferma'
    p.locator('#spartito .touch').nth(6).click()
    p.wait_for_timeout(100)
    assert p.inner_text('#posa') == 'Adho Mukha Śvānāsana'
    assert p.evaluate(IMPRONTA) != ferma
    for i in range(5):
        p.locator('#lenti button').nth(i).click()
        p.wait_for_timeout(100)
        assert p.locator('#spartito svg').count() >= 1
        visita.foto(f'lente_{i}')
    assert p.locator('#porte li').count() == 4
    assert p.locator('#idee-casa li').count() == 4
    # The entry page proposes no sequence to perform.
    assert p.locator('#home').get_by_text('Tempo a disposizione').count() == 0


def test_repertorio(visita):
    p = visita.vai('repertorio')
    figure = p.locator('#famiglie .gallery li')
    assert figure.count() == 222
    p.select_option('#r-serie', '2')
    p.select_option('#r-evita', 'i')
    assert 0 < figure.count() < 30
    p.select_option('#r-serie', '')
    p.select_option('#r-evita', '')
    p.fill('#r-cerca', 'warrior')
    assert figure.count() >= 4


def test_ogni_scheda(visita):
    p = visita.vai('repertorio')
    schede = indirizzi(p, '#famiglie .gallery')
    pronta = 'h => document.querySelector("#asana .turn") && document.body.dataset.vista === "asana" && location.hash === "#" + h'
    for k in schede:
        p.evaluate('h => { location.hash = h; }', k)
        p.wait_for_function(pronta, arg=k)
        assert not GUASTI.search(p.inner_text('#asana')), k
    p = visita.vai('asana-marichyasana-d')
    assert 'Marīcyāsana D' in p.title()
    visita.foto('scheda', full_page=True)


def test_letture(visita):
    p = visita.vai('letture')
    letture = indirizzi(p, '#atlante')
    assert len(letture) == 12
    visita.foto('letture', full_page=True)
    for k in letture:
        visita.vai(k)
        # Four readings and the score: those that say little are listed at the end.
        assert p.locator('#lettura .reading').count() + p.locator('#lettura .mute li').count() == 5, k
        assert p.locator('#lettura .verdict > div').count() == 3, k
        assert not GUASTI.search(p.inner_html('#lettura')), k
        visita.foto(k, full_page=True)
    visita.vai('letture-matematica')
    assert 0 < p.locator('#atlante li').count() < 12


def test_ogni_idea(visita):
    p = visita.vai('idee')
    idee = indirizzi(p, '#elenco-idee')
    assert len(idee) >= 32
    visita.foto('idee', full_page=True)
    for k in idee:
        visita.vai(k, 250)
        assert p.locator('#idea .trial').count() == 1, k
        assert p.locator('#idea .trial .reading-line').inner_text(), k
        assert p.locator('#idea .prose .qed').count() >= 1, k
        assert not GUASTI.search(p.inner_html('#idea')), k
        visita.foto(k, full_page=True)


def test_esperimenti_con_le_mani(visita):
    p = visita.vai('idea-scacchiera', 250)
    riga = p.locator('#idea .reading-line')
    p.get_by_role('button', name='Ricopri').click()
    assert 'Differenza 2' in riga.inner_text()
    p.get_by_role('button', name='Rimuovi le tessere').click()
    p.locator('.chess button').nth(0).click()
    p.locator('.chess button').nth(1).click()
    assert 'Tessere 1 ' in riga.inner_text()
    visita.vai('idea-ordine', 250)
    p.get_by_role('button', name='con un vincolo reciproco').click()
    assert 'ciclo' in riga.inner_text()
    assert p.get_by_role('button', name='Apri nel compositore').is_disabled()


def test_programma_che_scrive_se_stesso(visita):
    p = visita.vai('idea-ricorsione', 250)
    righe = p.locator('.trial dd')
    p.get_by_label('Testo fra virgolette').fill('conta D(*)')
    assert righe.nth(0).inner_text() != righe.nth(1).inner_text()
    p.get_by_role('button', name='conta', exact=True).click()
    p.get_by_role('button', name='conta D(*)', exact=True).click()
    assert righe.nth(0).inner_text() == righe.nth(1).inner_text() == 'conta D(«conta D(*)»)'
    assert righe.nth(2).inner_text() == '21'


def test_albero_delle_domande(visita):
    p = visita.vai('idea-entropia', 250)
    nota = p.locator('.trial .reading-line')
    parole = p.locator('.trial svg text')
    assert '2,33' in nota.inner_text() and '2,30' in nota.inner_text()
    unioni = p.locator('.trial input[type=range]')
    unioni.fill('0')
    assert nota.inner_text().startswith('Nessuna unione')
    assert 'codice in costruzione' in parole.all_text_contents()
    unioni.press('ArrowRight')
    assert '4,8% e 4,8%' in nota.inner_text()
    p.get_by_role('button', name='Un passo a caso').click()
    assert unioni.input_value() == '6' and '2,82' in nota.inner_text()
    p.locator('.trial select').select_option('chiusura')
    assert unioni.input_value() == '15'
    lunghe = [len(x) for x in parole.all_text_contents() if len(x) > 1 and set(x) <= {'0', '1'}]
    assert len(lunghe) == 16 and max(lunghe) == 5


def test_distanza_fra_sequenze(visita):
    p = visita.vai('idea-distanza', 250)
    nota = p.locator('.trial .reading-line')
    assert nota.inner_text().startswith('Distanza 10, ')
    p.get_by_label('Prima sequenza').select_option('bihar')
    p.get_by_label('Seconda sequenza').select_option('luna')
    assert nota.inner_text().startswith('Distanza 4, ')
    p.get_by_label('Prima sequenza').select_option('surya-a')
    p.get_by_label('Seconda sequenza').select_option('bihar')
    p.get_by_role('button', name='Costo secondo la figura').click()
    assert nota.inner_text().startswith('Distanza 14,9, ')


def test_correzione_in_ritardo(visita):
    p = visita.vai('idea-ritardo', 250)
    nota = p.locator('.trial .reading-line')
    assert nota.inner_text().startswith('La correzione è efficace') and '0,47' in nota.inner_text()
    p.get_by_role('button', name='Bakāsana', exact=True).click()
    assert nota.inner_text().startswith('La correzione è mal regolata') and 'Il corpo cade dopo' in nota.inner_text()
    p.get_by_role('slider', name='Forza').fill('0.5')
    assert nota.inner_text().startswith('La correzione è insufficiente')
    p.get_by_role('slider', name='Ritardo').fill('0.4')
    assert nota.inner_text().startswith('Il ritardo supera il limite di 0,32')
    corpo = p.locator('.trial svg g g').last
    fermo = corpo.get_attribute('transform')
    p.get_by_role('button', name='Una spinta').click()
    p.wait_for_function(
        'f => document.querySelector(".trial svg g").lastChild.getAttribute("transform") !== f', arg=fermo
    )


def test_distanza_fra_distribuzioni(visita):
    p = visita.vai('idea-fisher', 250)
    nota = p.locator('.trial .reading-line')
    esponente = p.locator('.trial input[type=range]')
    lato = p.locator('.trial svg').first.locator('path').first
    assert nota.inner_text().startswith('Distanza fra A e B: 1,53, ') and '0,727' in nota.inner_text()
    piano = lato.get_attribute('d')
    p.get_by_role('button', name='Passa alle radici').click()
    p.get_by_role('button', name='Torna alle probabilità').wait_for()
    assert esponente.input_value() == '100' and lato.get_attribute('d') != piano
    esponente.fill('0')
    assert lato.get_attribute('d') == piano
    p.get_by_label('Sequenza A').select_option('sedute')
    p.get_by_label('Sequenza B').select_option('hatha')
    assert nota.inner_text().startswith('Distanza fra A e B: 1,92, ') and '0,015' in nota.inner_text()


def test_sequenze_esaminate(visita):
    p = visita.vai('sequenze')
    righe = p.locator('#gruppi li')
    assert righe.count() == 12
    p.select_option('#s-campo', 'chimica')
    assert 0 < righe.count() < 12
    p.select_option('#s-campo', '')
    p.select_option('#s-tema', 'braccia')
    assert righe.count() == 2
    # A title leads to the study of the sequence; the composer receives a copy.
    p.locator('#gruppi h3 a').first.click()
    p.wait_for_selector('#lettura h1')
    p.locator('#lettura').get_by_role('link', name='Apri una copia nel compositore').click()
    p.wait_for_selector('#componi', state='visible')
    assert p.evaluate('document.body.dataset.vista') == 'componi'


def test_lezioni_e_testi(visita):
    p = visita.vai('lezioni')
    lezioni = indirizzi(p, '#indice')
    assert len(lezioni) == 15
    for k in lezioni:
        visita.vai(k)
        assert p.locator('#lezione .sources a').count() >= 1, k
        assert not GUASTI.search(p.inner_text('#lezione')), k
        visita.foto(k, full_page=True)
    visita.vai('testi')
    assert p.locator('.texts li').count() > 15


def test_il_mito_nella_scheda(visita):
    p = visita.vai('asana-garudasana')
    p.locator('.card-head .tools button', has_text='Il mito e il nome').click()
    assert p.evaluate('document.activeElement.id') == 'mito'
    assert p.locator('#mito').is_visible() and p.locator('.myth .facts dt').count() == 4
    assert 'Vinatā' in p.inner_text('.myth .tale')
    p = visita.vai('asana-virabhadrasana-iii')
    assert 'Bhāgavatapurāṇa' in p.inner_text('#asana')
    # The lesson gathers all the stories, and its figures lead to the cards.
    p = visita.vai('lezione-mitologia')
    voci = p.locator('#lezione .periods details')
    assert voci.count() == 30
    p.get_by_text('I tre passi di Viṣṇu').click()
    voci.first.locator('.gallery a').first.click()
    p.wait_for_selector('#mito')
    assert 'Trivikramāsana' in p.inner_text('#asana h1')
    # An animal has a story beside its name, and the card says so.
    p = visita.vai('asana-kurmasana')
    p.wait_for_function('document.querySelector("#asana h1")?.textContent === "Kūrmāsana"')
    assert p.inner_text('#mito') == 'Il racconto e il nome'
    assert 'Il nome indica un animale. ' in p.inner_text('#mito + .note')
    p = visita.vai('asana-tadasana')
    p.wait_for_function('document.querySelector("#asana h1")?.textContent === "Tāḍāsana"')
    assert p.locator('#mito').count() == 0


def test_le_forze_seguono_la_persona(visita):
    p = visita.vai('asana-phalakasana')
    valori = p.locator('.forces .facts')
    assert '686 N' in valori.inner_text() and '68 per cento' in valori.inner_text()
    campo = p.locator('.forces .body-size input').first
    campo.fill('100')
    campo.press('Tab')
    assert '981 N' in valori.inner_text() and '68 per cento' in valori.inner_text()
    p.reload()
    p.wait_for_selector('.forces')
    assert '981 N' in p.inner_text('.forces .facts')
    # The theoretical character of the numbers is declared beside them, with the way to the disclaimer.
    p.locator('.caution a[href="#avvertenze"]').click()
    assert 'non è un maestro' in p.inner_text('#avvertenze')
    visita.vai('asana-savasana')
    assert p.locator('.forces').count() == 0


def test_i_nomi_antichi_accanto_alle_forme_odierne(visita):
    p = visita.vai('lezione-nomi-antichi')
    assert p.locator('.names li').count() == 27
    assert p.locator('.shifts li').count() == 15
    # Vajrāsana has been the name of two other forms.
    vajra = p.locator('.shifts li', has=p.locator('h3', has_text='Vajrāsana'))
    assert vajra.locator('.form').count() == 3
    assert p.locator('.graph > svg line').count() == 15
    p.locator('.names a', has_text='Paryaṅkāsana').click()
    p.wait_for_selector('#asana h1')
    assert p.inner_text('#asana h1') == 'Ūrdhva Dhanurāsana'
