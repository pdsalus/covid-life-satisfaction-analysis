# Praktikum 2
## Swiss Household Data

Dieses Projekt wird im Rahmen des Moduls "Data Processing with R" an der ZHAW School of Engineering durchgeführt. Ziel ist die Aufbereitung der Daten des Swiss Household Panels (SHP) für die follegnde Fragestellung:

***Welche Faktoren stehen mit einer Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 in Beziehung?***

Hierfür sollen die Daten aller erwachsenen Befragten aufbereitet werden, die sowohl an der regulären SHP-Befragung im Jahr 2019 als auch an der COVID-19-Befragung im Jahr 2020 teilgenommen haben. Die sorgfältige Datenaufbereitung und präzise Analyse sind entscheidend, um wichtige Erkenntnisse über die Auswirkungen von Covid-19 auf die Lebenszufriedenheit der Befragten zu gewinnen. Durch die Durchführung dieses Projekts werden wertvolle Einblicke in die Auswirkungen der Covid-19-Pandemie auf die Lebensqualität gewonnen.

------
## Planung, Datenakquisition und Einlesen der Daten

### 1. Plannung
1. Wir haben beschlossen uns zuerst mit den daten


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
| 11 | NA |
| 12 | NA |
| 13 | NA |

------

# Datenaufbereitung 

Die Aufbereitung der Daten bestand aus 4 haupt Schritten.

- 1. Der erste Schritt war die Daten einzuläsen und sich vertraulichmachen, wie man die Daten in R zusammen füren kann.

- 2. Schritt Zwei bestand aus dem erstellen der angegebenenen 10 Variablen Data Frame hierbei gab es einige zusätzlichen erkäntinise/entscheidungen die wir in den volgenden absetzten bespärechn:


- 3. Der nächte Schrit bestand auss dem erweitern des Data Frame, umunsere hypoterischen Variabelen, deren validität wir in den nächsten abschnitten ansprechen weren. (Die Hypotese wieso diese ausgewählt worden sind, sehen in den vorherigen Abschitt.) Bei der Erstellung der neuen Variaben gab es folgende erkäntinsse:


- 4. Finaler weise haben wir das neu erstelle Data Frame als CSV abgegspeichert, so dass man dieses für die Analiesen nur noch einläsen muss und nich jedesmahl den ganzen code einläsen muss. (Hierbei gibt es 2 Codes, der erste ist der Code "Aufbereitung.r" und danach für die analyse ist der Code "Analyse.r".)
