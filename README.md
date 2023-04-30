# Praktikum 2


## Beschreibung

Das Swiss Household Data Projekt untersucht die Faktoren, die mit einer Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 zusammenhängen. Das Ziel des Projekts besteht darin, mithilfe von aufbereiteten Daten aus den Jahren 2019 und 2020 die allgemeine Lebenszufriedenheit der Befragten vor und während der Pandemie zu untersuchen und mögliche Einflussfaktoren zu identifizieren. Die vorliegende Projektdokumentation bietet eine umfassende Darstellung der einzelnen Projektphasen und soll einen transparenten Einblick in den gesamten Projektablauf gewähren, um wichtige Erkenntnisse über die Einflussfaktoren auf die Lebenszufriedenheit während der Covid-19-Pandemie zu gewinnen und so einen Beitrag zur Bewältigung der Krise zu leisten.


## Anforderungen: 

- R: Das Projekt wird im Modul "Data Processing with R" an der ZHAW School of Engineering durchgeführt, was bedeutet, dass R als Programmiersprache für die Datenverarbeitung und -analyse verwendet wird. Um an dem Projekt teilzunehmen oder es nachzuvollziehen, sollten die Nutzer daher Grundkenntnisse in R haben.
- Daten: Das Projekt erfordert Zugriff auf die aufbereiteten Daten aus den Jahren 2019 und 2020, die für die Analyse der Lebenszufriedenheit der Befragten verwendet werden.


## Abhängigkeiten:

- SHP-Befragung: Das Projekt basiert auf Daten aus der Swiss Household Panel (SHP)-Befragung. Daher hängt das Projekt von der Durchführung dieser Befragungen ab, um die notwendigen Daten für die Analyse zu erhalten.
- COVID-19-Befragung: Das Projekt erfordert auch Zugang zu den Daten aus der COVID-19-Befragung im Jahr 2020, um die Auswirkungen der Pandemie auf die Lebenszufriedenheit der Befragten zu untersuchen.
- Datenakquisition und -aufbereitung: Um das Projekt durchzuführen, müssen die Daten aus der  Quellen akquiriert und aufbereitet werden, um sie für die Analyse vorzubereiten. Daher hängt das Projekt von der Fähigkeit und Effizienz der Datenakquisition und -aufbereitung ab.


## Konfigurationseinstellungen:

Für eine reibungslose Ausführung des R-Projekts sind bestimmte Konfigurationseinstellungen erforderlich. Zunächst benötigen Sie die R Studio-Umgebung, um das Projekt auszuführen. Darüber hinaus müssen Sie sicherstellen, dass die benötigten Pakete installiert sind, oder möglich sind zu installieren. Hier finden Sie eine Liste der R-Pakete, die beim Ausführen der Skripte automaitsch installiert werden:

- "tidyverse"
- "haven"
- "foreign"
- "rstudioapi"
- "gridExtra"


## Grundstruktur

Im Ordner "Programmiercode" finden Sie:

- main_code.R: Dieses Skript enthält den Code zur Datenaufbereitung.
- Auswertung.R: Mit diesem Skript können Sie Grafiken für die Datenauswertung generieren.
- Praktikum_2.Rmd: Dieses R Markdown-Dokument enthält die Arbeitsdokumentation und erzeugt das PDF-Dokument.

Im Ordner "Lagerung der Rohdaten" befinden sich die verwendeten Datensätze des Swiss Household Panels (SHP) für das Projekt sowie der Datensatz "End_data_frame.sav". Letzterer wird durch main_code.R generiert und enthält den bereinigten Datensatz zur Analyse, sodass der Aufbereitungscode nicht jedes Mal ausgeführt werden muss.

Der Ordner "Dokumentation" enthält:

- Eine Zusammenfassung des SHP-Guides (um sich mit der Datenerhebung vertraut zu machen).
- Eine Visualisierung der Verknüpfungen (Verknüpfungsvisualisierung.png), die zeigt, wie die Datensätze zusammengeführt wurden.


## Anweisungen zum Starten

Um den Code zu nutzen, begeben Sie sich in den Ordner "Programmiercode" und starten Sie die R-Datei "main_code.R". Diese Datei beinhaltet die vollständige Datenaufbereitung. Anschliessend können Sie die R-Datei "Auswertungen.R" im gleichen Ordner ausführen, um die Datenanalyse durchzuführen und interessante Grafiken zu erstellen. Wenn Sie weitere Informationen benötigen, empfehlen wir Ihnen, den Projektbericht "Praktikum_2.Pdf" im Ordner "Programmiercode" zu lesen oder selbst eine PDF-Datei mit "Praktikum_2.Rmd" zu generieren. Bei Fragen oder Unklarheiten wenden Sie sich bitte an die Entwickler. Die Kontaktinformationen sind unten aufgeführt. 

## Eine Liste der Hauptfunktionen und Features
Die Liste der Hauptfunktionen und Features beinhaltet unter anderem die Möglichkeit zur Transformation der Ursprungsdaten. Hierbei werden die Daten durch Filterung, Selektion und Umbenennung in eine neue und vereinfachte Struktur überführt. Zudem ermöglicht die Software eine visuelle Analyse der Datenqualität, um mögliche Fehler und Unstimmigkeiten aufzudecken. Ein weiteres Highlight ist die Visualisierung der einzelnen Datensätze im Enddatensatz durch uni- und bivariate Grafiken. So können Zusammenhänge und Trends schnell und übersichtlich dargestellt werden.


## Lizenzinformationen und Urheberrechtshinweise

Die in diesem Projekt verwendeten Daten sind urheberrechtlich geschützt von Swiss Household Panel (SHP). Um diese Daten verwenden zu können, müssen Sie sich zuerst auf der Website "https://www.swissubase.ch/" anmelden und die Daten herunterladen.

Die Datensätze, die für die Entwicklung dieses Projekts verwendet wurden, befinden sich im Ordner "Lagerung Rohdaten". Bitte beachten Sie, dass diese Datensätze nur für den Gebrauch durch die Entwickler gedacht sind und nicht für andere Zwecke verwendet werden sollten.

Dieses Projekt und sämtliche Inhalte gehören der ZHAW School of Engineering und den Entwicklern und wurde als Projekt für das Modul "Data Processing with R" gestartet.


## Kontaktinformationen:

| Teammitglied | Rollenverteilung | Verantwortungsbereich | E-Mailadresse |
| -------- | -------- | -------- | -------- |
| Piotr Salustowicz | Scrum Master & Entwickler | Koordination, Programmierung, Datenvisualisierung | saluspio@students.zhaw.ch |
| Kristina Tomic | Product Owner & Entwichler | Dokumentation, Testing, Datennalyse | tomickri@students.zhaw.ch |
| Müller Mino | Stakeholder | Bewertung | xmu5@zhaw.ch |
