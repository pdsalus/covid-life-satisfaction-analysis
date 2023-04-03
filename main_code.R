# Packages to install ----
# install.packages("tidyverse")
# install.packages("foreign")
install.packages("labelled")

# Import packages----
library(foreign)
library(tidyverse)
library(haven)
library(labelled)

#Import all the needed data sets
# Data Import----
# Import ,SHP_COVID_user, Data
SHP_COVID_user_data <- read.spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP_Covid_SPSS/SHP_Covid_USER.sav", to.data.frame=TRUE)
# warnings()

SHP_COVID_user_data_numeric <- read_spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP_Covid_SPSS/SHP_Covid_USER.sav")

# Import ,Individual questionnaire 2019, Data
individual_data_19 <- read.spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W21_2019/SHP19_P_USER.sav", to.data.frame=TRUE)
# warnings()

# Import ,Household questionnaire 2019, Data
household_data_19 <- read.spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W21_2019/SHP19_H_USER.sav", to.data.frame=TRUE)
# warnings()

# Import ,SHP_COVID_user, Data
household_data_20 <- read.spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W22_2020/SHP20_H_USER.sav", to.data.frame=TRUE)
# warnings()

# Import ,Individual questionnaire 2019, Data
individual_data_20 <- read.spss("Documents/ZHAW/Semester 4/Data Processing with R/Lab 2/swissubase_932_11_0/Data_SPSS/SHP-Data-W1-W22-SPSS/W22_2020/SHP20_P_USER.sav", to.data.frame=TRUE)
# warnings()

#----

scovidu_filter1 <- SHP_COVID_user_data %>% 
  left_join(individual_data_19, by = "IDPERS") %>% 
  left_join(household_data_19, by = c("IDHOUSC20" = "IDHOUS19")) %>%
  # Lebenszufriedenheit von 2019 auf 2020
  mutate(I19HTYN = as.numeric(I19HTYN), NBPERS19 = as.numeric(NBPERS19)) %>%
  # Jährliches Netto-Haushaltseinkommen pro Haushaltsmitglied
  mutate(JNH_p_H = if_else((is.na(I19HTYN)), NA, I19HTYN / NBPERS19)) %>%
  select(C20SEX, AGE19, CANTON19, C20C01, JNH_p_H, C20D29)


