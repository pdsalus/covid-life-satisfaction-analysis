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
