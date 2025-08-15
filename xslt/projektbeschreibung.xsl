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
                    <xsl:text>Projektbeschreibung</xsl:text>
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
                                <li>
                                    <a class="is-active" href="projektbeschreibung.html"
                                        >Projektbeschreibung</a>
                                </li>
                                <li>
                                    <a href="dokumente.html">Dokumente</a>
                                </li>
                                <li class="has-dropdown">
                                    <a href="#">Register ▾</a>
                                    <ul class="dropdown">
                                        <li>
                                            <a href="register-personen.html">Personen</a>
                                        </li>
                                        <li>
                                            <a href="register-org.html">Organisationen</a>
                                        </li>
                                        <li>
                                            <a href="register-orte.html">Orte</a>
                                        </li>
                                    </ul>
                                </li>
                                <li>
                                    <a href="volltextsuche.html">Volltextsuche</a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </header>
                <main class="container">
                    <h1>Projektbeschreibung</h1>
                    <xsl:apply-templates select="//tei:div[@xml:id = 'projektbeschreibung']/*"/>
                </main>
                <footer class="site-footer">
                    <div class="container site-footer-inner">
                        <div>
                            <h4>Kontakt</h4>
                        </div>
                    </div>
                </footer>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:div">
        <section>
            <xsl:apply-templates/>
        </section>
    </xsl:template>

    <xsl:template match="tei:head[@type = 'main']">
        <h2>
            <xsl:apply-templates/>
        </h2>
    </xsl:template>

    <xsl:template match="tei:head[@type = 'sub']">
        <h3>
            <xsl:apply-templates/>
        </h3>
    </xsl:template>
    
    <xsl:template match="tei:head[@type = 'subsub']">
        <h4>
            <xsl:apply-templates/>
        </h4>
    </xsl:template>

    <xsl:template match="tei:p">
        <p>
            <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="tei:list">
        <ul>
            <xsl:apply-templates/>
        </ul>
    </xsl:template>

    <xsl:template match="tei:item">
        <li>
            <xsl:apply-templates/>
        </li>
    </xsl:template>

    <xsl:template match="tei:label">
        <h5>
            <xsl:apply-templates/>
        </h5>
    </xsl:template>

    <xsl:template match="tei:ref">
        <a href="{@target}">
            <xsl:apply-templates/>
        </a>
    </xsl:template>

    <xsl:template match="tei:gi | tei:att | tei:val | tei:term | tei:file">
        <code>
            <xsl:apply-templates/>
        </code>
    </xsl:template>

    <xsl:template match="tei:ref">
        <a href="{@target}">
            <xsl:apply-templates/>
        </a>
    </xsl:template>

    <xsl:template match="ex:egXML" xmlns:ex="http://www.tei-c.org/ns/Examples">
        <xmp><xsl:copy-of select="node()"/></xmp>
    </xsl:template>
    
    <xsl:template match="text() | @*">
        <xsl:value-of select="."/>
    </xsl:template>

</xsl:stylesheet>
