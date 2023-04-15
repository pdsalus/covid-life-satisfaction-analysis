# Packages to install ----
# install.packages("tidyverse")
# install.packages("haven")
# install.packages("DiagrammeR")
# install.packages("ggforce")
# install.packages("ggplot2")
# install.packages("DiagrammeRsvg")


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
         CORONA_INFECTION = C20C01) %>%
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
  # Select the final columns
  select(SATISFACTION_CHANGE, SEX, AGE, CANTON, RELATIONSHIP_STATUS, WORKINGCONDITION_CHANGE, CORONA_INFECTION, Y_INCOME_MEMBER, FINANCIAL_PROBLEMS_Y, UNEMPLOYED) %>%
  # Filter by age -> so that only persons with age >= 18 appear. With out the filter 5843 rows, with filter 5630 rows. 213 rows filterd out, because thous were people with age<18 in the questionare of the year 2019.
  filter(AGE >= 18)

# Save the final data frame----
# write.csv(final_data_frame, file = "End_data_frame.csv")

# Check correlations----
final_data_frame_numeric <- final_data_frame %>%
  mutate_all(as.numeric)

# Correlations with the SATISFACTION_CHANGE (Warning: the SATISFACTION_CHANGE goes from better->worse, so negative correlation means that when the chousen Variable increases then the SATISFACTION_CHANGE gets better.)
correlations_with_SATISFACTION_CHANGE <- cor(final_data_frame_numeric, use = "pairwise.complete.obs") # ["SATISFACTION_CHANGE", !(names(final_data_frame) %in% c("SATISFACTION_CHANGE"))]
correlations_with_SATISFACTION_CHANGE
max(abs(correlations_with_SATISFACTION_CHANGE)) # highest abs correlation of SATISFACTION_CHANGE with AGE


# Check correlations over full data set (warnig: can take long, could need a powerful computer and to start coment out the select line in the pipe)----
# Doesen't work currently
final_data_frame_numeric <- final_data_frame %>%
  select_if(~!all(is.na(.))) %>%
  mutate_all(as.numeric)

# Get the standard deviation of each column
sd_cols <- apply(final_data_frame_numeric, 2, sd,  na.rm = TRUE)
sd_cols <- round
#sd_cols <- replace(sd_cols, is.na(sd_cols), 0)
# Find the indices of columns with standard deviation of 0
zero_sd_cols <- which(sd_cols == 0)
# Remove the columns with standard deviation of 0
final_data_frame_numeric <- final_data_frame_numeric[ , -zero_sd_cols]

# Correlations with the SATISFACTION_CHANGE (Warning: the SATISFACTION_CHANGE goes from better->worse, so negative correlation means that when the chousen Variable increases then the SATISFACTION_CHANGE gets better.)
correlations_with_SATISFACTION_CHANGE <- cor(final_data_frame_numeric, use = "pairwise.complete.obs") # ["SATISFACTION_CHANGE", !(names(final_data_frame) %in% c("SATISFACTION_CHANGE"))]

max(abs(correlations_with_SATISFACTION_CHANGE)) # highest abs correlation of SATISFACTION_CHANGE with AGE




