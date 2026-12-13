<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version='2.0' 
xmlns:xsl='http://www.w3.org/1999/XSL/Transform'
xmlns:tei="http://www.tei-c.org/ns/1.0"> <!--per definire name space xsl e TEI-->
<xsl:output method="html" version="5.0" indent="yes"/>

    <!-- Pagina unica con i tre articoli -->
    <xsl:template match="/">
        <html lang="it">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <title>COVerLeSS: La Farfalla</title>
                <link rel="icon" type="image/png" href="logo_coverless.png"/>
                <link rel="stylesheet" href="style.css"/>
                <script src="script_coverless.js"></script>
            </head>
            <body>
                <!-- barra di navigazione -->
                <header>
                    <nav class="nav-principale">
                        <a href="https://coverless.cnr.it/index.html" class="logo" title="Progetto Coverless">
                            <img src="logo_coverless.svg" alt="COVerLeSS - collegamento all'intero progetto" height="50"/>
                        </a>
                        <a href="#" class="titolo-pagina-nav"><span>La Farfalla</span></a>
                        <ul class="link-navigazione">
                            <li><a href="#il-progetto">Il progetto</a></li>
                            <li><a href="#bibliografia">Bibliografia</a></li>
                            <li><a href="#refrattari-1">I Refrattari (I)</a></li>
                            <li><a href="#refrattari-2">I Refrattari (II)</a></li>
                        </ul>
                    </nav>
                </header>
                <!-- pop up immagini articolo -->
                <div id="modale-copertina" class="modale">
                    <div class="contenuto-modale testo-centrato">
                        <button type="button" class="chiudi">X</button>
                        <h2 class="titolo-modale-piccolo">Scansione ingrandita</h2>
                        <img id="copertina-ingrandita" class="img-modale" alt="Immagine ingrandita della scansione"/>
                    </div>
                </div>

                <main>
                    <!-- Sezione Farfalla-->
                    <section class="sezione-intro">
                        <div class="presentazione-rivista">
                            <div class="colonna-img-rivista">
                                <button type="button" class="pulsante-copertina">
                                    <img class="copertina-rivista-intro" src="articoli/copertina_farfalla.tif" alt="Copertina della rivista La Farfalla"/>
                                </button>
                            </div>
                            <div class="colonna-testo-rivista">
                                <h1 class="titolo-rivista-intro">La Farfalla</h1>
                                <p>Fondata a Cagliari da Angelo Sommaruga, «La Farfalla» uscì per la prima volta il 27 febbraio 1876. Si presentava come una rivista «semplice, pulita, senza fregi e senza fronzoli». Tra i suoi collaboratori figuravano, tra gli altri, Giarelli, Ottone Bacaredda, Felice Cameroni e Paolo Valera. Nel 1877 Sommaruga trasferì la rivista a Milano, dove comparve una nuova testata disegnata da Tranquillo Cremona.</p>
                            </div>
                        </div>
                    </section>

                    <hr class="divisore-sezione"/>

                    <!-- pulsanti -->
                    <div id="il-progetto" class="legenda">
                        <h2>Il progetto</h2>
                        <p>Il progetto COVerLeSS mira a conservare e analizzare, in un ambiente web integrato e open access, un archivio interrogabile della letteratura secondaria relativa alla produzione letteraria del Verismo italiano. Questa pagina presenta l’edizione digitale di tre contributi pubblicati su «La Farfalla»: la <strong>Bibliografia</strong> del 1877 e le due puntate del 1879 <strong>«Giulio Vallès I Refrattari e Jacques Vingtras»</strong>. </p>
                        <p>Per esplorare i testi codificati, sono disponibili i seguenti strumenti interattivi:</p>
                        <button id="alterna-orto" class="pulsante-editoriale">Forma normalizzata</button>
                        <button id="alterna-abbr" class="pulsante-editoriale">Scioglimento abbreviazioni</button>
                        <button id="alterna-traduzione" class="pulsante-editoriale">Linuga straniera</button>
                        <p>Seleziona una o più categorie per evidenziare nel testo le entità nominate, e termini relativi a temi veristi:</p>
                        <button id="evidenzia-persone" class="pulsante-editoriale">Persone</button>
                        <button id="evidenzia-luoghi" class="pulsante-editoriale">Luoghi</button>
                        <button id="evidenzia-org" class="pulsante-editoriale">Organizzazioni</button>
                        <button id="evidenzia-opere" class="pulsante-editoriale">Opere</button>
                        <button id="evidenzia-verbum-evoluzione_sociale" class="pulsante-editoriale">Evoluzione sociale</button>
                        <button id="evidenzia-verbum-vero_verita" class="pulsante-editoriale">Vero / verità</button>
                        <button id="evidenzia-verbum-rappresentazione" class="pulsante-editoriale">Rappresentazione</button>
                        <button id="evidenzia-verbum-studio_osservazione" class="pulsante-editoriale">Studio / osservazione</button>
                        <button id="evidenzia-verbum-arti_visive" class="pulsante-editoriale">Arti visive</button>
                    </div>

                    <hr class="divisore-sezione"/>

                    <!-- bibliografia (1877) -->
                    <xsl:for-each select="document('Farfalla_1877_3_5_Bibliografia.xml')/tei:TEI">
                        <section id="bibliografia">
                            <div class="pannello-testo">
                                <xsl:apply-templates select="./tei:text/tei:body/tei:div[@type='intestazione']"/>
                                <div class="corpo-con-pagine">
                                <div class="colonna-pagine">
                                <button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1877_3_5_40.tif" alt="Pagina originale (scansione 1877_3_5_40)" loading="lazy"/></button>
                                <button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1877_3_5_42.tif" alt="Pagina originale (scansione 1877_3_5_42)" loading="lazy"/></button>
                                </div>
                                <div class="colonna-contenuto">
                                    <xsl:apply-templates select="./tei:text/tei:body/tei:div[not(@type='intestazione')]"/> <!--not-->
                                </div>
                            </div>
                            </div>
                        </section>
                    </xsl:for-each>

                    <hr class="divisore-sezione"/>

                    <!-- i refrattari, prima parte (1879, n. 5) -->
                    <xsl:for-each select="document('Farfalla_1879_5_5_Giulio_Valles_I_Refrattari_e_Jacques_Vingtras.xml')/tei:TEI">
                        <section id="refrattari-1">
                            <div class="pannello-testo">
                                <xsl:apply-templates select="./tei:text/tei:body/tei:div[@type='intestazione']"/>
                                <div class="corpo-con-pagine allineamento-pagine">
                                <div class="colonna-pagine">
                                <div class="blocco-scansione"><button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1879_5_5_31.tif" alt="Pagina originale (scansione 1879_5_5_31)" loading="lazy"/></button></div>
                                <div class="blocco-scansione"><button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1879_5_5_32.tif" alt="Pagina originale (scansione 1879_5_5_32)" loading="lazy"/></button></div>
                                </div>
                                <div class="colonna-contenuto">
                                    <xsl:apply-templates select="./tei:text/tei:body/tei:div[not(@type='intestazione')]"/>
                                </div>
                            </div>
                            </div>
                        </section>
                    </xsl:for-each>

                    <hr class="divisore-sezione"/>

                    <!-- i refrattari, seconda parte (1879, n. 6) -->
                    <xsl:for-each select="document('Farfalla_1879_5_6_Giulio_Valles_I_Refrattari_e_Jacques_Vingtras.xml')/tei:TEI">
                        <section id="refrattari-2">
                            <div class="pannello-testo">
                                <xsl:apply-templates select="./tei:text/tei:body/tei:div[@type='intestazione']"/>
                                <div class="corpo-con-pagine allineamento-pagine">
                                <div class="colonna-pagine">
                                <div class="blocco-scansione"><button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1879_5_6_42.tif" alt="Pagina originale (scansione 1879_5_6_42)" loading="lazy"/></button></div>
                                <div class="blocco-scansione"><button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1879_5_6_43.tif" alt="Pagina originale (scansione 1879_5_6_43)" loading="lazy"/></button></div>
                                <div class="blocco-scansione"><button type="button" class="pulsante-pagina" ><img src="articoli/Farfalla_1879_5_6_44.tif" alt="Pagina originale (scansione 1879_5_6_44)" loading="lazy"/></button></div>
                                </div>
                                <div class="colonna-contenuto">
                                    <xsl:apply-templates select="./tei:text/tei:body/tei:div[not(@type='intestazione')]"/>
                                </div>
                            </div>
                            </div>
                        </section>
                    </xsl:for-each>
                </main>
                <footer>
                    <p>Pagina realizzata da Federico Oneta (matricola 671761) seguendo le specifiche del modello COVerLeSS e lo standard XML-TEI P5.</p>
                </footer>
                <!-- Registri per i popup, nascosti -->
                <div hidden="hidden" id="lista-entita-persona">
                    <xsl:apply-templates select="document('coverlessListPerson.xml')//tei:listPerson" mode="dati-entita"/>
                </div>
                <div hidden="hidden" id="lista-entita-luogo">
                    <xsl:apply-templates select="document('coverlessListPlace.xml')//tei:listPlace" mode="dati-entita"/>
                </div>
                <div hidden="hidden" id="lista-entita-organizzazione">
                    <xsl:apply-templates select="document('coverlessListOrganization.xml')//tei:listOrg" mode="dati-entita"/>
                </div>
                <div hidden="hidden" id="lista-entita-opera">
                    <xsl:apply-templates select="document('coverlessListWork.xml')//tei:listBibl" mode="dati-entita"/>
                </div>
            </body>
        </html>
    </xsl:template>

    <!-- template-->
    <xsl:template match="tei:div[@type='intestazione']">
        <div class="intestazione-testo"><xsl:apply-templates/></div>
    </xsl:template>

    <xsl:template match="tei:div[@type='text' or @type='closer']">
        <div><xsl:apply-templates/></div>
    </xsl:template>

    <xsl:template match="tei:head[@type='main']">
        <h1 class="titolo-tei"><xsl:apply-templates/></h1>
    </xsl:template>

    <xsl:template match="tei:head[@type='subtitle']">
        <h3><xsl:apply-templates/></h3>
    </xsl:template>
        
    <xsl:template match="tei:p" priority="1"> <!--paragrafi imposta il corsivo PRIORITY se no si andrebbe a scontrare con regola generica del corsivo-->
        <p>
            <xsl:choose>
                <xsl:when test="@rend='italic'"><em><xsl:apply-templates/></em></xsl:when>
                <xsl:otherwise><xsl:apply-templates/></xsl:otherwise>
            </xsl:choose>
        </p>
    </xsl:template>

    <xsl:template match="tei:signed">
        <p class="chiusura"><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="tei:lb"><br/></xsl:template>

    <xsl:template match="tei:metamark[@function='sectionDivider']">
        <div class="separatore"><xsl:apply-templates/></div>
    </xsl:template>

    <xsl:template match="tei:choice[tei:orig and tei:reg]"><!-- choice contiene orig e reg-->
        <span class="scelta-editoriale">
            <span class="testo-orig"><xsl:apply-templates select="tei:orig"/></span><!--apply per presenza ulteriroi tag figli-->
            <span class="testo-regol"><xsl:apply-templates select="tei:reg"/></span>
        </span>
    </xsl:template>

    <xsl:template match="tei:choice[tei:abbr and tei:expan]"><!-- choice contiene abbr e expan -->
        <span class="scelta-editoriale">
            <span class="testo-abbr"><xsl:apply-templates select="tei:abbr"/></span> 
            <span class="testo-espansione"><xsl:apply-templates select="tei:expan"/></span>
        </span>
    </xsl:template>

    <xsl:template match="tei:note[@type='footnote']"> <!--note a piè di pagina il testo gestito da css-->
        <span class="richiamo-nota" tabindex="0">
            <sup><xsl:number count="tei:note[@type='footnote']" from="tei:body"/></sup>
            <span class="testo-nota"><div class="nota">Nota a piè di pagina</div><xsl:apply-templates/></span>
        </span>
    </xsl:template>

    <xsl:template match="tei:w[(tei:pb or tei:cb) and @lemma]" priority="1"> <!-- priority per non scontrarsi con regola generica pb-->
        <xsl:if test="tei:pb"><hr class="interruzione-pagina"/></xsl:if><xsl:value-of select="@lemma"/> 
    </xsl:template>

    <xsl:template match="tei:pb">
        <hr class="interruzione-pagina"/>
    </xsl:template>

    
    <xsl:template match="tei:*[@rend='italic' or @xml:lang]">
        <xsl:call-template name="corsivo"/>
    </xsl:template>

    <!--corsivo x tutto anche dentro gli span delle entità-->
    <xsl:template name="corsivo">
        <xsl:choose>
            <xsl:when test="@rend='italic'">
                <em>
                    <xsl:if test="@xml:lang">
                        <xsl:attribute name="lang"><xsl:value-of select="@xml:lang"/></xsl:attribute>
                    </xsl:if>
                    <xsl:apply-templates/>
                </em>
            </xsl:when>
            <xsl:when test="@xml:lang">
                <span lang="{@xml:lang}"><xsl:apply-templates/></span>
            </xsl:when>
            <xsl:otherwise><xsl:apply-templates/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- scatta solo per i registri grazie a mode -->
    <xsl:template match="tei:*" mode="dati-entita">
        <span data-tei="{local-name()}" data-id="{@xml:id}" data-tipo="{@type}">
            <xsl:apply-templates mode="dati-entita"/>
        </span>
    </xsl:template>

    <!-- entità: ogni riferimento span con class. CSS colora pulsante è attivo -->
    <!-- priority="2" vs template generica del corsivo -->
    <xsl:template match="tei:term[@type='verbum' and @subtype]" priority="2">
        <span class="term-verbum-{@subtype}"><xsl:apply-templates/></span>
    </xsl:template>

    <xsl:template match="tei:persName | tei:rs[@type='person' or @type='group'] | tei:author[@ref]" priority="2">
        <xsl:call-template name="entita">
            <xsl:with-param name="classe" select="'ent-persona'"/>
            <xsl:with-param name="categoria" select="'persona'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template match="tei:title[@ref] | tei:rs[@type='work']" priority="2">
        <xsl:call-template name="entita">
            <xsl:with-param name="classe" select="'ent-opera'"/>
            <xsl:with-param name="categoria" select="'opera'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template match="tei:placeName | tei:rs[@type='place']" priority="2">
        <xsl:call-template name="entita">
            <xsl:with-param name="classe" select="'ent-luogo'"/>
            <xsl:with-param name="categoria" select="'luogo'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template match="tei:orgName | tei:publisher[@ref] | tei:rs[@type='org']" priority="2">
        <xsl:call-template name="entita">
            <xsl:with-param name="classe" select="'ent-org'"/>
            <xsl:with-param name="categoria" select="'organizzazione'"/>
        </xsl:call-template>
    </xsl:template>

    <!-- crea lo span comune a tutte le entità; gli attributi per il popup solo se c'è @ref -->
    <xsl:template name="entita">
        <xsl:param name="classe"/>
        <xsl:param name="categoria"/>
        <span class="{$classe}">
            <xsl:attribute name="data-categoria-entita">
                <xsl:value-of select="$categoria"/>
            </xsl:attribute>
            <xsl:attribute name="data-ref">
                <xsl:value-of select="@ref"/>
            </xsl:attribute>
            <xsl:attribute name="tabindex">0</xsl:attribute>
            <xsl:call-template name="corsivo"/>
        </span>
    </xsl:template>

</xsl:stylesheet>
