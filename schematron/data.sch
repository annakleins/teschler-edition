<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2"
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process"
    xmlns="http://purl.oclc.org/dsdl/schematron">
    <ns uri="http://www.tei-c.org/ns/1.0" prefix="tei"/>
    
    <pattern>
        <rule context="//tei:title">
            <assert test="matches(., '.+, (([1-3]?\d\. [A-Z][a-zäöü]+ \d{4})|(Datum unbekannt)|(\d{4}))')"/>
        </rule>
    </pattern>
    
</schema>