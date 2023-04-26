# Path change to file directory of the data files----
# Piotr
setwd("/Users/piotr/Documents/GitHub/PM2/Lagerung der Rohdaten")
# Kristina
setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Lagerung der Rohdaten")

# Import packages----
library(tidyverse)
library(haven)
library(ggplot2)

# Data import----
final_data_frame <- read_spss("End_data_frame.sav") 

# Transform the data frame to numeric values for anaysis purpeses----
final_data_frame_numeric <- final_data_frame %>%
  mutate_all(as.numeric)

# 1.Datenqualität----
# 1.1 Unfolstängigkeits prüfung
# attributes(final_data_frame$SEX)$labels # der folgegnde code wurde angewenet auf allen spalten des Data frames, so das man erkenen konnte, dass alle fehlerhavent angaben, ein factor wert in der Form einer netagiven zahl. dies erlaubt uns danach, die factor dataframe in eine numerische form zu biringen und über eine abfraeg anzeiegn, ob es felerhavet von der erfassung/transformaitonen des daten provider fehler hatte.
attributes(final_data_frame$HIGHEST_EDUCATION_REACHED)$labels #errors sind 1 und 2 aber haben keine 1 und 2 in den daten geprüft mit dem nechstem code (Table)
table(final_data_frame$HIGHEST_EDUCATION_REACHED)

neg_counts <- colSums(final_data_frame_numeric < 0, na.rm = TRUE)
neg_counts


#############

grapfh1_1 <- function(){
final_data_frame_numeric %>% 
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
  labs(x = "", y = "Proportion", fill = "") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")
}


# 1.2 NA mengen prüfung
library(dplyr)
library(ggplot2)

final_data_frame_numeric %>% 
  mutate_all(~ ifelse(is.na(.), "NA", "Existing")) %>% 
  gather(key = "variable", value = "value") %>% 
  group_by(variable, value) %>% 
  summarize(n = n()) %>%
  mutate(prop = n / sum(n) * 100) %>% 
  ggplot(aes(x = variable, y = prop, fill = value)) + 
  geom_col(position = "stack") + 
  scale_fill_manual(values = c("Existing" = "#56B4E9", "NA" = "#F0E442")) +
  geom_text(aes(label = paste0(round(prop), "%"), y = prop/2), color = "black", size = 3) +
  labs(x = "", y = "Proportion", fill = "") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")


# 2. Plausibilität der Daten
str(final_data_frame)
