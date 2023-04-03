# Packages to install ----
# install.packages("tidyverse")
# install.packages("foreign")

# Import packages----
library(foreign)
library(tidyverse)
library(haven)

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

length(scovidu_filter1$I19HTYN)
length(scovidu_filter1$NBPERS19)

class(scovidu_filter1$I19HTYN)
class(scovidu_filter1$NBPERS19)

sum(is.na(scovidu_filter1$NBPERS19))

names(scovidu_filter1)

levels(SHP_COVID_user_data$C20PC44)

unique(scovidu_filter1$C20SEX)



# Wieso wir den allten daten satz verwenden----
scovidu_filter2 <- SHP_COVID_user_data %>% 
  select(IDPERS, IDHOUSC20, AGEC20, C20SEX, C20C01, C20D29) %>% 
  left_join(individual_data_20, by = "IDPERS") %>% 
  left_join(household_data_20, by = c("IDHOUSC20" = "IDHOUS20")) 

nrow(scovidu_filter1)
nrow(scovidu_filter2)

bjoin <- scovidu_filter1 %>% full_join(scovidu_filter2, by = c("IDHOUSC20" = "IDHOUSC20"))

sum(bjoin$CANTON19 != bjoin$CANTON20, na.rm = TRUE)
# weil na mehr bei kanton 
sum(is.na(scovidu_filter1$CANTON19))
sum(is.na(scovidu_filter2$CANTON20))

#----
#individual_data_filterd <- individual_data %>% select(IDHOUS19, SEX19, AGE19) #, IDINT, FILTER19, P19MODES, IDPERS,  STATUS19)

#joined_df <- full_join(individual_data, household_data, by = "IDHOUS19")

