// Controlli editoriali: [id del pulsante, classe da attivare sul body].
function attivaPulsantiEditoriali() {
    [
        ['alterna-orto', 'mostra-ortografia-moderna'],
        ['alterna-abbr', 'mostra-espansioni'],
        ['alterna-traduzione', 'mostra-francese'],
        ['evidenzia-persone', 'evidenzia-persone'],
        ['evidenzia-luoghi', 'evidenzia-luoghi'],
        ['evidenzia-org', 'evidenzia-org'],
        ['evidenzia-opere', 'evidenzia-opere'],
        ['evidenzia-verbum-evoluzione_sociale', 'evidenzia-verbum-evoluzione_sociale'],
        ['evidenzia-verbum-vero_verita', 'evidenzia-verbum-vero_verita'],
        ['evidenzia-verbum-rappresentazione', 'evidenzia-verbum-rappresentazione'],
        ['evidenzia-verbum-studio_osservazione', 'evidenzia-verbum-studio_osservazione'],
        ['evidenzia-verbum-arti_visive', 'evidenzia-verbum-arti_visive']
    ].forEach(function (controllo) {
        var pulsante = document.getElementById(controllo[0]);
        if (!pulsante) {
            return;
        }
        pulsante.addEventListener('click', function () {
            var attivo = document.body.classList.toggle(controllo[1]);
            pulsante.setAttribute('aria-pressed', String(attivo));
            pulsante.classList.toggle('pulsante-attivo', attivo);
        });
    });
}

// Navigazione tra gli articoli e aggiornamento della sezione visibile.
function attivaNavigazioneArticoli() {
    var intestazione = document.querySelector('header');
    var sezioni = ['bibliografia', 'refrattari-1', 'refrattari-2'].map(function (id) {
        return document.getElementById(id);
    }).filter(function (sezione) {
        return sezione !== null;
    });
    var linkArticoli = Array.prototype.slice.call(document.querySelectorAll('.link-navigazione a')).filter(function (link) {
        return sezioni.some(function (sezione) {
            return link.getAttribute('href') === '#' + sezione.id;
        });
    });

    if (!sezioni.length || !linkArticoli.length) {
        return;
    }

    function aggiornaNavigazione() {
        var posizione = intestazione ? intestazione.getBoundingClientRect().bottom + 20 : 20;
        var sezioneAttiva = null;

        sezioni.forEach(function (sezione) {
            var limiti = sezione.getBoundingClientRect();
            if (limiti.top <= posizione && limiti.bottom > posizione) {
                sezioneAttiva = sezione;
            }
        });

        linkArticoli.forEach(function (link) {
            var attivo = sezioneAttiva && link.getAttribute('href') === '#' + sezioneAttiva.id;
            link.classList.toggle('pagina-attiva', Boolean(attivo));
            if (attivo) {
                link.setAttribute('aria-current', 'location');
            } else {
                link.removeAttribute('aria-current');
            }
        });
    }

    var aggiornamentoRichiesto = false;
    function aggiornaAllaProssimaCornice() {
        if (aggiornamentoRichiesto) {
            return;
        }
        aggiornamentoRichiesto = true;
        window.requestAnimationFrame(function () {
            aggiornaNavigazione();
            aggiornamentoRichiesto = false;
        });
    }

    window.addEventListener('scroll', aggiornaAllaProssimaCornice, { passive: true });
    window.addEventListener('resize', aggiornaAllaProssimaCornice);
    aggiornaNavigazione();
}

// Allineamento delle scansioni ai punti di interruzione nell'articolo.
function attivaScansioniAllineate() {
    var intestazione = document.querySelector('header');
    var pannelli = document.querySelectorAll('.allineamento-pagine');

    Array.prototype.forEach.call(pannelli, function (pannello) {
        var colonnaPagine = pannello.querySelector('.colonna-pagine');
        var contenuto = pannello.querySelector('.colonna-contenuto');
        var blocchi = Array.prototype.slice.call(pannello.querySelectorAll('.blocco-scansione'));
        var interruzioni = pannello.querySelectorAll('.colonna-contenuto hr.interruzione-pagina');

        if (!colonnaPagine || !contenuto || !blocchi.length) {
            return;
        }

        if (blocchi.length !== interruzioni.length + 1) {
            console.error('Il numero di scansioni non corrisponde alle interruzioni di pagina nell’articolo.');
            return;
        }

        function allineaScansioni() {
            var posizioneSticky = intestazione ? intestazione.getBoundingClientRect().bottom + 16 : 16;
            var mobile = window.matchMedia('(max-width: 850px)').matches;

            if (mobile) {
                colonnaPagine.style.removeProperty('--posizione-sticky');
                blocchi.forEach(function (blocco) {
                    blocco.style.height = '';
                });
                return;
            }

            colonnaPagine.style.setProperty('--posizione-sticky', posizioneSticky + 'px');
            var limiti = [contenuto.getBoundingClientRect().top];
            Array.prototype.forEach.call(interruzioni, function (interruzione) {
                limiti.push(interruzione.getBoundingClientRect().top);
            });
            limiti.push(contenuto.getBoundingClientRect().bottom);

            blocchi.forEach(function (blocco, indice) {
                blocco.style.height = Math.max(0, limiti[indice + 1] - limiti[indice]) + 'px';
            });
        }

        window.addEventListener('resize', allineaScansioni);
        window.addEventListener('load', allineaScansioni);
        allineaScansioni();
    });
}

// Apertura e chiusura della modale per copertina e scansioni.
function attivaModaleCopertina() {
    var pulsanti = document.querySelectorAll('.pulsante-copertina, .pulsante-pagina');
    var modale = document.getElementById('modale-copertina');
    var immagineIngrandita = document.getElementById('copertina-ingrandita');

    if (!pulsanti.length || !modale || !immagineIngrandita) {
        return;
    }

    var pulsanteChiudi = modale.querySelector('.chiudi');
    var overflowPrecedente;
    var pulsanteAperto = null;

    function chiudiModale() {
        modale.classList.remove('aperta');
        modale.setAttribute('aria-hidden', 'true');
        document.body.style.overflow = overflowPrecedente;
        if (pulsanteAperto) {
            pulsanteAperto.focus();
        }
    }

    Array.prototype.forEach.call(pulsanti, function (pulsante) {
        pulsante.addEventListener('click', function () {
            var immagine = pulsante.querySelector('img');
            pulsanteAperto = pulsante;
            immagineIngrandita.src = immagine.src;
            immagineIngrandita.alt = immagine.alt;
            overflowPrecedente = document.body.style.overflow;
            modale.classList.add('aperta');
            document.body.style.overflow = 'hidden';
            pulsanteChiudi.focus();
        });
    });
    pulsanteChiudi.addEventListener('click', chiudiModale);
}

// Registri TEI incorporati nell'HTML, usati per i popup delle entita.
var configurazioneListeEntita = {
    persona: { file: 'coverlessListPerson.xml', elementi: ['person', 'personGrp'] },
    luogo: { file: 'coverlessListPlace.xml', elementi: ['place'] },
    organizzazione: { file: 'coverlessListOrganization.xml', elementi: ['org'] },
    opera: { file: 'coverlessListWork.xml', elementi: ['biblStruct'] }
};
var listeEntitaCaricate = {};
var progressivoPopup = 0;

// Lettura e attraversamento dei dati TEI convertiti in HTML.
function testoTEI(elemento) {
    if (!elemento) {
        return '';
    }

    return Array.prototype.map.call(elemento.childNodes, function (nodo) {
        if (nodo.nodeType === 3) {
            return nodo.nodeValue;
        }
        return nodo.nodeType === 1 ? ' ' + testoTEI(nodo) + ' ' : '';
    }).join('').replace(/\s+/g, ' ').trim();
}

function figliTEI(elemento, nome) {
    return Array.prototype.filter.call(elemento.childNodes, function (figlio) {
        return figlio.nodeType === 1 && figlio.getAttribute('data-tei') === nome;
    });
}

function discendentiTEI(elemento, nome) {
    return Array.prototype.slice.call(elemento.querySelectorAll('[data-tei="' + nome + '"]'));
}

function caricaListaEntita(categoria) {
    if (listeEntitaCaricate[categoria]) {
        return listeEntitaCaricate[categoria];
    }

    var configurazione = configurazioneListeEntita[categoria];
    listeEntitaCaricate[categoria] = Promise.resolve().then(function () {
        var registro = document.getElementById('lista-entita-' + categoria);
        if (!registro) {
            throw new Error('Registro ' + configurazione.file + ' assente dalla pagina. Rigenerare l\'HTML con Saxon.');
        }
        var schede = Object.create(null);
        configurazione.elementi.forEach(function (nomeElemento) {
            discendentiTEI(registro, nomeElemento).forEach(function (scheda) {
                var id = scheda.getAttribute('data-id');
                if (id) {
                    schede[id] = scheda;
                }
            });
        });
        return schede;
    }).catch(function (errore) {
        delete listeEntitaCaricate[categoria];
        throw errore;
    });

    return listeEntitaCaricate[categoria];
}

// Creazione dei contenuti mostrati nei popup delle entita.
function aggiungiRigaPopup(popup, etichetta, valore) {
    if (!valore) {
        return;
    }

    var riga = document.createElement('span');
    var etichettaRiga = document.createElement('strong');
    riga.className = 'riga-popup';
    etichettaRiga.textContent = etichetta + ': ';
    riga.appendChild(etichettaRiga);
    riga.appendChild(document.createTextNode(valore));
    popup.appendChild(riga);
}

function aggiungiDescrizioniPopup(popup, scheda) {
    figliTEI(scheda, 'note').concat(figliTEI(scheda, 'desc')).forEach(function (descrizione) {
        var testo = testoTEI(descrizione);
        if (testo) {
            var riga = document.createElement('span');
            riga.className = 'riga-popup descrizione-popup';
            riga.textContent = testo;
            popup.appendChild(riga);
        }
    });
}

function creaPopupEntita(entita, categoria, scheda) {
    var popup = document.createElement('span');
    var titolo = document.createElement('strong');
    var nome;
    popup.className = 'popup-entita';
    popup.setAttribute('role', 'tooltip');
    popup.id = 'popup-entita-' + (++progressivoPopup);
    titolo.className = 'titolo-popup';

    if (categoria === 'persona') {
        var nomiPersona = figliTEI(scheda, 'persName');
        if (!nomiPersona.length) {
            nomiPersona = figliTEI(scheda, 'name');
        }
        nome = testoTEI(nomiPersona[0]);
        aggiungiRigaPopup(popup, 'Nascita', testoTEI(figliTEI(scheda, 'birth')[0]));
        aggiungiRigaPopup(popup, 'Morte', testoTEI(figliTEI(scheda, 'death')[0]));
    } else if (categoria === 'luogo') {
        nome = testoTEI(figliTEI(scheda, 'placeName')[0]);
        aggiungiRigaPopup(popup, 'Paese', testoTEI(figliTEI(scheda, 'country')[0]));
        aggiungiRigaPopup(popup, 'Collocazione', testoTEI(figliTEI(scheda, 'location')[0]));
    } else if (categoria === 'organizzazione') {
        nome = testoTEI(figliTEI(scheda, 'orgName')[0]);
        aggiungiRigaPopup(popup, 'Tipo', scheda.getAttribute('data-tipo'));
        aggiungiRigaPopup(popup, 'Luogo', testoTEI(figliTEI(scheda, 'placeName')[0]));
    } else {
        nome = testoTEI(discendentiTEI(scheda, 'title')[0]);
        aggiungiRigaPopup(popup, 'Autore', testoTEI(discendentiTEI(scheda, 'author')[0]));
        aggiungiRigaPopup(popup, 'Luogo di pubblicazione', testoTEI(discendentiTEI(scheda, 'pubPlace')[0]));
        aggiungiRigaPopup(popup, 'Editore', testoTEI(discendentiTEI(scheda, 'publisher')[0]));
        aggiungiRigaPopup(popup, 'Data', testoTEI(discendentiTEI(scheda, 'date')[0]));
    }

    titolo.textContent = nome || testoTEI(entita);
    popup.insertBefore(titolo, popup.firstChild);
    aggiungiDescrizioniPopup(popup, scheda);
    entita.setAttribute('aria-describedby', popup.id);
    entita.appendChild(popup);
}

// Attivazione dei popup al passaggio del mouse o al focus da tastiera.
function mostraPopupEntita(entita) {
    if (entita.getAttribute('data-popup-pronto') === 'true' || entita.getAttribute('data-popup-caricamento') === 'true') {
        return;
    }

    var categoria = entita.getAttribute('data-categoria-entita');
    var riferimento = entita.getAttribute('data-ref') || '';
    var separatore = riferimento.lastIndexOf('#');
    var id = separatore === -1 ? riferimento : riferimento.slice(separatore + 1);
    entita.setAttribute('data-popup-caricamento', 'true');

    caricaListaEntita(categoria).then(function (schede) {
        var scheda = schede[id];
        entita.removeAttribute('data-popup-caricamento');
        entita.setAttribute('data-popup-pronto', 'true');
        if (!scheda) {
            console.warn('Scheda non trovata: ' + riferimento);
            return;
        }
        creaPopupEntita(entita, categoria, scheda);
    }).catch(function (errore) {
        entita.removeAttribute('data-popup-caricamento');
        console.error('Impossibile caricare la scheda TEI ' + riferimento + '.', errore);
    });
}

function attivaPopupEntita() {
    var entita = document.querySelectorAll('[data-categoria-entita][data-ref]');
    Array.prototype.forEach.call(entita, function (elemento) {
        elemento.addEventListener('mouseenter', function () {
            mostraPopupEntita(elemento);
        });
        elemento.addEventListener('focus', function () {
            mostraPopupEntita(elemento);
        });
    });
}

// Inizializzazione delle interazioni della pagina.
function inizializzaPagina() {
    attivaPulsantiEditoriali();
    attivaNavigazioneArticoli();
    attivaScansioniAllineate();
    attivaModaleCopertina();
    attivaPopupEntita();
}

// pagina è già pronta
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', inizializzaPagina);
} else {
    inizializzaPagina();
}
