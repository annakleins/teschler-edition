<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2"
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process"
    xmlns="http://purl.oclc.org/dsdl/schematron">
    <ns uri="http://www.tei-c.org/ns/1.0" prefix="tei"/>
    
    <pattern>
        <rule context="//tei:listPlace/tei:place">
            <assert test="starts-with(@xml:id, 'o_')"/>
        </rule>
        
        <rule context="//tei:listPerson/tei:person">
            <assert test="starts-with(@xml:id, 'p_')"/>
        </rule>
     
        <rule context="//tei:listOrg/tei:org">
            <assert test="starts-with(@xml:id, 'org_')"/>
        </rule>
    </pattern>
    
    <pattern>
        <rule context="//tei:idno">
            <assert test="count(//tei:idno[text() = current()/text()]) = 1"/>
        </rule>
    </pattern>
</schema>