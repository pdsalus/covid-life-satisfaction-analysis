# Pfadwechsel zum Dateiverzeichnis der Datendateien ----
# ACHTUNG: Beachten Sie, dass die Variable dataPath so angepasst werden sollte,
# dass sie dem Speicherort auf dem Computer des Benutzers entspricht!

# Piotr
setwd("/Users/piotr/Documents/GitHub/PM2/Lagerung der Rohdaten")
# Kristina
setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Lagerung der Rohdaten")

# Einlesen der Biblotheken ----
library(tidyverse)
library(haven)
library(ggplot2)
library(foreign)

# Datenimport in numerischer Form ----
final_data_frame <- read_spss("End_data_frame.sav")

# 1.Datenqualität ----
## 1.1 Unvollständigkeitsprüfung -----

# Kontrolle für uns (informativ)
#attributes(final_data_frame$SATISFACTION_CHANGE)$labels
#attributes(final_data_frame$SEX)$labels
#attributes(final_data_frame$AGE)$labels # Kontrolliert bevor es in numerisch umformatiert wurde
#attributes(final_data_frame$CANTON)$labels
#attributes(final_data_frame$RELATIONSHIP_STATUS)$labels
#attributes(final_data_frame$WORKINGCONDITION_CHANGE)$labels
#attributes(final_data_frame$CORONA_INFECTION)$labels
#attributes(final_data_frame$Y_INCOME_MEMBER)$labels # Kontrolliert bevor es in numerisch umformatiert wurde
#attributes(final_data_frame$FINANCIAL_PROBLEMS_Y)$labels
#attributes(final_data_frame$UNEMPLOYED)$labels
#attributes(final_data_frame$HOUSEHOLD_SIZE)$labels
#attributes(final_data_frame$WORKS_FROM_HOME)$labels
#attributes(final_data_frame$FINANCIAL_PROBLEMS_Y)$labels
#attributes(final_data_frame$HIGHEST_EDUCATION_REACHED)$labels # Die Fehlermeldung bezog sich auf die Labels 1 und 2, die jedoch nicht in unserem Datenrahmen vorhanden sind (siehe: table(final_data_frame$HIGHEST_EDUCATION_REACHED))
#table(final_data_frame$HIGHEST_EDUCATION_REACHED)

# Anzahl der negativen Werte pro Spalte des Datenrahmens
neg_counts <- colSums(final_data_frame < 0, na.rm = TRUE)
neg_counts

### Grafik zu "Erkennen von Faktoren mit negativen Zahlen im Datensatz"  ----
fehlermeldungsgrafik <- function(){
final_data_frame %>% 
  mutate_all(~ ifelse(is.na(.), "NA", ifelse(. < 0, "Negative", "Positive"))) %>% 
  gather(key = "variable", value = "value") %>% 
  filter(value != "NA") %>%
  group_by(variable, value) %>% 
  summarize(n = n()) %>%
  mutate(percentage = n / sum(n) * 100) %>% 
  ggplot(aes(x = variable, y = percentage, fill = value)) + 
  geom_col(position = "stack") + 
  scale_fill_manual(values = c("Positive" = "#56B4E9", "Negative" = "#F0E442")) +
  geom_text(aes(label = paste0(round(percentage), "%"), y = percentage/2), color = "black", size = 3) +
  labs(x = "", y = "Proportion", fill = "", caption = "Abb. 2. Visualisierung der Proportionen von positiven und negativen Werten im Datensatz, 
  wobei alle fehlerhaften Einträge als negative Zahlen vorliegen. Daten vom des Swiss Household Panels (SHP).
       Die Daten wurden im Zeitraum von 2019 bis 2020 erhoben.") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")
}

fehlermeldungsgrafik()

### Grafik zu "Prozentsatz der fehlenden und vorhanden Werte"----
library(dplyr)
library(ggplot2)

fehlanzeige <- function(){
  final_data_frame %>% 
    mutate_all(~ ifelse(is.na(.), "Fehlende Werte", "Vorhandene Werte")) %>% 
    gather(key = "variable", value = "value") %>% 
    group_by(variable, value) %>% 
    summarize(n = n()) %>%
    mutate(prop = n / sum(n) * 100) %>% 
    ggplot(aes(x = variable, y = prop, fill = value)) + 
    geom_col(position = "stack") + 
    scale_fill_manual(values = c("Vorhandene Werte" = "#56B4E9", "Fehlende Werte" = "#F0E442")) +
    geom_text(aes(label = paste0(round(prop, 2), "%")), position = position_stack(vjust = 0.5), color = "black", size = 4) +
    labs(x = "", y = "Anteil", fill = "", caption = "Abb. 3. Visualisierung des Anteils vorhandener und fehlender Werte in einem Datensatz, 
         basierend auf Daten des Swiss Household Panels (SHP). Die Daten wurden im Zeitraum von 2019 bis 2020 erhoben.") +
    theme_bw() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1),
          legend.position = "bottom")
}

fehlanzeige()

# 2. Plausibilität der Daten
final_data_frame <- read.spss("End_data_frame.sav", to.data.frame = TRUE)
bfs_prepared <- read.csv("bfs_prepared.csv")
# 2.1 Man zu frau vertielung (Solten aber warscheinlich nocht die plot art endern)
# Compute gender distribution for both datasets
final_data_frame_SEX_count <- table(final_data_frame$SEX)
bfs_prepared_SEX_count <- table(bfs_prepared$SEX)

# Combine gender counts into a data frame
gender_counts <- data.frame(
  Dataset = c(rep("Final Data Frame", length(final_data_frame_SEX_count)), 
              rep("BFS Prepared", length(bfs_prepared_SEX_count))),
  Gender = c(names(final_data_frame_SEX_count), names(bfs_prepared_SEX_count)),
  Count = c(final_data_frame_SEX_count, bfs_prepared_SEX_count)
)

# Compute relative values for each dataset
gender_counts <- gender_counts %>%
  group_by(Dataset) %>%
  mutate(Relative_Count = Count / sum(Count))

# Plot gender distribution using pie chart
ggplot(gender_counts, aes(x = "", y = Relative_Count, fill = Gender)) +
  geom_bar(width = 1, stat = "identity") +
  coord_polar("y", start = 0) +
  facet_wrap(~ Dataset) +
  theme_void() +
  labs(fill = "Gender", y = "") +
  scale_y_continuous(labels = scales::percent) +
  ggtitle("Gender Distribution")

# 2.2 Altersgruppe

