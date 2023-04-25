# Packages to install ----
# install.packages("tidyverse")
# install.packages("haven")
# install.packages("DiagrammeR")
# install.packages("ggforce")
# install.packages("ggplot2")
# install.packages("DiagrammeRsvg")
# install.packeges("here")

# Path change to file directory of the data files----
# Piotr
setwd("/Users/piotr/Documents/GitHub/PM2/Lagerung der Rohdaten")
# Kristina
setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Lagerung der Rohdaten")

# Import packages----
library(tidyverse)
library(haven)

# Data import and select the needed columns----
SHP_Covid_USER <- read_spss("SHP_Covid_USER.sav") %>% 
  select(IDPERS,C20PC44,C20SEX,C20D29,C20W01,C20W02a,C20W02b,C20W03a,C20W03b,C20W03c,C20C01,C20HHSIZE,C20W03d,C20W02c)
SHP19_P_USER <- read_spss("SHP19_P_USER.sav") %>% 
  select(IDPERS,IDHOUS19,P19C44,AGE19,I19UNEY,EDUGR19)
SHP19_H_USER <- read_spss("SHP19_H_USER.sav") %>% 
  select(IDHOUS19,CANTON19,I19HTYN,NBPERS19)
SHP18_P_USER <- read_spss("SHP18_P_USER.sav") %>% 
  select(IDPERS,I18UNEY)
SHP17_P_USER <- read_spss("SHP17_P_USER.sav") %>% 
  select(IDPERS,I17UNEY)
SHP16_P_USER <- read_spss("SHP16_P_USER.sav") %>% 
  select(IDPERS,I16UNEY)
SHP15_P_USER <- read_spss("SHP15_P_USER.sav") %>% 
  select(IDPERS,I15UNEY)
SHP_SO <- read_spss("SHP_SO.sav") %>% 
  select(IDPERS, "P$$O58")

# Data Frame Transformation----
final_data_frame <- SHP_Covid_USER %>%
  # Join all data frames
  left_join(SHP19_P_USER, by = "IDPERS") %>% 
  left_join(SHP19_H_USER, by = "IDHOUS19") %>%
  left_join(SHP18_P_USER, by = "IDPERS") %>%
  left_join(SHP17_P_USER, by = "IDPERS") %>%
  left_join(SHP16_P_USER, by = "IDPERS") %>%
  left_join(SHP15_P_USER, by = "IDPERS") %>%
  left_join(SHP_SO, by = "IDPERS") %>%
  # Change in overall life satisfaction from 2019 to 2020 (worse, same, better)
  mutate(SATISFACTION_CHANGE = factor(if_else(is.na(C20PC44) | is.na(P19C44), NA, 
                                              if_else(C20PC44 > P19C44, "better", 
                                                      if_else(C20PC44 < P19C44, "worse", "same"))))) %>%
  # Short-term change in work situation after the start of the pandemic (yes = became unemployed, short-time work, works less e.g. because of childcare, own business is directly affected by pandemic, otherwise no)
  mutate(C20W01 = replace(C20W01, is.na(C20W01), 0),
         C20W02a = replace(C20W02a, is.na(C20W02a), 0),
         C20W02b = replace(C20W02b, is.na(C20W02b), 0),
         C20W03a = replace(C20W03a, is.na(C20W03a), 0)) %>%
  mutate(WORKINGCONDITION_CHANGE = factor(if_else(C20W01 == 4 | C20W02a == 1 | C20W02b == 1 | C20W03a == 1, "yes", 
                                           if_else(C20W01 == 0 & C20W02a == 0 & C20W02b == 0 & C20W03a == 0, NA, "no")))) %>%
  # Annual net household income per household member
  mutate(Y_INCOME_MEMBER = if_else(is.na(I19HTYN), NA, I19HTYN / NBPERS19)) %>%
  # Financial problems in the youth
  rename(FINANCIAL_PROBLEMS_Y = 'P$$O58') %>%
  # Was the person unemployed at least once between 2015 and 2019?
  mutate(I19UNEY = replace(I19UNEY, is.na(I19UNEY), 0),
         I18UNEY = replace(I18UNEY, is.na(I18UNEY), 0),
         I17UNEY = replace(I17UNEY, is.na(I17UNEY), 0),
         I16UNEY = replace(I16UNEY, is.na(I16UNEY), 0),
         I15UNEY = replace(I15UNEY, is.na(I15UNEY), 0)) %>%
  mutate(UNEMPLOYED = I19UNEY + I18UNEY + I17UNEY + I16UNEY + I15UNEY) %>%
  # If UNEMPLOYED == 0 then "no" because that person was not unemployed, it could be also NA so not given information, but for the sake of the analysis have cousen "no"
  mutate(UNEMPLOYED = factor(if_else(UNEMPLOYED>0, "yes", "no"))) %>%
  # Rename the final columns
  rename(SEX = C20SEX, 
         AGE = AGE19, 
         CANTON = CANTON19, 
         RELATIONSHIP_STATUS = C20D29, 
         CORONA_INFECTION = C20C01,
         HOUSEHOLD_SIZE = C20HHSIZE,
         HIGHEST_EDUCATION_REACHED = EDUGR19) %>% 
  # Mutate some of the columns by relabeling the outputs and changing to factorial values
  mutate(SEX = factor(if_else(SEX == 1, "man", "woman"))) %>%
  mutate(CANTON = (function(x) (names(attributes(SHP19_H_USER$CANTON19)$labels)[-1:-5])[x])(CANTON)) %>%
  mutate(CANTON = factor(CANTON)) %>%
  mutate(RELATIONSHIP_STATUS = factor(if_else(is.na(RELATIONSHIP_STATUS), NA, 
                                              if_else(RELATIONSHIP_STATUS == 3, "no", "yes")))) %>%
  mutate(FINANCIAL_PROBLEMS_Y = factor(if_else(is.na(FINANCIAL_PROBLEMS_Y), NA, 
                                               if_else(FINANCIAL_PROBLEMS_Y == 1, "yes", "no")))) %>%
  mutate(CORONA_INFECTION = (function(x) (names(attributes(SHP_Covid_USER$C20C01)$labels)[-1:-5])[x])(CORONA_INFECTION)) %>%
  mutate(CORONA_INFECTION = factor(CORONA_INFECTION)) %>%
  # Add 3 additional Columes/Vactors
  mutate(HOUSEHOLD_SIZE = factor((function(x) (names(attributes(SHP_Covid_USER$C20HHSIZE)$labels)[-1:-2])[x])(HOUSEHOLD_SIZE))) %>%
  mutate(C20W03d = replace(C20W03d, is.na(C20W03d), 0),
         C20W02c = replace(C20W02c, is.na(C20W02c), 0)) %>%
  # There are no cases that a person is employed and sefe-emplyed, where one of the to would be from home and the other not.(Checked via code)
  mutate(WORKS_FROM_HOME = factor(if_else(C20W03d == 0 & C20W02c == 0, NA, 
                                          if_else(xor(C20W03d == 1, C20W02c == 1) & xor(C20W03d == 0, C20W02c == 0), "yes", "no")))) %>%
  mutate(HIGHEST_EDUCATION_REACHED = as_factor(HIGHEST_EDUCATION_REACHED)) %>%
  # Select the final columns
  select(SATISFACTION_CHANGE, SEX, AGE, CANTON, RELATIONSHIP_STATUS, WORKINGCONDITION_CHANGE, CORONA_INFECTION, Y_INCOME_MEMBER, FINANCIAL_PROBLEMS_Y, UNEMPLOYED, HOUSEHOLD_SIZE, WORKS_FROM_HOME, HIGHEST_EDUCATION_REACHED) %>%
  # Filter by age -> so that only persons with age >= 18 appear. With out the filter 5843 rows, with filter 5630 rows. 213 rows filterd out, because thous were people with age<18 in the questionare of the year 2019.
  filter(AGE >= 18)


str(final_data_frame)
attributes(SHP_Covid_USER$C20D29)


# Save the final data frame----
#write_sav(final_data_frame, path = "End_data_frame.sav")

# Check correlations----
final_data_frame_numeric <- final_data_frame %>%
  mutate_all(as.numeric)

# Correlations with the SATISFACTION_CHANGE (Warning: the SATISFACTION_CHANGE goes from better->worse, so negative correlation means that when the chousen Variable increases then the SATISFACTION_CHANGE gets better.)
correlations_with_SATISFACTION_CHANGE <- cor(final_data_frame_numeric, use = "pairwise.complete.obs") # ["SATISFACTION_CHANGE", !(names(final_data_frame) %in% c("SATISFACTION_CHANGE"))]
correlations_with_SATISFACTION_CHANGE[1,-1]
max(abs(correlations_with_SATISFACTION_CHANGE[1,-1])) # highest abs correlation of SATISFACTION_CHANGE with AGE

# multivariate regression model (to show the invluence of all the variables on the variable SATISFACTION_CHANGE)----
fit <- lm(SATISFACTION_CHANGE ~ ., data = final_data_frame_numeric)
summary(fit)

##### Bruachen noch einen grafen, der die Variablen corelatioen dartelt (was aussage kreftig ist und was nicht)
