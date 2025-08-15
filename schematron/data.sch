<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2"
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process"
    xmlns="http://purl.oclc.org/dsdl/schematron">
    <ns uri="http://www.tei-c.org/ns/1.0" prefix="tei"/>
    
    <pattern>
        <rule context="//tei:title">
            <assert test="matches(., '.+, (([1-3]?[0-9]\. [A-Z][a-zäöü]+ [0-9?]{4})|(Datum unbekannt)|([0-9?]{4}))')"/>
        </rule>
    </pattern>
    
</schema>