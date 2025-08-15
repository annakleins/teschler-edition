# teschler-edition

Repository für das **Projektseminar PT im Sommersemester 2025** 

Projekt: **Teschler-Edition**

Dieses Repository dokumentiert den aktuellen Projektstand für die Edition der Texte des Teschler-Konvoluts. Es enthält eine Auswahl an TEI-Dokumenten, die weitgehend fertig sind.  
Die ODD-Datei und die Listen-Dateien (Orte, Personen, Organisationen) sowie die Taxonomie und Schematron-Regeln werden regelmäßig aktualisiert.

## Ordnerstruktur

- `data/` enthält TEI-kodierte einzelne Schriftstücke -- ein TEI-Dokument entspricht einem Text.
  - Die Dateinamen basieren auf der übernommenen Benennung und Ordnung in der Auffindungsreihenfolge des Konvoluts.
    - Beispiel: `0021_0022.xml` setzt sich aus Datei 0021 und 0022 zusammen, die gemeinsam ein Schriftstück ergeben (Vorder- und Rückseite).
- `lists/` enthält Dateien für Listen von Organisationen, Orten und Personen, auf deren Einträge in den TEI-Dokumenten verwiesen wird.
  - `org.xml`: Organisationen
  - `orte.xml`: Orte
  - `personen.xml`: Personen
  - sowie eine projektspezifische Taxonomie für Kategorien zur Texttypenzuordnung: `texttypes-tax.xml`
- `odd/` enthält eine ODD zur Dokumentation von Editionsentscheidungen. In Arbeit, wird kontinuierlich aktualisiert.
- `schema/` enthält projektspezifisches Schema, das auf ODD basiert.
- `schematron/` enthält zwei Dateien mit Schematron-Regeln zur Validierung der TEI-kodierten Dokumente:
  - `data.sch`: enthält Schematron-Regeln für die kodierten Schriftstücke in `data/`.
  - `lists.sch`: enthält Schematron-Regeln für die ENtitätslisten in `lists/`.
- `wp/` enthält für das geplante User Interface:
  - `img/`: Digitalisate der Handschriften als png-Dateien (hier zwei Bilder zu Präsentationszwecken enthalten)
  - `output-html/`: Auswahl an durch XSLT generierte HTML-Seiten für eine statische Präsentation
  - `teschler.css`: Stylesheet
  
---

Die Digitalisate, Transkriptionen sowie zahlreiche Metadaten zu den Dokumenten basieren auf der folgenden Edition:

[*Wessely, Christian / Knappitsch, Evelyn, 2015, Der Fall Ludwig Teschler. Ein zufällig aufgefundenes Handschriftenkonvolut und die Rekonstruktion eines Magiedeliktes im 17.
Jahrhundert, Graz: Katholisch-Theologische Fakultät der Universität Graz.*](https://unipub.uni-graz.at/urn:nbn:at:at-ubg:3-2582)  
ISBN: 9783950362428  
URN: urn:nbn:at:at-ubg:3-2582  

Transkriptionen des Originalmaterials und Identifizierung der beteiligten Hände: Veronika Drescher



