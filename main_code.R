# Packages to install ----
# install.packages("tidyverse")
# install.packages("haven")

# Path change to file directory of the data files----
# Piotr
setwd("/Users/piotr/Documents/GitHub/PM2/Lagerung der Rohdaten")
# Kristina
setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Lagerung der Rohdaten")

# Import packages----
library(tidyverse)
library(haven)

# Data Import----
SHP_Covid_USER <- read_spss("SHP_Covid_USER.sav")
SHP19_P_USER <- read_spss("SHP19_P_USER.sav")
SHP19_H_USER <- read_spss("SHP19_H_USER.sav")
SHP18_P_USER <- read_spss("SHP18_P_USER.sav")
SHP17_P_USER <- read_spss("SHP17_P_USER.sav")
SHP16_P_USER <- read_spss("SHP16_P_USER.sav")
SHP15_P_USER <- read_spss("SHP15_P_USER.sav")
SHP_SO <- read_spss("SHP_SO.sav")

# Data Frame Transformation----
final_data_set <- SHP_Covid_USER %>% 
  # Join all data frames
  left_join(SHP19_P_USER, by = "IDPERS") %>% 
  left_join(SHP19_H_USER, by = "IDHOUS19") %>%
  left_join(SHP18_P_USER, by = "IDPERS") %>%
  left_join(SHP17_P_USER, by = "IDPERS") %>%
  left_join(SHP16_P_USER, by = "IDPERS") %>%
  left_join(SHP15_P_USER, by = "IDPERS") %>%
  left_join(SHP_SO, by = "IDPERS") %>%
  # Change in overall life satisfaction from 2019 to 2020 (worse, same, better)
  mutate(A_a_L_19_20 = if_else(is.na(C20PC44), NA, if_else(is.na(P19C44), NA, if_else(C20PC44 > P19C44, "better", if_else(C20PC44 < P19C44, "worse", "same"))))) %>%
  # Short-term change in work situation after the start of the pandemic (yes = became unemployed, short-time work, works less e.g. because of childcare, own business is directly affected by pandemic, otherwise no)
  
  # Annual net household income per household member
  mutate(JNH_p_H = if_else(is.na(I19HTYN), NA, I19HTYN / NBPERS19)) %>%
  mutate(JNH_p_H = labelled(JNH_p_H, label = "Annual net household income per household member")) %>%
  select(A_a_L_19_20, C20SEX, AGE19, CANTON19, C20D29, C20C01, JNH_p_H)


attributes(SHP_Covid_USER$C20W03a)

sum(is.na(SHP_Covid_USER$C20W03a))

tail(SHP_Covid_USER$C20W03a)
