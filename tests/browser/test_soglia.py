"""Nothing of the site is reached before the reader has accepted the disclaimer."""

import pytest
from conftest import VERSIONE


@pytest.fixture
def nuovo(nuova_visita):
    return nuova_visita('nuovo', accettate=False)


def apri(visita, indirizzo='', lingua=''):
    visita.p.goto(f'{visita.sito}{lingua}#{indirizzo}')
    visita.p.wait_for_selector('#soglia', state='visible')
    visita.p.wait_for_selector('#testo-avvertenze h2', state='attached')
    return visita.p


def accetta(p):
    for casella in p.locator('#soglia input').all():
        casella.check()
    p.locator('#soglia button').click()
    p.wait_for_selector('body[data-pronto]')


@pytest.mark.parametrize('indirizzo', ['', 'componi', 'asana-bakasana', 'sequenza-sedute', 'avvertenze'])
def test_senza_dichiarazione_nessuna_pagina_si_apre(nuovo, indirizzo):
    richieste = []
    nuovo.p.on('request', lambda r: richieste.append(r.url))
    p = apri(nuovo, indirizzo)
    p.wait_for_timeout(500)
    assert p.locator('main:visible, footer:visible, .top nav:visible').count() == 0
    assert p.locator('body[data-pronto]').count() == 0
    assert not [u for u in richieste if '/dati/' in u]
    # Changing the address, or the class of a page, does not open the gate.
    p.evaluate("location.hash = 'repertorio'; document.body.dataset.vista = 'repertorio'")
    p.wait_for_timeout(200)
    assert p.locator('main:visible').count() == 0


def test_occorrono_entrambe_le_dichiarazioni(nuovo):
    p = apri(nuovo, 'asana-bakasana')
    caselle, pulsante = p.locator('#soglia input'), p.locator('#soglia button')
    assert 'non è un maestro di yoga' in p.inner_text('#soglia ul')
    assert caselle.count() == 2 and not any(c.is_checked() for c in caselle.all())
    assert pulsante.is_disabled()
    caselle.nth(0).check()
    assert pulsante.is_disabled()
    caselle.nth(1).check()
    assert pulsante.is_enabled()
    caselle.nth(0).uncheck()
    assert pulsante.is_disabled()
    accetta(p)
    # The page requested at the beginning is the one that opens.
    assert p.evaluate('document.body.dataset.vista') == 'asana'
    assert not p.locator('#soglia').is_visible()
    # The full text of the gate is that of the page.
    assert p.locator('#testo-avvertenze h2').all_text_contents() == p.locator('#avvertenze h2').all_text_contents()


def test_la_dichiarazione_vale_nelle_due_lingue_fino_alla_versione_successiva(nuovo):
    p = apri(nuovo)
    accetta(p)
    detto = p.evaluate("JSON.parse(localStorage.getItem('vinyasa-avvertenze'))")
    assert detto['versione'] == VERSIONE and detto['data'].startswith('20')
    p.goto(f'{nuovo.sito}en/')
    p.wait_for_selector('body[data-pronto]')
    assert not p.locator('#soglia').is_visible()
    for guasta in ('{"versione":"2000-01-01"}', '{', 'null', '"si"'):
        p.evaluate("v => localStorage.setItem('vinyasa-avvertenze', v)", guasta)
        p.reload()
        p.wait_for_selector('#soglia', state='visible')


def test_senza_archivio_la_dichiarazione_vale_per_la_visita(nuovo):
    nuovo.p.add_init_script("Storage.prototype.setItem = () => { throw new Error('no') }")
    p = apri(nuovo)
    accetta(p)
    assert p.locator('#home').is_visible()
    p.reload()
    p.wait_for_selector('#soglia', state='visible')


def test_soglia_da_tastiera_sul_telefono_e_in_inglese(nuova_visita):
    v = nuova_visita('soglia', accettate=False, viewport={'width': 360, 'height': 700}, has_touch=True, is_mobile=True)
    p = apri(v, lingua='en/')
    assert 'not a yoga master' in p.inner_text('#soglia')
    assert p.evaluate('document.documentElement.scrollWidth') <= 360
    p.locator('#soglia summary').click()
    assert p.evaluate('document.documentElement.scrollWidth') <= 360
    p.click('#theme')
    v.foto('chiusa', full_page=True)
    p.locator('#soglia input').first.focus()
    for tasto in ('Space', 'Tab', 'Space', 'Tab', 'Enter'):
        p.keyboard.press(tasto)
    p.wait_for_selector('body[data-pronto]')
