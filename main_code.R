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
  mutate(A_a_L_19_20 = if_else(is.na(C20PC44) | is.na(P19C44), NA, if_else(C20PC44 > P19C44, "better", if_else(C20PC44 < P19C44, "worse", "same")))) %>%
  # Short-term change in work situation after the start of the pandemic (yes = became unemployed, short-time work, works less e.g. because of childcare, own business is directly affected by pandemic, otherwise no)
  mutate(C20W01 = replace(C20W01, is.na(C20W01), 0),
         C20W02a = replace(C20W02a, is.na(C20W02a), 0),
         C20W02b = replace(C20W02b, is.na(C20W02b), 0),
         C20W03a = replace(C20W03a, is.na(C20W03a), 0)) %>%
  mutate(st_ws_sp = if_else(C20W01 == 4 | C20W02a == 1 | C20W02b == 1 | C20W03a == 1, "Yes", if_else(C20W01 == 0 & C20W02a == 0 & C20W02b == 0 & C20W03a == 0, NA, "No"))) %>%
  # Annual net household income per household member
  mutate(JNH_p_H = if_else(is.na(I19HTYN), NA, I19HTYN / NBPERS19)) %>%
  mutate(JNH_p_H = labelled(JNH_p_H, label = "Annual net household income per household member")) %>%
  # Financial problems in the youth
  rename(P__O58 = 'P$$O58') %>%
  # Was the person unemployed at least once between 2015 and 2019?
  mutate(I19UNEY = replace(I19UNEY, is.na(I19UNEY), 0),
         I18UNEY = replace(I18UNEY, is.na(I18UNEY), 0),
         I17UNEY = replace(I17UNEY, is.na(I17UNEY), 0),
         I16UNEY = replace(I16UNEY, is.na(I16UNEY), 0),
         I15UNEY = replace(I15UNEY, is.na(I15UNEY), 0)) %>%
  mutate(u_l_o_15_19 = I19UNEY + I18UNEY + I17UNEY + I16UNEY + I15UNEY) %>%
  mutate(u_l_o_15_19 = if_else(u_l_o_15_19>0, "Yes", "No")) %>%
  # Select the final columns
  select(A_a_L_19_20, C20SEX, AGE19, CANTON19, C20D29, st_ws_sp, C20C01, JNH_p_H, P__O58, u_l_o_15_19)

attributes(SHP_Covid_USER$C20W01)
