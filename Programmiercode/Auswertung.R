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
neg_counts <- colSums(final_data_frame_numeric < 0, na.rm = TRUE)
neg_counts


#############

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

# 1.2 NA mengen prüfung
library(dplyr)
library(ggplot2)

final_data_frame_numeric %>% 
  mutate_all(~ ifelse(is.na(.), "NA", "Existing")) %>% 
  gather(key = "variable", value = "value") %>% 
  group_by(variable, value) %>% 
  summarize(n = n()) %>%
  mutate(percentage = n / sum(n) * 100) %>% 
  ggplot(aes(x = variable, y = n, fill = value)) + 
  geom_col(position = "stack") + 
  scale_fill_manual(values = c("Existing" = "#56B4E9", "NA" = "#F0E442")) +
  geom_text(aes(label = paste0(round(percentage), "%"), y = n/2), color = "black", size = 3) +
  labs(x = "", y = "Count", fill = "") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")

# 2. Plausibilität der Daten
str(final_data_frame)
