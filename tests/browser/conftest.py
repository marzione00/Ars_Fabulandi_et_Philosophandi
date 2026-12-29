"""The site in a real browser: a local server for the whole run, a new visitor for every test.

A test fails also when the page writes an error in the console or asks something of another site. Pictures are taken only if the variable
ARS_FOTO names a folder.
"""

import functools
import http.server
import os
import re
import threading
from pathlib import Path

import pytest
from playwright.sync_api import sync_playwright

RADICE = Path(__file__).resolve().parents[2]
VERSIONE = re.search(r'data-versione="([^"]+)"', (RADICE / 'index.html').read_text(encoding='utf8'))[1]
# The visitors of the tests have accepted the disclaimer of the pages about yoga, except those who ask for accettate=False.
ACCETTATE = f'try {{ localStorage.setItem(\'ars-fabulandi-avvertenze\', \'{{"versione":"{VERSIONE}"}}\') }} catch {{}}'

# Firefox writes an error for a font still on its way when the page is left: NS_BINDING_ABORTED. No other failure has this number.
INTERROTTA = 'status=2152398850'


class Servitore(http.server.SimpleHTTPRequestHandler):
    extensions_map = {**http.server.SimpleHTTPRequestHandler.extensions_map, '.mjs': 'text/javascript'}

    def log_message(self, *_):
        pass


@pytest.fixture(scope='session')
def sito():
    servitore = http.server.ThreadingHTTPServer(('127.0.0.1', 0), functools.partial(Servitore, directory=RADICE))
    threading.Thread(target=servitore.serve_forever, daemon=True).start()
    yield f'http://127.0.0.1:{servitore.server_port}/'
    servitore.shutdown()


@pytest.fixture(scope='session')
def browser():
    with sync_playwright() as p:
        b = getattr(p, os.environ.get('ARS_BROWSER', 'chromium')).launch(
            executable_path=os.environ.get('ARS_BROWSER_PATH')
        )
        yield b
        b.close()


class Visita:
    """A page of the site, with the few gestures that every test needs."""

    def __init__(self, contesto, sito, nome):
        self.p = contesto.new_page()
        self.sito = sito
        self.nome = nome
        self.errori = []
        self.solo_interne = True
        self.p.on('pageerror', lambda e: self.errori.append(str(e)))
        self.p.on(
            'console', lambda m: self.errori.append(m.text) if m.type == 'error' and INTERROTTA not in m.text else None
        )
        self.p.on('request', self.controlla)

    def controlla(self, richiesta):
        """The site asks nothing of other sites."""
        origine = '/'.join(self.sito.split('/')[:3])
        if self.solo_interne and not richiesta.url.startswith((f'{origine}/', 'blob:', 'data:')):
            self.errori.append(f'request to {richiesta.url}')

    def vai(self, indirizzo, attesa=120):
        """Goes to an address of the site. The first time the page is loaded, then only the hash changes."""
        self.p.goto(f'{self.sito}#{indirizzo}')
        self.p.wait_for_selector('body[data-pronto]')
        self.p.wait_for_timeout(attesa)
        return self.p

    def foto(self, nome, **k):
        cartella = os.environ.get('ARS_FOTO')
        if cartella:
            Path(cartella).mkdir(parents=True, exist_ok=True)
            self.p.screenshot(path=f'{cartella}/{self.nome}_{nome}.png', **k)


@pytest.fixture
def nuova_visita(browser, sito):
    aperte, contesti = [], []

    def crea(nome='pc', accettate=True, **opzioni):
        opzioni = {'viewport': {'width': 1280, 'height': 860}, 'locale': 'it-IT', **opzioni}
        contesto = browser.new_context(**opzioni)
        contesti.append(contesto)
        if accettate:
            contesto.add_init_script(ACCETTATE)
        visita = Visita(contesto, sito, nome)
        aperte.append(visita)
        return visita

    yield crea
    errori = [e for v in aperte for e in v.errori]
    for c in contesti:
        c.close()
    assert not errori, errori


@pytest.fixture
def visita(nuova_visita):
    return nuova_visita()
