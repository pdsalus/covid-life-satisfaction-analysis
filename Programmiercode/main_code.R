# Pakete installieren und laden----
if (!require("tidyverse")) {
  install.packages("tidyverse")
  library("tidyverse")
}
if (!require("haven")) {
  install.packages("haven")
  library("haven")
}
if (!require("rstudioapi")) {
  install.packages("rstudioapi")
  library("rstudioapi")
}

# Pfadänderung zum Dateiverzeichnis des Projektes----
setwd(dirname(getActiveDocumentContext()$path))
# Kristina
#setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Programmiercode")

# Datenimport und Auswahl der benötigten Spalten----
SHP_Covid_USER <- read_spss("../Lagerung der Rohdaten/SHP_Covid_USER.sav") %>% 
  select(IDPERS,C20PC44,C20SEX,C20D29,C20W01,C20W02a,C20W02b,C20W03a,C20W03b,C20W03c,C20C01,C20HHSIZE,C20W03d,C20W02c)
SHP19_P_USER <- read_spss("../Lagerung der Rohdaten/SHP19_P_USER.sav") %>% 
  select(IDPERS,IDHOUS19,P19C44,AGE19,I19UNEY,EDUGR19)
SHP19_H_USER <- read_spss("../Lagerung der Rohdaten/SHP19_H_USER.sav") %>% 
  select(IDHOUS19,CANTON19,I19HTYN,NBPERS19)
SHP18_P_USER <- read_spss("../Lagerung der Rohdaten/SHP18_P_USER.sav") %>% 
  select(IDPERS,I18UNEY)
SHP17_P_USER <- read_spss("../Lagerung der Rohdaten/SHP17_P_USER.sav") %>% 
  select(IDPERS,I17UNEY)
SHP16_P_USER <- read_spss("../Lagerung der Rohdaten/SHP16_P_USER.sav") %>% 
  select(IDPERS,I16UNEY)
SHP15_P_USER <- read_spss("../Lagerung der Rohdaten/SHP15_P_USER.sav") %>% 
  select(IDPERS,I15UNEY)
SHP_SO <- read_spss("../Lagerung der Rohdaten/SHP_SO.sav") %>% 
  select(IDPERS, "P$$O58")

# Data Frame Transformation----
final_data_frame <- SHP_Covid_USER %>%
  # Zusammenführen aller data frames
  left_join(SHP19_P_USER, by = "IDPERS") %>% 
  left_join(SHP19_H_USER, by = "IDHOUS19") %>%
  left_join(SHP18_P_USER, by = "IDPERS") %>%
  left_join(SHP17_P_USER, by = "IDPERS") %>%
  left_join(SHP16_P_USER, by = "IDPERS") %>%
  left_join(SHP15_P_USER, by = "IDPERS") %>%
  left_join(SHP_SO, by = "IDPERS") %>%
  # Veränderung der allgemeinen Lebenszufriedenheit von 2019 bis 2020 (worse, same, better)
  mutate(SATISFACTION_CHANGE = factor(if_else(is.na(C20PC44) | is.na(P19C44), NA, 
                                              if_else(C20PC44 > P19C44, "better", 
                                                      if_else(C20PC44 < P19C44, "worse", "same"))))) %>%
  # Kurzfristige Änderung der Arbeitssituation nach Beginn der Pandemie ("yes" = arbeitslos geworden, Kurzarbeit, arbeitet weniger z.B. wegen Kinderbetreuung, eigenes Geschäft direkt von Pandemie betroffen, ansonsten "no")
  mutate(C20W01 = replace(C20W01, is.na(C20W01), 0),
         C20W02a = replace(C20W02a, is.na(C20W02a), 0),
         C20W02b = replace(C20W02b, is.na(C20W02b), 0),
         C20W03a = replace(C20W03a, is.na(C20W03a), 0)) %>%
  mutate(WORKINGCONDITION_CHANGE = factor(if_else(C20W01 == 4 | C20W02a == 1 | C20W02b == 1 | C20W03a == 1, "yes", 
                                           if_else(C20W01 == 0 & C20W02a == 0 & C20W02b == 0 & C20W03a == 0, NA, "no")))) %>%
  # Jährliches Nettto-Haushaltseinkommen pro Haushaltsmitglied
  mutate(Y_INCOME_MEMBER = if_else(is.na(I19HTYN), NA, I19HTYN / NBPERS19)) %>%
  # Finanzielle Probleme in der Jugend
  rename(FINANCIAL_PROBLEMS_Y = 'P$$O58') %>%
  # War die Person zwischen 2015 und 2019 mindestens einmal arbeitslos?
  mutate(I19UNEY = replace(I19UNEY, is.na(I19UNEY), 0),
         I18UNEY = replace(I18UNEY, is.na(I18UNEY), 0),
         I17UNEY = replace(I17UNEY, is.na(I17UNEY), 0),
         I16UNEY = replace(I16UNEY, is.na(I16UNEY), 0),
         I15UNEY = replace(I15UNEY, is.na(I15UNEY), 0)) %>%
  mutate(UNEMPLOYED = I19UNEY + I18UNEY + I17UNEY + I16UNEY + I15UNEY) %>%
  # Wenn UNEMPLOYED == 0, dann "no", weil die Person nicht arbeitslos war, es könnte auch NA sein, da keine Information gegeben wurde, aber für die Analyse wurde "no" gewählt
  mutate(UNEMPLOYED = factor(if_else(UNEMPLOYED>0, "yes", "no"))) %>%
  # Umbenennen der endgültigen Spalten
  rename(SEX = C20SEX, 
         AGE = AGE19, 
         CANTON = CANTON19, 
         RELATIONSHIP_STATUS = C20D29, 
         CORONA_INFECTION = C20C01,
         HOUSEHOLD_SIZE = C20HHSIZE,
         HIGHEST_EDUCATION_REACHED = EDUGR19) %>% 
  # Mutieren einiger Spalten durch Umbenennung der Ausgaben und Umstellung auf faktorielle Werte
  mutate(AGE = as.numeric(AGE)) %>%
  mutate(SEX = factor(if_else(SEX == 1, "man", "woman"))) %>%
  mutate(CANTON = (function(x) (names(attributes(SHP19_H_USER$CANTON19)$labels)[-1:-5])[x])(CANTON)) %>%
  mutate(CANTON = factor(CANTON)) %>%
  mutate(RELATIONSHIP_STATUS = factor(if_else(is.na(RELATIONSHIP_STATUS), NA, 
                                              if_else(RELATIONSHIP_STATUS == 3, "no", "yes")))) %>%
  mutate(FINANCIAL_PROBLEMS_Y = factor(if_else(is.na(FINANCIAL_PROBLEMS_Y), NA, 
                                               if_else(FINANCIAL_PROBLEMS_Y == 1, "yes", "no")))) %>%
  mutate(CORONA_INFECTION = (function(x) (names(attributes(SHP_Covid_USER$C20C01)$labels)[-1:-5])[x])(CORONA_INFECTION)) %>%
  mutate(CORONA_INFECTION = factor(CORONA_INFECTION)) %>%
  # Hinzufügung von 3 ausgewählten Vactoren
  # Haushaltgrösse
  mutate(HOUSEHOLD_SIZE = factor((function(x) (names(attributes(SHP_Covid_USER$C20HHSIZE)$labels)[-1:-2])[x])(HOUSEHOLD_SIZE))) %>%
  # Arbeitet die Person von zu Hause aus (yes, no)
  mutate(C20W03d = replace(C20W03d, is.na(C20W03d), 0),
         C20W02c = replace(C20W02c, is.na(C20W02c), 0)) %>%
  # Es gibt keine Fälle, in denen eine Person angestellt und selbständig ist, wobei eine der beiden von zu Hause aus arbeitet und die andere nicht. (Überprüft per Code)
  mutate(WORKS_FROM_HOME = factor(if_else(C20W03d == 0 & C20W02c == 0, NA, 
                                          if_else(xor(C20W03d == 1, C20W02c == 1) & xor(C20W03d == 0, C20W02c == 0), "yes", "no")))) %>%
  # Höchster erreichter Bildungsgrad
  mutate(HIGHEST_EDUCATION_REACHED = as_factor(HIGHEST_EDUCATION_REACHED)) %>%
  # Selection der letzten Spalten
  select(SATISFACTION_CHANGE, SEX, AGE, CANTON, RELATIONSHIP_STATUS, WORKINGCONDITION_CHANGE, CORONA_INFECTION, Y_INCOME_MEMBER, FINANCIAL_PROBLEMS_Y, UNEMPLOYED, HOUSEHOLD_SIZE, WORKS_FROM_HOME, HIGHEST_EDUCATION_REACHED) %>%
  # Filter nach Alter -> so dass nur Personen mit Alter >= 18 erscheinen. Ohne den Filter gibt es 5843 Zeilen, mit Filter 5630 Zeilen. 213 Zeilen wurden herausgefiltert, weil im Jahr 2019 Personen mit Alter <18 an der Umfrage teilgenommen haben.
  filter(AGE >= 18)

# Speichern Sie des endgültigen data frame----
write_sav(final_data_frame, path = "../Lagerung der Rohdaten/End_data_frame.sav")

