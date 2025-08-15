<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math" xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns="http://www.w3.org/1999/xhtml" exclude-result-prefixes="xs math tei" version="3.0">

    <xsl:output method="html" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>
                    <xsl:value-of select="//tei:title"/>
                </title>
                <meta charset="utf-8"/>
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
                <link rel="stylesheet" href="../teschler.css"/>
            </head>
            <body>
                <header class="site-header">
                    <div class="container">
                        <nav class="nav">
                            <a class="nav-titel" href="index.html">teschler‑edition</a>
                            <ul class="nav-links">
                                <li><a href="projektbeschreibung.html">Projektbeschreibung</a></li>
                                <li><a href="dokumente.html">Dokumente</a></li>
                                <li class="has-dropdown">
                                    <a href="#">Register ▾</a>
                                    <ul class="dropdown">
                                        <li><a href="register-personen.html">Personen</a></li>
                                        <li><a href="register-org.html">Organisationen</a></li>
                                        <li><a href="register-orte.html">Orte</a></li>
                                    </ul>
                                </li>
                                <li><a href="volltextsuche.html">Volltextsuche</a></li>
                            </ul>
                        </nav>
                    </div>
                </header>
                <main class="container">
                    <h2>
                        <xsl:value-of select="//tei:title"/>
                    </h2>
                    <div class="metadata col-md-12">
                        <p>Titel: <xsl:value-of select="//tei:title"/></p>
                        <p>Dokumenttyp: <xsl:value-of
                                select="substring-after(//tei:catRef/@target, '#')"/></p>

                        <div>
                            <h4>Absender</h4>
                            <p>Name(n):
                                <xsl:for-each select="//tei:correspDesc/tei:correspAction[@type='sent']/tei:persName">
                                    <span class="persName">
                                        <xsl:apply-templates select="node()"/>
                                    </span>
                                    <xsl:if test="position() != last()">, </xsl:if>
                                </xsl:for-each>
                            </p>
                            <p>Organisation:
                                <xsl:apply-templates
                                    select="//tei:correspDesc/tei:correspAction[@type='sent']/tei:orgName/node()"/>
                            </p>
                            <p>Ort:
                                <xsl:apply-templates
                                    select="//tei:correspDesc/tei:correspAction[@type='sent']/tei:placeName/node()"/>
                            </p>
                        </div>

                        <div>
                            <h4>Empfänger</h4>
                            <p>Name(n):
                                <xsl:for-each select="//tei:correspDesc/tei:correspAction[@type='received']/tei:persName">
                                    <span class="persName">
                                        <xsl:apply-templates select="node()"/>
                                    </span>
                                    <xsl:if test="position() != last()">, </xsl:if>
                                </xsl:for-each>
                            </p>
                            
                            <p>Organisation:
                                <xsl:apply-templates
                                    select="//tei:correspDesc/tei:correspAction[@type='received']/tei:orgName/node()"/>
                            </p>
                            <p>Ort:
                                <xsl:apply-templates
                                    select="//tei:correspDesc/tei:correspAction[@type='received']/tei:placeName/node()"/>
                            </p>
                        </div>

                    </div>
                    
                    <ul class="nav nav-tabs">
                        <li class="nav-item">
                            <a class="nav-link active" data-bs-toggle="tab" href="#text">Text &amp; Annotation</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" data-bs-toggle="tab" href="#facsimile">Faksimile</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" data-bs-toggle="tab" href="#tei">TEI</a>
                        </li>
                    </ul>
                    
                    
                    <div class="tab-content">
                        <!-- text u annotation -->
                        <div class="tab-pane fade show active" id="text">
                            <div class="text-block">
                                <xsl:apply-templates select="//tei:text/tei:body"/>
                            </div>
                        </div>
                        
                        <!-- faksimile -->
                        <div class="tab-pane fade" id="facsimile">
                            <xsl:variable name="base" select="replace(tokenize(base-uri(), '/')[last()], '\.xml$', '')"/>
                            <xsl:variable name="n1"   select="tokenize($base, '_')[1]"/>
                            <xsl:variable name="n2"   select="tokenize($base, '_')[2]"/>
                            <xsl:variable name="img1" select="concat('../img/Briefe', $n1, '.png')"/>
                            <xsl:variable name="img2" select="concat('../img/Briefe', $n2, '.png')"/>
                            
                            <figure class="facsimile">
                                <img src="{$img1}" alt="Faksimile Seite {$n1}"/>
                            </figure>
                            
                            <figure class="facsimile">
                                <img src="{$img2}" alt="Faksimile Seite {$n2}"/>
                            </figure>
                        </div>
                        
                        <!-- tei -->
                        <div class="tab-pane fade" id="tei">
                            <div class="metadata">
                                <p class="mb-2">
                                    <a class="btn btn-sm btn-outline-secondary"
                                        href="../../data/{tokenize(base-uri(), '/')[last()]}">Download</a>
                                </p>
                            </div>
                        </div>
                        
                    </div>

                </main>
                <footer class="site-footer">
                    <div class="container site-footer-inner">
                        <div><h4>Kontakt</h4></div>
                    </div>
                </footer>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:pb">
        <span class="page">[<xsl:text>Seite </xsl:text><xsl:value-of select="@n"/>]</span>
    </xsl:template>

    <xsl:template match="tei:div/tei:ab">
        <xsl:choose>
            <xsl:when test="@resp = '#VI1'">
                <div class="archivvermerk vi1">
                    <xsl:apply-templates/>
                </div>
            </xsl:when>
            <xsl:when test="@resp = '#VI2'">
                <div class="archivvermerk vi2">
                    <xsl:apply-templates/>
                </div>
            </xsl:when>
            <xsl:otherwise>
                <div class="archivvermerk">
                    <xsl:apply-templates/>
                </div>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template match="tei:div/tei:opener">
        <div class="opener">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <xsl:template match="tei:p">
        <div>
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <xsl:template match="tei:ex">
        <span class="ex">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:unclear">
        <span class="unclear" title="{@reason}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:gap">
        <span class="gap">
            <xsl:attribute name="title">
                <xsl:text>Fehlstelle: </xsl:text>
                <xsl:value-of select="@quantity"/>
                <xsl:text> </xsl:text>
                <xsl:choose>
                    <xsl:when test="@unit = 'char'">Zeichen</xsl:when>
                    <xsl:when test="@unit = 'word'">
                        <xsl:choose>
                            <xsl:when test="@quantity > 1">Wörter</xsl:when>
                            <xsl:otherwise>Wort</xsl:otherwise>
                        </xsl:choose>
                    </xsl:when>
                    <xsl:when test="@unit = 'line'">
                        <xsl:choose>
                            <xsl:when test="@quantity > 1">Zeilen</xsl:when>
                            <xsl:otherwise>Zeile</xsl:otherwise>
                        </xsl:choose>
                    </xsl:when>
                </xsl:choose>
            </xsl:attribute>
            <xsl:text>[</xsl:text>
            <xsl:choose>
                <xsl:when test="@unit = 'char'">
                    <xsl:for-each select="1 to xs:integer(@quantity)">.</xsl:for-each>
                </xsl:when>
                <xsl:when test="@unit = 'word'">
                    <xsl:for-each select="1 to xs:integer(@quantity)">… </xsl:for-each>
                </xsl:when>
                <xsl:when test="@unit = 'line'">
                    <xsl:for-each select="1 to xs:integer(@quantity)">
                        <span class="line_gap">……</span>
                    </xsl:for-each>
                </xsl:when>
            </xsl:choose>
            <xsl:text>]</xsl:text>
        </span>
    </xsl:template>

    <xsl:template match="tei:closer">
        <div class="closer">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

</xsl:stylesheet>
