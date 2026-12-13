# Codifica-di-Testi
Progetto ed esercizi di Federico Oneta (matricola 671761) per il corso di Codifica di Testi, anno accademico 2025/2026.

## Edizione digitale di tre contributi della rivista «La Farfalla»

### Presentazione della pagina

Con XSLT ho riunito i tre contributi in un’unica pagina, organizzandoli in sezioni distinte e affiancando il testo alle scansioni. La pagina si apre con una presentazione della rivista e con una sezione dedicata al progetto e alle sue funzionalità interattive.

I pulsanti consentono di alternare le forme originali e normalizzate, le abbreviazioni e le loro espansioni, e di mostrare le parti in lingua straniera. È inoltre possibile evidenziare le entità nominate e alcuni termini legati al Verismo, distinguendoli tramite il colore di sfondo.

Le menzioni di persone, luoghi, opere e organizzazioni sono collegate ai rispettivi registri XML. Al passaggio del puntatore, o quando la menzione riceve il focus (clic sul contenuto), compare una finestra informativa (popup) con i dati dell’entità.

### Scelte di codifica e resa del testo

#### Testo in colonna unica

Nella rivista il testo è stampato su due colonne. Nella codifica ho scelto di riportare il testo lineare (plain text), senza riprodurre la disposizione in colonne affiancate. Il passaggio da una colonna all’altra è comunque conservato nel file XML mediante l’elemento `<cb/>`.

#### Interruzione di pagina

Ogni `<pb/>` è resa nell’HTML con una riga orizzontale, che indica dove termina una pagina e dove inizia la successiva.

#### Parole spezzate tra colonne o pagine

Se una parola è divisa da un cambio di colonna o di pagina nell’HTML il foglio XSLT stampa la parola riunita (`@lemma`). Nel caso di una pagina, la riga orizzontale è inserita prima della parola, che compare quindi per intero all’inizio della nuova pagina.

#### Note a piè di pagina

Come scelta personale, le note a piè di pagina non sono lasciate nella loro posizione originale, ma sono presentate in finestre associate ai rispettivi richiami. Anche in questo caso le note sono visibili al passaggio del puntatore o quando il richiamo riceve il focus.

---

### Validazione XML con Xerces

Posizionandosi nella cartella `Progetto_CdT_Oneta`:

```powershell
java -cp "tools\xerces-2_12_1\*xercesImpl.jar;tools\xerces-2_12_1\xml-apis.jar;tools\xerces-2_12_1\xercesSamples*.jar" sax.Counter -v *.xml
```

Risultato:
```
coverlessListOrganization.xml: 445 ms (87 elems, 147 attrs, 729 spaces, 2353 chars)
coverlessListPerson.xml: 409 ms (534 elems, 889 attrs, 2034 spaces, 11274 chars)
coverlessListPlace.xml: 417 ms (132 elems, 235 attrs, 2261 spaces, 3020 chars)
coverlessListWork.xml: 490 ms (247 elems, 336 attrs, 2029 spaces, 4648 chars)
coverlessTassonomia.xml: 391 ms (83 elems, 66 attrs, 717 spaces, 2649 chars)
Farfalla_1877_3_5_Bibliografia.xml: 484 ms (196 elems, 286 attrs, 2621 spaces, 3836 chars)
Farfalla_1879_5_5_Giulio_Valles_I_Refrattari_e_Jacques_Vingtras.xml: 446 ms (373 elems, 690 attrs, 3031 spaces, 10116 chars)
Farfalla_1879_5_6_Giulio_Valles_I_Refrattari_e_Jacques_Vingtras.xml: 451 ms (495 elems, 1018 attrs, 3465 spaces, 16193 chars)
```

### Generare `index.html`

Posizionandosi nella cartella `Progetto_CdT_Oneta`:

```powershell
java "-Djdk.xml.entityExpansionLimit=10000" -jar "tools\SaxonHE12-10J\saxon-he-12.10.jar" -s:Farfalla_1877_3_5_Bibliografia.xml -xsl:stile_coverless.xsl -o:index.html
```
Il foglio XSLT carica esplicitamente tutti e tre gli articoli con `document()`: per questo il file indicato con `-s:` può essere uno qualsiasi dei tre XML e il risultato contiene comunque l’intera pagina con i tre contenuti.

L’opzione aggiuntiva `-Djdk.xml.entityExpansionLimit=10000` imposta un limite esplicito alle espansioni delle entità XML del DTD; è un’impostazione di Java. Il percorso relativo a Saxon e quelli dei file funzionano correttamente eseguendo il comando da `Progetto_CdT_Oneta`.