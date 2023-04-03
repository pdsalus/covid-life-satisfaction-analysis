# Packages to install ----
# install.packages("tidyverse")
# install.packages("haven")

# Path change to file directory of the data files----
# getwd()
# setwd()

# Import packages----
library(tidyverse)
library(haven)

# Data Import----
SHP_Covid_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP_Covid_SPSS/SHP_Covid_USER.sav")
SHP19_P_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W21_2019/SHP19_P_USER.sav")
SHP19_H_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W21_2019/SHP19_H_USER.sav")
SHP18_P_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W20_2018/SHP18_P_USER.sav")
SHP17_P_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W19_2017/SHP17_P_USER.sav")
SHP16_P_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W18_2016/SHP16_P_USER.sav")
SHP15_P_USER <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W17_2015/SHP15_P_USER.sav")
SHP_SO <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-WA-SPSS/SHP_SO.sav")

# Data Frame Transformation----
scovidu_filter1 <- SHP_Covid_USER %>% 
  # Join all data frames
  left_join(SHP19_P_USER, by = "IDPERS") %>% 
  left_join(SHP19_H_USER, by = "IDHOUS19") %>%
  left_join(SHP18_P_USER, by = "IDPERS") %>%
  left_join(SHP17_P_USER, by = "IDPERS") %>%
  left_join(SHP16_P_USER, by = "IDPERS") %>%
  left_join(SHP15_P_USER, by = "IDPERS") %>%
  left_join(SHP_SO, by = "IDPERS") %>%
  # Änderung der allgemeinen Lebenszufriedenheit von 2019 auf 2020 (schlechter, gleich, besser)
  # Annual net household income per household member
  mutate(JNH_p_H = if_else(is.na(I19HTYN), NA, I19HTYN / NBPERS19)) %>%
  mutate(JNH_p_H = labelled(JNH_p_H, label = "Annual net household income per household member")) %>%
  select(C20SEX, AGE19, CANTON19, C20C01, JNH_p_H, C20D29)


attributes(scovidu_filter1$C20C01)

