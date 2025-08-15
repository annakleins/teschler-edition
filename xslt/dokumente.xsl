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
                    <xsl:text>Dokumente</xsl:text>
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
                                <li><a class="is-active" href="dokumente.html">Dokumente</a></li>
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
                    <h1>Dokumente</h1>
                    <ul class="doc-list">
                        <xsl:for-each select="collection('../data/?select=*.xml')//tei:TEI[
                            not(contains(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title, ', Datum unbekannt'))
                            ]">
                            <xsl:sort 
                                select="tei:teiHeader/tei:fileDesc/tei:sourceDesc//tei:docDate/@when"
                                order="ascending"/>
                            
                            <li class="doc-list-item">
                                <a class="doc-card" href="{replace(tokenize(base-uri(), '/')[last()], '\.xml$', '.html')}">
                                    <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
                                </a>
                            </li>
                        </xsl:for-each>
                    </ul>
                    
                    <xsl:variable name="undated" select="collection('../data/?select=*.xml')//tei:TEI[
                        contains(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title, ', Datum unbekannt')
                        ]"/>
                    
                    <xsl:if test="$undated">
                        <h2>Datum unbekannt</h2>
                        <ul class="doc-list">
                            <xsl:for-each select="$undated">
                                <li class="doc-list-item">
                                    <a class="doc-card" href="{replace(tokenize(base-uri(), '/')[last()], '\.xml$', '.html')}">
                                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
                                    </a>
                                </li>
                            </xsl:for-each>
                        </ul>
                    </xsl:if>
                    
                </main>
                
                <footer class="site-footer">
                    <div class="container site-footer-inner">
                        <div><h4>Kontakt</h4></div>
                    </div>
                </footer>
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>