---
title: "Swiss Household Data Projektsbericht"
subtitle: "Data Processing with R"
author: "Piotr Salustowicz, Kristina Tomic"
date: "2023-04-11"
output: pdf_document
---

\newpage
## 2. Einleitung

### 2.1. Swiss Household Data Projekt

Diese Dokumentation enthält eine ausführliche Beschreibung des Projekts, welches sich mit den Faktoren auseinandersetzt, die mit einer Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 zusammenhängen. Die Covid-19-Pandemie hat seit ihrem Ausbruch im Jahr 2019 das Menschenleben weltweit beeinflusst, nicht nur durch direkte gesundheitliche Konsequenzen, sondern auch durch Auswirkungen auf soziale, wirtschaftliche und psychologische Aspekte. Aus diesem Grund wird das Projekt zur Analyse der Einflussfaktoren auf die Lebenszufriedenheit während dieser aussergewöhnlichen Pandemie im Modul "Data Processing with R" an der ZHAW School of Engineering durchgeführt, um ein besseres Verständnis dieser Einflussfaktoren zu erlangen. 

Das Ziel dieses Projekts besteht darin, mithilfe von aufbereiteten Daten aus den Jahren 2019 und 2020 die allgemeine Lebenszufriedenheit der Befragten vor und während der Pandemie zu untersuchen und mögliche Einflussfaktoren zu identifizieren. Dazu werden demografische und sozioökonomische Variablen berücksichtigt, um ein umfassendes Verständnis der Determinanten der Lebenszufriedenheit während dieser Zeit zu erlangen. Die Datenaufbereitung beinhaltet die Auswertung aller erwachsenen Befragten, die sowohl an der regulären SHP-Befragung im Jahr 2019 als auch an der COVID-19-Befragung im Jahr 2020 teilgenommen haben.
Eine sorgfältige Datenaufbereitung und präzise Analyse sind entscheidend, um wichtige Erkenntnisse über die Auswirkungen von Covid-19 auf die Lebenszufriedenheit der Befragten zu gewinnen. Durch die Durchführung dieses Projekts werden wertvolle Einblicke in die Auswirkungen der Covid-19-Pandemie auf die Lebensqualität gewonnen.

Die vorliegende Projektdokumentation bietet eine umfassende Darstellung der einzelnen Projektphasen, angefangen bei der Konzeption und Planung, über die Datenakquisition, -aufbereitung, -analyse und -qualität bis hin zu den abschliessenden Ergebnissen und Ausblick. Mit dieser Dokumentation soll ein transparenter Einblick in den gesamten Projektablauf gewährt werden, sodass alle Beteiligten und Interessierten die Möglichkeit haben, die Vorgehensweise und Erkenntnisse nachzuvollziehen. Ziel ist es, wichtige Erkenntnisse über die Einflussfaktoren auf die Lebenszufriedenheit während der Covid-19-Pandemie zu gewinnen und so einen Beitrag zur Bewältigung der Krise zu leisten.

\newpage
## 3. Planung / Organisation

### 3.1. Planung

Während der Planungsphase dieses Projekts wurden die anfallenden Aufgaben und Arbeitspakete in mehrere Einzelheiten aufgeteilt und als separate Arbeitsanweisungen organisiert: 

1.	*Datenvertrautheit herstellen*: Um das Projekt effizient aufzubauen, haben sich die Teammitglieder im ersten Schritt intensiv mit den vorliegenden Daten beschäftigt. Dabei haben sie sich auf den Swiss Household Panel Guide konzentriert, um ihr Verständnis für die Erhebung und Strukturierung der Daten zu vertiefen. Insbesondere wurde auf die relevanten Kapitel 1, 2 (ohne 2.6) und 4.1 des SHP-Guides fokussiert sowie kurz und prägnant im Dokument "SHP-Guide Zusammenfassung" zusammengefasst. **[Sprint 1]**

2.	*Planung und Organisation*: In diesem Schritt werden praktische Überlegungen besprochen, um das Vorgehen effizienter zu gestalten. Dazu werden die notwendigen Arbeitsschritte festgelegt und die Rollenverteilung sowie Verantwortlichkeiten klar definiert. **[Sprint 1]**

3.	*Datenmanagement*: Um eine reibungslose Zusammenarbeit zu gewährleisten, erhalten alle involvierten Personen (Teammitglieder und Dozent) Zugriff auf die Dateiverwaltung. Hierfür wird ein GitHub-Repository mit einer übersichtlichen Struktur angelegt. Ebenso erfolgt in diesem Schritt die Datenakquisition. **[Sprint 1]**

4. *Eigene Einflussfaktoren bestimmen*: Drei weitere Einflussfaktoren sollen ermittelt werden, die ebenfalls einen Einfluss auf die allgemeine Lebenszufriedenheit während der Covid-19-Pandemie haben. Die Analyse berücksichtigt die Erweiterung der Einflussfaktoren, um eine ganzheitliche Betrachtung der Zusammenhänge sicherzustellen. **[Sprint 1]**

5. *Datenaufarbeitung*: Dieser Schritt erfordert eine sorgfältige Vorbereitung. Um die vorhandenen Daten für die Analyse nutzen zu können, ist eine gründliche Aufbereitung notwendig. Hierbei müssen die Daten bereinigt und konsolidiert werden, verschiedene Datenquellen müssen zusammengeführt werden und die Datenstrukturen müssen angepasst werden. **[Sprint 1]**

6. *Datenqualität und Plausibilität*: Dieser Schritt beinhaltet die Berechnung und Dokumentation der Anzahl unvollständiger Datensätze pro Variable unter Berücksichtigung von Missing Value Codes sowie auch die vollständigen Datensätze. Des Weiteren sollen die Hauptgründe für Unvollständigkeiten dokumentiert und Empfehlungen ausgesprochen werden, welche Variablen aufgrund vieler Missings möglicherweise nicht berücksichtigt werden sollten. **[Sprint 2]**

7. *Auswertung*: Hier wird die tatsächliche Analyse der Daten durchgeführt, um Verbindungen zwischen den Einflussfaktoren und der Zielgrösse aufzudecken. Die Ergebnisse daraus werden interpretiert und geschildert. **[Sprint 2]**

8. *Abschluss*: In der Projektdokumentation werden abschliessend der Ausblick sowie die Zusammenfassung finalisiert. **[Sprint 3]**

Um den Projektfortschritt zu gewährleisten und die Zusammenarbeit optimal zu koordinieren, findet in regelmässigen Abständen (alle 2-3 Tage) ein Teammeeting statt. Dabei wird der aktuelle Arbeitsstand ausführlich besprochen und mögliche Hindernisse oder Schwierigkeiten werden frühzeitig identifiziert, um sie effektiv zu bewältigen.
\newpage

### 3.2. Organisation 

Im Rahmen des Organisationskapitels ist zu erwähnen, dass eine klare Rollenverteilung und Definition von Verantwortungsbereichen erstellt und umgesetzt wurde, um einen reibungslosen Ablauf des Projekts zu gewährleisten.

#### Rollenverteilung

| Teammitglied | Rollenverteilung | Verantwortungsbereich |
| -------- | -------- | -------- |
| Piotr Salustowicz | Scrum Master & Entwickler | Koordination, Programmierung, Datenvisualisierung |
| Kristina Tomic | Product Owner & Entwichler | Dokumentation, Testing, Datennalyse | 
| Müller Mino | Stakeholder | Bewertung |


## 4. Datenakquisition

Um Zugriff auf die Rohdaten zu erhalten, haben wir beschlossen, dass alle Teammitglieder sich bei "https://www.swissubase.ch/" anmelden. Zur Beschaffung der benötigten Rohdaten zur Beantwortung der Fragestellung und für die erste Datenkontrolle, ob die Daten in R eingelesen werden können, haben wir uns an den Anweisungen des Scrum Masters orientiert und mit SPSS gearbeitet. Um sicherzustellen, dass die Rohdaten einheitlich bei sämtlichen Teammitgliedern vorliegen, haben wir sie in den Ordner "Lagerung Rohdaten" auf GitHub hochgeladen. 


## 5. Datenaufbereitung 

Die Vorgehensweise zur Datenaufbereitung wird in den folgenden Unterkapiteln detailliert beschrieben.

### 5.1. Einlesen und Vorbereitung

Zu Beginn des Projekts wurden die Daten des Swiss Household Panel eingelesen und untersucht, wie sie in R zusammengeführt werden können, um die gewünschten Variablen aus der Aufgabenstellung (Auflistung und Beschreibung der Variablen im Abschnitt "9.2. Inhaltliche Variablen des Datensatzes") in einem neuen Datensatz zu kombinieren.

Um die Vorgehensweise zur Kombination der vorhandenen Datensätze zu veranschaulichen, dient Abbildung 1 "Verknüpfungsvisualisierung", welche zeigt, wie die Datensätze miteinander verknüpft wurden.

#GRAFIK "Verkünpfungsvisualisierung"

Durch die beschriebene Zusammenführung entstand der neue Datensatz "final_data_frame", der für die weiteren Analysen und Visualisierungen verwendet wurde.

### 5.2. Selektieren

Um den gewünschten Datensatz zu erstellen, wurden im zweiten Schritt die benötigten Variablen aus Kapitel "9.2. Inhaltliche Variablen des Datensatzes" aus den entsprechenden Datenquellen selektiert und in einem neuen Data Frame namens "final_data_frame" zusammengeführt.

### 5.3. Erweiterung

Im nächsten Schritt haben wir den Data Frame um drei hypothetische Variablen erweitert, deren Validität im Abschnitt "9.3. Erweiterung des Datensatzes mit drei Zusatzvariablen" beschrieben und deren Datenquelle genannt wird.

### 5.4. Filterung

Eine wichtige Überlegung bei der Filterung war die Altersbeschränkung. Da unser Fokus auf dem Covid-19-Ausbruch und seinen Auswirkungen auf die Bevölkerung lag, haben wir uns entschieden, nur volljährige Personen in unsere Analyse einzubeziehen. Dies wurde durch einen einfachen Filter nach Absprache mit dem Stakeholder auf Basis des numerischen Alters erreicht, ohne weitere Untersuchungen oder Bestimmungen des genauen Geburtsdatums.

Es ist wichtig zu beachten, dass dieser Filter erst am Ende des Datenaufbereitungsprozesses angewendet wurde. Dies ermöglichte es uns, eine umfassende Exploration des Datensatzes durchzuführen und sicherzustellen, dass wir einen umfassenden Überblick haben bei der Wahl der zusätzlichen Variabeln, um die Analyse durchzuführen.

### 5.5. Datenablage

Als letzten Schritt haben wir den neu erstellten Data Frame als SAV-Datei gespeichert, um ihn für zukünftige Analysen einfach wiederverwenden zu können, ohne den gesamten Code erneut ausführen zu müssen. Dazu haben wir den R-Code in einer separaten Datei namens "main_Code.R" gespeichert und im Ordner "Programmiercode" abgelegt. Für die eigentliche Analyse haben wir dann das R-File "Auswertung.R" erstellt und im selben Ordner abgespeichert, wobei wir den erstellten Data Frame unter dem Namen "End_data_frame.sav" im Ordner "Lagerung der Rohdaten" verwendet haben. So konnten wir sicherstellen, dass die Daten sicher und leicht zugänglich gespeichert sind und für künftige Analysen jederzeit verwendet werden können. Im README.md in unserem GitHub-Repository finden Sie einen Überblick über die verschiedenen Ordner und deren Inhalte.


## 6. Datenquilität / Plausibilisierung

In diesem Abschnitt geht es darum, die Qualität des vorliegenden Datensatzes zu analysieren und zu bewerten. Dazu werden zunächst die unvollständigen Datensätze untersucht und dokumentiert. Dabei werden alle Missing Value Codes wie 'other error', 'filter error' usw. als unvollständig betrachtet. Ziel ist es, die Anzahl unvollständiger Datensätze für jede Variable zu berechnen und zu dokumentieren. Auf Basis dieser Analyse werden Empfehlungen ausgesprochen, welche Variablen aufgrund vieler Missing Values möglicherweise nicht berücksichtigt werden sollten und inwiefern die Datenqualität für die geplante Auswertung ausreichend ist.

### 6.1. Überprüfung der Datenintegrität: Konvertierung von Factor- zu Numerical-Dataframe und Fehleranalyse 


```r
# attributes(final_data_frame$"SPALTENNAME")$labels 
```

Der oben gezeigte Code wurde auf alle Spalten des Datenrahmens angewendet, um festzustellen, dass alle fehlerhaften Einträge als Faktor-Wert in Form einer negativen Zahl vorliegen. Dadurch können wir den Faktor-Datenrahmen in eine numerische Form umwandeln und überprüfen, ob es Fehler bei der Datenerfassung oder -transformation durch den Provider gab.

Bei der Überprüfung stellte sich heraus, dass in den Spalten "AGE" und "HIGHEST_EDUCATION_REACHED" tatsächlich negative Werte als Faktoren vom Provider erfasst wurden. Diese wurden jedoch aus unserem Datensatz herausgefiltert und sollte keine Fehler beinhaltet, wenn wir davon ausgehen, dass die befragten Personen die Daten wahrheitsgemäss angegeben haben. Dies ist in Abbildung 2 dargestellt.


```r
if (!require("rstudioapi")) {
  install.packages("rstudioapi")
  library("rstudioapi")
}
```

```
## Loading required package: rstudioapi
```

```r
setwd(dirname(getActiveDocumentContext()$path))
source("Auswertung.R")
```

```
## Loading required package: tidyverse
```

```
## -- Attaching core tidyverse packages ------------------------ tidyverse 2.0.0 --
## v dplyr     1.1.0     v readr     2.1.4
## v forcats   1.0.0     v stringr   1.5.0
## v ggplot2   3.4.1     v tibble    3.1.8
## v lubridate 1.9.2     v tidyr     1.3.0
## v purrr     1.0.1     
## -- Conflicts ------------------------------------------ tidyverse_conflicts() --
## x dplyr::filter() masks stats::filter()
## x dplyr::lag()    masks stats::lag()
## i Use the ]8;;http://conflicted.r-lib.org/conflicted package]8;; to force all conflicts to become errors
## Loading required package: foreign
## 
## Loading required package: gridExtra
## 
## 
## Attaching package: 'gridExtra'
## 
## 
## The following object is masked from 'package:dplyr':
## 
##     combine
## 
## 
## `summarise()` has grouped output by 'variable'. You can override using the `.groups` argument.
## `summarise()` has grouped output by 'variable'. You can override using the `.groups` argument.
```

```
## Warning in geom_histogram(stat = "count"): Ignoring unknown parameters:
## `binwidth`, `bins`, and `pad`
```

```
## Warning: The `<scale>` argument of `guides()` cannot be `FALSE`. Use "none" instead as
## of ggplot2 3.3.4.
```

```
## `summarise()` has grouped output by 'FINANCIAL_PROBLEMS_Y'. You can override
## using the `.groups` argument.
```

![](Praktikum_2_files/figure-latex/unnamed-chunk-2-1.pdf)<!-- --> 

```r
fehlermeldungsgrafik()
```

```
## `summarise()` has grouped output by 'variable'. You can override using the
## `.groups` argument.
```

![](Praktikum_2_files/figure-latex/unnamed-chunk-2-2.pdf)<!-- --> 

### 6.2. Vorhandene und fehlende Werte in jeder Faktorvariable

Die Abbildung 3 zeigt, ob in unserem Datensatz fehlende Werte vorhanden sind. Wir haben festgestellt, dass es keine fehlenden Werte bei den Faktoren Alter (AGE), Kanton (CANTON), Geschlecht (SEX) und Arbeitslosigkeit zwischen 2015 und 2019 (UNEMPLOYED) gibt. Daher können wir mit Sicherheit sagen, dass diese Faktoren für unsere weitere Analyse verwendet werden können.

Die Datenüberprüfung, welche in der Abbildung 3 visualisiert wird, gibt zu erkennen, dass die Faktoren Coronainfektionen (CORONA_INFECTION), höchster Bildungsgrad (HIGHEST_EDUCATION_REACHED), Haushaltsgröße (HOUSEHOLD_SIZE), Beziehungsstatus (RELATIONSHIP_STATUS) und Änderung der Arbeitssituation (WORKINGCONDITION_CHANGE) nur wenige fehlende Werte aufweisen. Hingegen zeigen die finanziellen Problematiken (FINANCIAL_PROBELMS_Y) und das jährliche Netto-Haushaltseinkommen pro Haushaltsmitglied (Y-INCOME_MEMBER) einen etwas höheren Anteil von etwas mehr als 5% an fehlenden Werten auf. Allerdings ist dieser relative Anteil geringfügig und die Variablen können dennoch für die Analyse verwendet werden.

Der Faktor Heimarbeit (WORKS_FROM_HOME) weist mit einem Anteil von 44,28 % an fehlenden Werten ein erhebliches Problem auf. Eine Analyse dieses Faktors würde aufgrund des hohen Anteils fehlender Daten zu ungenauen Ergebnissen führen. Deshalb ist es ratsam, diesen Faktor nur unter strenger Berücksichtigung und möglicherweise mit speziellen Methoden zu analysieren, um Verzerrungen zu minimieren.

# ABBILDUNG 3 - fehlanzeige()

### 6.3. Plausibilität der Daten

In diesem Abschnitt geht es darum, die Geschlechts-, Alters- und Kantonsverteilungen der vorliegenden Daten zu überprüfen und zu vergleichen, ob ein bestimmtes Geschlecht, eine Altersgruppe oder ein Kanton unter- oder überrepräsentiert ist. Hierzu werden grafische Darstellungen verwendet und mit den Daten des Bundesamts für Statistik verglichen. Zudem wird untersucht, ob sich die Verteilungen verändern, wenn die Befragten mit fehlenden Werten entfernt werden.

### 6.3.1. Geschlechtsverteilung

Bei einem Vergleich unserer Daten mit den Geschlechterdaten des Bundesamtes für Statistik fällt auf, dass bei uns ein höherer Frauenanteil von 55% vorliegt, während beim BfS das Verhältnis von Männern und Frauen relativ ausgeglichen ist (50:50). Dies wird durch Abbildung 4 veranschaulicht. 

# ABBILDUNG 4 - geschlechterverteilung_plot()

### 6.3.2. Altersgruppe

# ABBILDUNG 5 -  ALTERSGRUPPEN

In Abbildung 5 ist deutlich erkennbar, dass der Datensatz des Bundesamts für Statistik (BfS) wesentlich umfangreicher ist als unserer. Beide Datensätze haben ihren Schwerpunkt in der Altersgruppe zwischen 50 und 60 Jahren. Auffällig ist, dass in beiden Datensätzen keine Personen über 100 Jahren zu finden sind, was möglicherweise auf eine maximale Altersgrenze bei der Datenerhebung hinweist. Im Vergleich zu unseren Daten weist der Datensatz des BfS eine breitere Spanne im Alter von 0 bis 25 Jahren auf, da unsere Daten erst ab einem numerischen Wert von 18 beginnen. Unsere Daten zeigen eine rechtsschiefe Verteilung, während der Datensatz des BfS eher eine linksschiefe Verteilung aufweist.

### 6.3.3. Kanton

Beim genauen Betrachten der Daten fällt schnell auf, dass die einwohnerreichsten Kantone wie Zürich, Bern, Waadt und Aargau in in unserem Datensatz überrepräsentiert sind. Hingegen sind Kantone mit einer geringeren Einwohnerzahl deutlich unterrepräsentiert. Dieser Sachverhalt wird auch in Abbildung 6 deutlich, die die Verteilung der Kantone in unserem Datensatz mit derjenigen des Bundesamts für Statistik vergleicht. Es ist ersichtlich, dass die Kantone Glarus, Obwalden, Jura, Nidwalten, Uri und Appenzell-Innerrhoden in beiden Datensatz kaum vertreten sind, während die Kantone Zürich und Bern einen relativ hohen Anteil aufweisen. Dies könnte darauf hindeuten, dass bei der Erhebung der Daten eine Stichprobenauswahl getroffen wurde, die sich an der Einwohnerzahl der Kantone orientiert hat.

# ABBILDUNG 6 _ KANTON

## 7. Auswertung / Diskussion

Im folgenden Abschnitt werden die Ergebnisse der Datenanalyse präsentiert, um einen Einblick in die untersuchten Daten zu geben. Die Datenanalyse wurde durchgeführt, um die Faktoren zu untersuchen, die die Lebenszufriedenheit während der Corona-Krise beeinflussen. Dabei werden zunächst univariate Analysen durchgeführt, um die Einflussfaktoren auf die Daten zu identifizieren und zu visualisieren, wie sie die Lebenszufriedenheit nach der Corona-Krise beeinflussen. Auf diese Weise können die Merkmale und Charakteristika der Daten genauer untersucht werden. 

In der multivariaten Analyse wurden die verschiedenen Faktoren miteinander verknüpft, um festzustellen, welche Faktoren einen signifikanten Einfluss auf die Lebenszufriedenheit haben. Hierbei wurden auch mögliche Wechselwirkungen zwischen den Faktoren untersucht.

Die Ergebnisse der Datenanalyse liefern wertvolle Erkenntnisse darüber, welche Faktoren die Lebenszufriedenheit in Zeiten von Krisen beeinflussen können. Diese Erkenntnisse können dazu beitragen, gezielte Massnahmen zu entwickeln, um die Lebenszufriedenheit zu fördern und damit auch das Wohlbefinden und die psychische Gesundheit von Menschen in Krisenzeiten zu verbessern.

### 7.1. Eindimensionale Visualisierungen

Zuallererst möchten wir untersuchen, ob sich die Lebenszufriedenheit der erwachsenen Teilnehmerinnen und Teilnehmer im Verlauf der Corona-Pandemie verändert hat. Hierfür dient uns Abbildung 7 als grafische Darstellung zur Analyse. Es zeigt sich, dass die Mehrheit der Befragten keine signifikante Veränderung in ihrer Lebenszufriedenheit erlebt hat. Allerdings gaben knapp 1'750 Teilnehmerinnen und Teilnehmer an, dass sich ihre Lebenszufriedenheit verschlechtert hat. Interessanterweise konnten jedoch mehr als 1'500 Befragte eine Verbesserung ihrer Lebenszufriedenheit feststellen, trotz der aussergewöhnlichen Krise.

# Abbildung 7 - zufriedenheit_hist()

Im Rahmen der multivariaten Analyse werden wir diese Angaben mit weiteren Faktoren verknüpfen, um mögliche Ursachen und Zusammenhänge aufzudecken und um ein umfassendes Bild der Faktoren zu erhalten, die die Lebenszufriedenheit beeinflussen.



## 8. Ausblick 

\newpage
## 9. Anhang

### 9.1. Beschreibung der Variablen im Datensatz

Um unsere Forschungsfrage beantworten zu können, haben wir zehn inhaltliche Variablen als Bedingung für das Projekt festgelegt. Diese können einen Einfluss auf die allgemeine Lebenszufriedenheit haben und sind im Abschnitt "9.2. Inhaltliche Variablen des Datensatzes" detailliert beschrieben. Zusätzlich haben wir drei weitere Variablen identifiziert, die ebenfalls einen Einfluss auf die Veränderung der allgemeinen Lebenszufriedenheit seit Beginn der Verbreitung von Covid-19 haben. Eine ausführliche Beschreibung sowie die Begründung zur Wahl der Variablen zur Erweiterung finden Sie im Abschnitt "9.3. Erweiterung des Datensatzes mit drei Zusatzvariablen".

### 9.2. Inhaltiche Variablen des Datensatzes

| Index |Bezeichnung | Beschreibung | Datenquelle |
|-- | -----------| ----------- | ---------- |
| 1 | SATISFACTION_CHANGE | Änderung der allgemeinen Lebenszufriedenheit von 2019 auf 2020 (schlechter, gleich, besser) | SHP_Covid_USER/C20PC44 & SHP19_P_USER/P19C44 |
| 2 | SEX | Geschlecht des/der Befragten | SHP_Covid_USER/C20SEX |
| 3 | AGE | Alter des/der Befragten | SHP19_P_USER/AGE19 |
| 4 | CANTON | Kanton des Wohnortes des/der Befragten |  SHP19_H_USER/CANTON19 |
| 5 | RELATIONSHIP_STATUS | Beziehungsstatus des/der Befragten (in eienr Beziehung, nicht in einer Beziehung) | SHP_Covid_USER/C20D29 |
| 6 | WORKINGCONDITION_CHANGE | Kurzfristige Änderung der Arbeitssituation des/der Befragten nach Pandemiebeginn (ja = wurde Arbeitslos, Kurzarbeit, arbeitet weniger z.B. wegen Kinderbetreuung, eigenes Geschäft ist direkt von Pandemie betroffen, sonst nein)| SHP_Covid_USER/C20W01, -/C20W02a, -/C20W02b, -/C20W03a, -/C20W03b & -/C20W03c |
| 7 | CORONA_INFECTION | Corona Infektion selbst oder in der Umgebung (nein, ja) | SHP_Covid_USER/C20C01 |
| 8 | Y_INCOME_MEMBER |Jährliches Netto-Haushaltseinkommen pro Haushaltsmitglied | SHP19_H_USER/I19HTYN & -/NBPERS19 |
| 9 | FINANCIAL_PROBLEMS_Y | Finanzielle Probleme in der Jugend | SHP_SO/P..O58 |
| 10 | UNEMPLOYED | War Person mindestens einmal Arbeitslos zwischen 2015 und 2019? | SHP19_P_USER/I19UNEY, SHP18_P_USER/I18UNEY, SHP17_P_USER/I17UNEY, SHP16_P_USER/I16UNEY & SHP15_P_USER/I15UNEY |

\newpage
### 9.3. Erweiterung des Datensatzes mit drei Zusatzvariablen

Der Datensatz wurde um drei zusätzliche Faktoren erweitert, welche im Folgenden näher erläutert werden. Der Datensatz wurde um drei zusätzliche Faktoren erweitert, welche im Folgenden näher erläutert werden. Die Wahl dieser Einflussfaktoren basiert auf ihrer Relevanz und Bedeutung für die Untersuchung.

| Index | Bezeichnung | Beschreibung | Datenquelle |
|-- | -----------| ----------- | ---------- |
| 11 | HOUSEHOLD_SIZE | Die Grösse des Haushaltes in dem der/die Befragte lebt | SHP_Covid_USER/C20HHSIZE |
| 12 | WORKS_FROM_HOME | Arbeitet die Person von Zuhause aus ? | SHP_Covid_USER/C20W02c & -/C20W03d |
| 13 | HIGHEST_EDUCATION_REACHED | Höchster Bildungsabschluss des/der Befragten | SHP19_P_USER/EDUGR19 |

**HOUSEHOLD_SIZE**: Die Auswirkungen der Haushaltsgrösse auf die Lebenszufriedenheit nach Corona sind komplex und können sowohl positiv als auch negativ sein. Eine grössere Haushaltsgrösse kann zu mehr sozialer Unterstützung führen, aber auch zu höherem Stress und Sorgen um die Gesundheit. Weitere Faktoren können auch eine Rolle spielen, wie z.B. der verfügbare Platz und die Privatsphäre. Es ist wichtig zu beachten, dass die Auswirkungen dieser Variablen auf die Lebenszufriedenheit komplex sein können und von vielen individuellen und gesellschaftlichen Faktoren abhängen. 

**WORKS_FROM_HOME**: Während der COVID-19-Pandemie hat das Arbeiten von zu Hause aus zugenommen und beeinflusst die Lebenszufriedenheit sowohl positiv als auch negativ. Es kann zu besserer Work-Life-Balance und Flexibilität führen, aber auch zu Isolation und Schwierigkeiten bei der Trennung von Arbeit und Privatleben. Die Auswirkungen hängen von verschiedenen Faktoren ab.

**HIGHEST_EDUCATION_REACHED**: Ein höherer Ausbildungsgrad kann zu besseren Jobs und höherem Einkommen führen, was die Lebenszufriedenheit steigern kann. Menschen mit höherem Bildungsgrad haben möglicherweise auch bessere Gesundheitskompetenz und können besser mit den Herausforderungen der Pandemie umgehen. Allerdings können sie auch unter höherem Stress leiden und Isolation erfahren. Der genaue Einfluss des Ausbildungsgrads auf die Lebenszufriedenheit nach der Pandemie ist schwer vorherzusagen, da viele Faktoren eine Rolle spielen werden.

