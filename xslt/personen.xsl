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
                                    <a class="is-active" href="#">Register ▾</a>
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
                    <h1>Personen</h1>
                    <ul class="doc-list">
                        <xsl:for-each select="collection('../lists/?select=personen.xml')//tei:person">
                            <li class="doc-list-item">
                                <div class="doc-card">
                                    <xsl:apply-templates select="tei:persName"/><br/>
                                    <xsl:value-of select="tei:occupation"/><br/>
                                    
                                    <xsl:if test="tei:idno">
                                        <xsl:text>GND: </xsl:text>
                                        <xsl:value-of select="tei:idno"/>
                                        <br/>
                                    </xsl:if>
                                    
                                    <a class="erw-btn">Erwähnungen</a>
                                </div>
                            </li>
                        </xsl:for-each>
                    </ul>
                </main>
                
                <footer class="site-footer">
                    <div class="container site-footer-inner">
                        <div><h4>Kontakt</h4></div>
                    </div>
                </footer>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="tei:persName">
        <xsl:apply-templates select="tei:forename | tei:surname"/>
    </xsl:template>
    
    <xsl:template match="tei:forename | tei:surname">
        <xsl:value-of select="."/>
        <xsl:text> </xsl:text>
    </xsl:template>
    
    <xsl:template match="tei:forename[@type='variant'] | tei:surname[@type='variant']">
        <span class="name-variant">
            <xsl:value-of select="."/>
        </span>
        <xsl:text> </xsl:text>
    </xsl:template>
    
</xsl:stylesheet>
