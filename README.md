# Praktikum 2
## Swiss Household Data

Dieses Projekt wird im Rahmen des Moduls "Data Processing with R" an der ZHAW School of Engineering durchgeführt. Ziel ist die Aufbereitung der Daten des Swiss Household Panels (SHP) für die follegnde Fragestellung:

***Welche Faktoren stehen mit einer Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 in Beziehung?***

Hierfür sollen die Daten aller erwachsenen Befragten aufbereitet werden, die sowohl an der regulären SHP-Befragung im Jahr 2019 als auch an der COVID-19-Befragung im Jahr 2020 teilgenommen haben. Die sorgfältige Datenaufbereitung und präzise Analyse sind entscheidend, um wichtige Erkenntnisse über die Auswirkungen von Covid-19 auf die Lebenszufriedenheit der Befragten zu gewinnen. Durch die Durchführung dieses Projekts werden wertvolle Einblicke in die Auswirkungen der Covid-19-Pandemie auf die Lebensqualität gewonnen.

------
## Planung, Datenakquisition und Einlesen der Daten

### 1. Plannung
1. Wir haben beschlossen uns zunächst intensive mit den vorliegenden Daten auseinanderzusetzen. Hierfür haben wir uns auf den Swiss Household Panel Guide konzentriert, um unser Verständnis für die Erhebung und Strukturierung der Daten zu vertiefen. Wir haben uns dabei auf die relevanten Kapitel 1, 2 (ohne 2.6) und 4.1 des SHP-Guides fokussiert und diese kurz und prägnant zusammengefasst.

2. Im Anschluss daran wurde ein Team-Meeting einberufen, um unsere Überlegungen zum praktischen Vorgehen zu besprechen. Dabei wurden notwendige Arbeitsschritte festgelegt und die Rollenverteilung sowie Verantwortlichkeiten klar definiert. Für eine detaillierte Beschreibung des Vorgehens, verweisen wir auf die folgenden Abschnitte: "Rollenverteilung", "Datenaufbereitung" und ""

3. Im selben Team-Meeting haben wir uns auch gemeinsam die Dateiverwaltung angesehen. Hierfür haben wir ein GitHub-Repository angelegt, auf das sowohl die Teammitglieder als auch der Dozent zugreifen können. Zudem haben wir das grobe Dateiverzeichnis angelegt. Im nächsten Schritt haben wir die Rohdaten zur Analyse und der dazugehörige Programmiercode hochgeladen. Ebenso wurde der Grundstein für die Dokumenation gesetzt.

### 2. Datenakquisition

Um Zugriff auf die Rohdaten zu erhalten, wurden alle Teammitglieder beauftragt, sich bei "https://www.swissubase.ch/" anzumelden. Für die Beschaffung der benötigten Rohdaten zur Beantwortung der Fragestellung sowie für die erste Datenkontrolle, ob die Daten in R eingelesen werden können, haben wir die Anweisungen des Scrum Masters befolgt und mit SPSS Daten gearbeitet.

### 3. Eigene Einflussfaktoren bestimmen

Um unsere Forschungsfrage beantworten zu können, haben wir zehn inhaltliche Variablen als Bedingung für das Projekt festgelegt. Diese können einen Einfluss auf die allgemeine Lebenszufriedenheit haben und sind im Abschnitt "Beschreibung der Variablen im Datensatz" detailliert beschrieben. Zusätzlich haben wir drei weitere Variablen identifiziert, von denen wir glauben, dass sie ebenfalls einen Einfluss auf die Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 haben. Eine ausführliche Beschreibung sowie die Begründung zur Wahl der Variablen zur Erweiterung finden Sie im Abschnitt "Erweiterung des Datensatzes um drei weitere Variablen".

------
## Rollenverteilung

| Teammitglied | Rollenverteilung | Verantwortungsbereich |
| -------- | -------- | -------- |
| Piotr Salustowicz | Scrum Master |Koordination + Programmierung |
| Kristina Tomic | Teammitglied | Dokumentation + Testing | 

------
## Beschreibung der Variablen im Datensatz

| Bezeichnung | Beschreibung |
| -------- | -------- | 
| 1 | Änderung der allgemeinen Lebenszufriedenheit von 2019 auf 2020 (schlechter, gleich, besser) |
| 2 | Geschlecht |
| 3 | Alter |
| 4 | Kanton |
| 5 | Beziehungsstatus (in eienr Beziehung, nicht in einer Beziehung) |
| 6 | Kurzfristige Änderung der Arbeitssituation nach Pandemiebeginn (ja = wurde Arbeitslos, Kurzarbeit, arbeitet weniger z.B. wegen Kinderbetreuung, eigenes Geschäft ist direkt von Pandemie betroffen, sonst nein)|
| 7 | Corona Infektion (nein, ja) |
| 8 | Jährliches Netto-Haushaltseinkommen pro Haushaltsmitglied |
| 9 | Finanzielle Probleme in der Jugend |
| 10 | War Person mindestens einmal Arbeitslos zwischen 2015 und 2019? |


### Erweiterung des Datensatzes mit drei weiteren Variablen
| Bezeichnung | Beschreibung |
| -------- | -------- | 
| 11 | NA (C20HHSIZE) |
| 12 | NA (C20W02c)|
| 13 | NA |

------

# Datenaufbereitung 

Die Aufbereitung der Daten bestand aus 4 Hauptschritten. 

- 1. Der erste Schritt bestand darin, die Daten einzulesen und sich vertraut zu machen, wie man die Daten in R zusammenführen kann.

- 2. Schritt Zwei bestand aus dem Erstellen des angegebenen 10-Variablen-Data-Frames. Hierbei gab es einige zusätzliche Erkenntnisse/Entscheidungen, die wir in den folgenden Absätzen besprechen werden.


- 3. Der nächste Schritt bestand darin, den Data Frame um unsere hypothetischen Variablen zu erweitern, deren Validität wir in den nächsten Abschnitten ansprechen werden (Die Hypothese, weshalb wir diese ausgewählt haben, sehen Sie im vorherigen Abschnitt). Bei der Erstellung der neuen Variablen haben wir folgende Erkenntnisse gewonnen:


- 4. Zum Abschluss haben wir den neu erstellten Data Frame als CSV-Datei gespeichert, um ihn für zukünftige Analysen leichter einlesen zu können, ohne jedes Mal den gesamten Code neu zu laden. Wir haben dabei zwei Codes erstellt: "Aufbereitung.r" für die Datenaufbereitung und "Analyse.r" für die eigentliche Analyse.
