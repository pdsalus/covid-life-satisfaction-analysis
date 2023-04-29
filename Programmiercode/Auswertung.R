# Pakete installieren und laden ----
if (!require("tidyverse")) {
  install.packages("tidyverse")
  library("tidyverse")
}
if (!require("foreign")) {
  install.packages("foreign")
  library("foreign")
}
if (!require("rstudioapi")) {
  install.packages("rstudioapi")
  library("rstudioapi")
}
#library(haven)

# Pfadänderung zum Dateiverzeichnis des Projektes----
setwd(dirname(getActiveDocumentContext()$path))
# Kristina
#setwd("C:/Users/Colly/OneDrive - ZHAW/Documents/GitHub/PM2/Programmiercode")

# Datenimport in numerischer Form ----
final_data_frame <- read.spss("../Lagerung der Rohdaten/End_data_frame.sav", to.data.frame = TRUE)
final_data_frame_num <- final_data_frame %>% mutate_all(as.numeric)
bfs_prepared <- read.csv("../Lagerung der Rohdaten/bfs_prepared.csv")

# 1.Datenqualität ----
## 1.1 Unvollständigkeitsprüfung -----
# Kontrolle für uns (informativ), verwendet um zu schauen wo fehlermeldungen vorzufinden sind
#attributes(final_data_frame$SATISFACTION_CHANGE)$labels
#attributes(final_data_frame$SEX)$labels
#attributes(final_data_frame$AGE)$labels # Kontrolliert bevor es in numerisch umformatiert wurde
#attributes(final_data_frame$CANTON)$labels
#attributes(final_data_frame$RELATIONSHIP_STATUS)$labels
#attributes(final_data_frame$WORKINGCONDITION_CHANGE)$labels
#attributes(final_data_frame$CORONA_INFECTION)$labels
#attributes(final_data_frame$Y_INCOME_MEMBER)$labels # Kontrolliert bevor es in numerisch umformatiert wurde
#attributes(final_data_frame$FINANCIAL_PROBLEMS_Y)$labels
#attributes(final_data_frame$UNEMPLOYED)$labels
#attributes(final_data_frame$HOUSEHOLD_SIZE)$labels
#attributes(final_data_frame$WORKS_FROM_HOME)$labels
#attributes(final_data_frame$FINANCIAL_PROBLEMS_Y)$labels
#attributes(final_data_frame$HIGHEST_EDUCATION_REACHED)$labels # Die Fehlermeldung bezog sich auf die Labels 1 und 2, die jedoch nicht in unserem Datenrahmen vorhanden sind (siehe: table(final_data_frame$HIGHEST_EDUCATION_REACHED))
#table(final_data_frame$HIGHEST_EDUCATION_REACHED)

# Anzahl der negativen ("error") Werte pro Spalte des Datenrahmens
neg_counts <- colSums(final_data_frame_num < 0, na.rm = TRUE)
neg_counts

### Grafik zu "Erkennen von Faktoren mit negativen Zahlen im Datensatz"  ----
fehlermeldungsgrafik <- function(){
 final_data_frame_num %>% 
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
  labs(x = "", y = "Proportion", fill = "", caption = "Abb. 2. Visualisierung der Proportionen von positiven und negativen Werten im Datensatz, 
  wobei alle fehlerhaften Einträge als negative Zahlen vorliegen. Daten vom des Swiss Household Panels (SHP).
       Die Daten wurden im Zeitraum von 2019 bis 2020 erhoben.") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")
}

fehlermeldungsgrafik()

### Grafik zu "Prozentsatz der fehlenden und vorhanden Werte"----

fehlanzeige <- function(){
  final_data_frame_num %>% 
    mutate_all(~ ifelse(is.na(.), "Fehlende Werte", "Vorhandene Werte")) %>% 
    gather(key = "variable", value = "value") %>% 
    group_by(variable, value) %>% 
    summarize(n = n()) %>%
    mutate(prop = n / sum(n) * 100) %>% 
    ggplot(aes(x = variable, y = prop, fill = value)) + 
    geom_col(position = "stack") + 
    scale_fill_manual(values = c("Vorhandene Werte" = "#56B4E9", "Fehlende Werte" = "#F0E442")) +
    geom_text(aes(label = paste0(round(prop, 2), "%")), position = position_stack(vjust = 0.5), color = "black", size = 4) +
    labs(x = "", y = "Anteil", fill = "", caption = "Abb. 3. Visualisierung des Anteils vorhandener und fehlender Werte in einem Datensatz, 
         basierend auf Daten des Swiss Household Panels (SHP). Die Daten wurden im Zeitraum von 2019 bis 2020 erhoben.") +
    theme_bw() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1),
          legend.position = "bottom")
}

fehlanzeige()

# 2. Plausibilität der Daten ----
## 2.1 Geschlechtsverteilung ---- 
# Compute gender distribution for both datasets
final_data_frame_SEX_count <- table(final_data_frame$SEX)
bfs_prepared_SEX_count <- t(aggregate(BFSPOP ~ SEX, bfs_prepared, sum))
colnames(bfs_prepared_SEX_count) <- bfs_prepared_SEX_count[1, ]
# Remove the first row
bfs_prepared_SEX_count <- bfs_prepared_SEX_count[-1, ]


# Combine gender counts into a data frame
gender_counts <- data.frame(
  Dataset = c(rep("Final Data Frame", length(final_data_frame_SEX_count)), 
              rep("BFS Prepared", length(bfs_prepared_SEX_count))),
  Gender = c(names(final_data_frame_SEX_count), names(bfs_prepared_SEX_count)),
  Count = c(final_data_frame_SEX_count, bfs_prepared_SEX_count)
)

# Compute relative values for each dataset
gender_counts <- gender_counts %>%
  mutate(Count = as.numeric(Count)) %>%
  group_by(Dataset) %>%
  mutate(Relative_Count = Count / sum(Count))


# Darstellung der Geschlechterverteilung in einem Kreisdiagramm
geschlechterverteilung_plot <- function(){
  ggplot(gender_counts, aes(x = "", y = Relative_Count, fill = Gender)) +
    geom_bar(width = 1, stat = "identity") +
    coord_polar("y", start = 0) +
    facet_wrap(~ Dataset) +
    theme_void() +
    labs(fill = "Geschlecht", y = "", 
         caption = "Abb. 4. Geschlechterverteilung basierend auf Daten des Swiss Household Panels (SHP)
         aller erwachsenen Befragten aus den Jahren 2019 und 2020.") +
    scale_y_continuous(labels = scales::percent) +
    geom_text(aes(label = paste0(round(Relative_Count*100), "%")), position = position_stack(vjust = 0.5), color = "black", size = 4) +
    scale_fill_manual(values=c("man"="#56B4E9", "woman"="#E69FAC"), 
                      name="Geschlecht",
                      labels=c("Mann", "Frau")) +
    guides(fill = guide_legend(title = "Geschlecht"))
}

geschlechterverteilung_plot()


## 2.2 Altersgruppe ----
# install.packages("gridExtra")
library(gridExtra)
# Create histogram for each dataset
final_data_frame_hist <- ggplot(final_data_frame, aes(x = AGE)) +
  geom_histogram(binwidth = 1, color = "black", fill = "lightblue") +
  labs(x = "Age", y = "Count", title = "Final Data Frame") +
  theme_minimal()

bfs_prepared_hist <- ggplot(bfs_prepared, aes(x = AGE, y = BFSPOP)) +
  geom_bar(stat = "identity", color = "black", fill = "lightblue") +
  labs(x = "Age", y = "Count", title = "BFS Prepared") +
  theme_minimal()

# Combine histograms into a grid
grid.arrange(final_data_frame_hist, bfs_prepared_hist, ncol = 2)


# 2.3 Kanton
# Extract first two characters from CANTON column of final_data_frame
final_data_frame$CANTON_1 <- substr(final_data_frame$CANTON, 1, 2)

# Count the number of occurrences of each canton in final_data_frame and bfs_prepared
final_data_frame_CANTON_count <- table(final_data_frame$CANTON_1)
bfs_prepared_CANTON_count <- t(aggregate(BFSPOP ~ CANTON, bfs_prepared, sum))
colnames(bfs_prepared_CANTON_count) <- bfs_prepared_CANTON_count[1, ]
bfs_prepared_CANTON_count <- bfs_prepared_CANTON_count[-1, ]

# Combine canton counts into a data frame
canton_counts <- data.frame(
  Dataset = c(rep("Final Data Frame", length(final_data_frame_CANTON_count)), 
              rep("BFS Prepared", length(bfs_prepared_CANTON_count))),
  Canton = c(names(final_data_frame_CANTON_count), names(bfs_prepared_CANTON_count)),
  Count = c(final_data_frame_CANTON_count, bfs_prepared_CANTON_count)
)

# Compute relative values for each dataset
canton_counts <- canton_counts %>%
  mutate(Count = as.numeric(Count)) %>%
  group_by(Dataset) %>%
  mutate(Relative_Count = Count / sum(Count))

# Plot canton distribution using a bar plot
ggplot(canton_counts, aes(x = Canton, y = Relative_Count, fill = Dataset)) +
  geom_bar(stat = "identity", position = "dodge") +
  theme_minimal() +
  labs(fill = "Dataset", x = "Canton", y = "Relative Count") +
  scale_y_continuous(labels = scales::percent) +
  ggtitle("Canton Distribution Comparison")



# 3.3 Variableanalyse
# 3.3.1 Univariablen zu allen Spalten ---- 

## SATISFACTION_CHANGE ----

zufriedenheit_hist <- function(){
  ggplot(final_data_frame, aes(x = SATISFACTION_CHANGE, fill = factor(SATISFACTION_CHANGE))) + 
  geom_histogram(stat="count") +
  scale_fill_manual(values = c("#69b3a2", "#56B4E9", "#E69FAC", "grey"), 
                    labels = c("Besser", "Gleich", "Schlechter", "Fehlende Werte")) +
  labs(x = "Zufriedenheitsänderung", y = "Häufigkeit",
       caption = "Abb. 5. Histogramm der Zufriedenheitsänderung basierend auf Daten 
       des Swiss Household Panels (SHP) aller erwachsenen Befragten aus den Jahren 2019 und 2020.") +
  theme_bw() +
  scale_x_discrete(labels = c("Besser", "Gleich", "Schlechter", "Fehlende Werte")) +
  guides(fill=FALSE)
}

zufriedenheit_hist()


## CANTON  ----
##ACHTUNG Kantonnamen haben Fehler im df noch anpassen oder nur kürzel

kanton_bar <- function(){
  ggplot(final_data_frame, aes(x = CANTON)) +
  geom_bar(aes(fill = CANTON), width = 0.5, color = "black", alpha = 0.7) +
  scale_fill_manual(values = rainbow(length(unique(final_data_frame$CANTON))), 
                    labels = c("Aargau","Appenzell Innerrhoden","Appenzell Ausserrhoden",
                               "Bern", "Basel-Landschaft", "Basel-Stadt", "Freiburg",
                               "Genf", "Glarus","Graubünden","Jura", "Luzern",
                               "Neuenburg", "Nidwalden","Obwalden","St. Gallen",
                               "Schaffhausen", "Solothurn", "Schwyz","Thurgau","Tessin",
                               "Uri",  "Waadt", "Wallis", "Zug","Zürich")) +
  labs(x = "Kanton", y = "Anzahl",
       caption = "Abb. 6. Balkendiagramm der Kantone basierend auf Daten des Swiss Household Panels (SHP) aller erwachsenen Befragten aus den Jahren 2019 und 2020.") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust=1))
}

kanton_bar()

## RELATIONSHIP_STATUS ----

beziehung_pie <- function(){
  counts <- final_data_frame %>% count(RELATIONSHIP_STATUS, name = "count")
  percentages <- round(counts$count/sum(counts$count) * 100)
  labels <- paste0(round(percentages, 2), "%")
  
  counts$RELATIONSHIP_STATUS <- factor(counts$RELATIONSHIP_STATUS, levels = c("yes", "no", NA ))
  
  ggplot(counts, aes(x="", y=count, fill=RELATIONSHIP_STATUS)) +
    geom_bar(width = 1, color="white", stat="identity") +
    coord_polar(theta = "y") +
    scale_fill_manual(values = c("#56B4E9", "#E69FAC", "#C0C0C0"), 
                      labels=c("Ja", "Nein", "Fehlende Werte"),
                      name = "Beziehungsstatus") +
    labs(caption = "Abb. 7. Kreisdiagramm des Beziehungsstatus basierend auf Daten des Swiss Household Panels (SHP) aller erwachsenen Befragten aus den Jahren 2019 und 2020.",
         fill = "Beziehungsstatus:\n") +
    theme_void() +
    theme(legend.position = "right") +
    geom_text(aes(y = count/2 + c(0, cumsum(count[-length(count)])), 
                  label = labels), 
              size = 3.5)
}

beziehung_pie()

#######
#### 3.3.2.4 SEX
# wir brauchen warscheinlich dies nicht, da wir SEX ja schon analysiert haben davor. Aber im Text solten wir erwähnen, das wir es nicht nocheinmal grafisch presentieren.
ggplot(final_data_frame, aes(x = SEX, fill = SEX)) +
  geom_bar() +
  labs(title = "Distribution of Sex", x = "Sex", y = "Count") +
  scale_fill_manual(values = c("#00BFC4", "#F8766D")) +
  theme_classic()

#### 3.3.2.5 AGE
# wir brauchen warscheinlich dies nicht, da wir ALter ja schon analysiert haben davor. Aber im Text solten wir erwähnen, das wir es nicht nocheinmal grafisch presentieren.


# Plot the distribution of the AGE variable
ggplot(final_data_frame, aes(x = AGE)) +
  geom_histogram(binwidth = 5, fill = "#00BFC4", color = "#FFFFFF") +
  labs(title = "Distribution of Age", x = "Age", y = "Count")

#### 3.3.2.6 WORKINGCONDITION_CHANGE
# Calculate relative frequencies of the WORKINGCONDITION_CHANGE variable
final_data_frame %>%
  count(WORKINGCONDITION_CHANGE) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the WORKINGCONDITION_CHANGE variable
ggplot(prop_data, aes(x = WORKINGCONDITION_CHANGE, y = prop, fill = WORKINGCONDITION_CHANGE)) +
  geom_col() +
  labs(title = "Relative Frequency of Working Condition Change", x = "Working Condition Change", y = "Proportion") +
  scale_fill_manual(values = c("#00BFC4", "#F8766D", "#A3A500")) +
  theme_classic()

#### 3.3.2.7 CORONA_INFECTION
# Calculate relative frequencies of the CORONA_INFECTION variable
final_data_frame %>%
  count(CORONA_INFECTION) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the CORONA_INFECTION variable
ggplot(prop_data, aes(x = CORONA_INFECTION, y = prop, fill = CORONA_INFECTION)) +
  geom_col() +
  labs(title = "Relative Frequency of Working Condition Change", x = "CORONA_INFECTION", y = "Proportion") +
  theme_classic()

#### 3.3.2.8 Y_INCOME_MEMBER
data_for_graph <- final_data_frame %>%
  filter(!is.na(Y_INCOME_MEMBER)) %>%
  select(Y_INCOME_MEMBER)

ggplot(data_for_graph, aes(x = Y_INCOME_MEMBER)) +
  geom_histogram(binwidth = 10000, fill = "#00BFC4", color = "black") +
  labs(title = "Distribution of Yearly Income Per Family Member", x = "Yearly Income Per Family Member", y = "Count") +
  theme_classic() +
  theme(panel.grid.major = element_line(color = "gray", linetype = "dotted"),
        panel.grid.minor = element_blank(),
        panel.background = element_blank(),
        axis.line = element_line(color = "black"))

#### 3.3.2.9 FINANCIAL_PROBLEMS_Y
final_data_frame %>%
  count(FINANCIAL_PROBLEMS_Y) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the FINANCIAL_PROBLEMS_Y variable with percentages on the bars
ggplot(prop_data, aes(x = FINANCIAL_PROBLEMS_Y, y = prop, fill = FINANCIAL_PROBLEMS_Y)) +
  geom_col() +
  geom_text(aes(label = paste0(round(prop*100), "%")), position = position_stack(vjust = 0.5)) +
  labs(title = "Relative Frequency of Working Condition Change", x = "FINANCIAL_PROBLEMS_Y", y = "Proportion") +
  theme_classic()

#### 3.3.2.10 UNEMPLOYED
final_data_frame %>%
  count(UNEMPLOYED) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the UNEMPLOYED variable with percentages on the bars
ggplot(prop_data, aes(x = UNEMPLOYED, y = prop, fill = UNEMPLOYED)) +
  geom_col() +
  geom_text(aes(label = paste0(round(prop*100), "%")), position = position_stack(vjust = 0.5)) +
  labs(title = "Relative Frequency of Working Condition Change", x = "UNEMPLOYED", y = "Proportion") +
  theme_classic()

#### 3.3.2.11 HOUSEHOLD_SIZE
final_data_frame %>%
  count(HOUSEHOLD_SIZE) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the HOUSEHOLD_SIZE variable with percentages on the bars
ggplot(prop_data, aes(x = HOUSEHOLD_SIZE, y = prop, fill = HOUSEHOLD_SIZE)) +
  geom_col() +
  geom_text(aes(label = paste0(round(prop*100), "%")), position = position_stack(vjust = 0.5)) +
  labs(title = "Relative Frequency of Working Condition Change", x = "HOUSEHOLD_SIZE", y = "Proportion") +
  theme_classic()

#### 3.3.2.12 WORKS_FROM_HOME
final_data_frame %>%
  count(WORKS_FROM_HOME) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the WORKS_FROM_HOME variable with percentages on the bars
ggplot(prop_data, aes(x = WORKS_FROM_HOME, y = prop, fill = WORKS_FROM_HOME)) +
  geom_col() +
  geom_text(aes(label = paste0(round(prop*100), "%")), position = position_stack(vjust = 0.5)) +
  labs(title = "Relative Frequency of Working Condition Change", x = "WORKS_FROM_HOME", y = "Proportion") +
  theme_classic()

#### 3.3.2.13 HIGHEST_EDUCATION_REACHED
final_data_frame %>%
  count(HIGHEST_EDUCATION_REACHED) %>%
  mutate(prop = n / sum(n)) -> prop_data

# Plot the relative frequencies of the HIGHEST_EDUCATION_REACHED variable with percentages on the bars
ggplot(prop_data, aes(x = HIGHEST_EDUCATION_REACHED, y = prop, fill = HIGHEST_EDUCATION_REACHED)) +
  geom_col() +
  geom_text(aes(label = paste0(round(prop*100), "%")), position = position_stack(vjust = 0.5)) +
  labs(title = "Relative Frequency of Working Condition Change", x = "HIGHEST_EDUCATION_REACHED", y = "Proportion") +
  theme_classic()
#######

# filter(!is.na(WORKS_FROM_HOME)) %>% #fieleicht bei allen anderen einbauen, da NA nicht wirklich aussage kreftig (kleine menge von NA)

## 3.3.3 Bivariabbel
#### 3.3.3.1 SEX
ggplot(final_data_frame, aes(x = SATISFACTION_CHANGE, fill = SEX)) +
  geom_bar(position = "dodge", alpha = 0.8) +
  labs(x = "Satisfaction Change", y = "Count", fill = "Sex") +
  theme(axis.text = element_text(size = 12),
        axis.title = element_text(size = 14),
        legend.position = c(0.8, 0.2),
        legend.title = element_text(size = 12)) +
  scale_fill_manual(values = c("#4B4E6D", "#DAA49A"))

#### 3.3.3.2 AGE
ggplot(final_data_frame, aes(x = SATISFACTION_CHANGE, y = AGE)) +
  geom_boxplot() +
  labs(x = "Satisfaction Change", y = "Age") +
  theme(axis.text = element_text(size = 12),
        axis.title = element_text(size = 14))

#### 3.3.3.3 Canton
# Ich weis nicht was für einen graphen hierbei zu generieren (müssen dies noch mal anschauen)
ggplot(final_data_frame, aes(x = CANTON, fill = SATISFACTION_CHANGE)) +
  geom_bar() +
  labs(x = "Canton", y = "Count", fill = "Satisfaction Change") +
  scale_fill_manual(values = c("#4B4E6D", "#DAA49A", "#6B9080")) +
  theme(axis.text = element_text(size = 12),
        axis.title = element_text(size = 14),
        legend.position = "bottom",
        legend.title = element_text(size = 12))

#### 3.3.3.4 RELATIONSHIP_STATUS
# create a table with counts of each combination of the two variables
counts_df <- table(final_data_frame$SATISFACTION_CHANGE, final_data_frame$RELATIONSHIP_STATUS)

# convert the table to a data frame
counts_df <- as.data.frame.matrix(counts_df)

# add a column for the SATISFACTION_CHANGE categories
counts_df$SATISFACTION_CHANGE <- rownames(counts_df)

# convert the data frame to a long format
counts_df <- reshape2::melt(counts_df, id.vars = "SATISFACTION_CHANGE")

# plot the stacked bar plot
ggplot(counts_df, aes(x = variable, y = value, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  labs(x = "Relationship Status", y = "Count", fill = "Satisfaction Change")

#### 3.3.3.5 WORKINGCONDITION_CHANGE
final_data_frame %>%
  count(WORKINGCONDITION_CHANGE, SATISFACTION_CHANGE) %>%
  group_by(WORKINGCONDITION_CHANGE) %>%
  mutate(perc = n/sum(n) * 100) %>%
  ggplot(aes(x = WORKINGCONDITION_CHANGE, y = n, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "dodge") +
  geom_text(aes(label = paste0(round(perc), "%"), y = n + 2), position = position_dodge(0.9), size = 3) +
  labs(x = "Working Condition Change", y = "Count", fill = "Satisfaction Change")

#### 3.3.3.6 CORONA_INFECTION
# Fieleicht passen wir noch die CORONA_INFECTION an, so das nur YES und NO steht
final_data_frame %>%
  count(CORONA_INFECTION, SATISFACTION_CHANGE) %>%
  group_by(CORONA_INFECTION) %>%
  mutate(perc = n/sum(n) * 100) %>%
  ggplot(aes(x = CORONA_INFECTION, y = n, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  geom_text(aes(label = paste0(round(perc), "%"), y = n + 2), position = position_dodge(0.9), size = 3) +
  labs(x = "Working Condition Change", y = "Count", fill = "Satisfaction Change") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

#### 3.3.3.7 Y_INCOME_MEMBER
ggplot(final_data_frame, aes(x = SATISFACTION_CHANGE, y = Y_INCOME_MEMBER)) +
  geom_boxplot(fill = "skyblue") +
  labs(x = "Satisfaction Change", y = "Yearly Income of Member") +
  scale_y_log10()

#### 3.3.3.8 FINANCIAL_PROBLEMS_Y
counts_df <- final_data_frame %>%
  group_by(FINANCIAL_PROBLEMS_Y, SATISFACTION_CHANGE) %>%
  summarize(count = n()) %>%
  mutate(prop = count / sum(count) * 100)

# Create stacked bar chart
ggplot(counts_df, aes(x = FINANCIAL_PROBLEMS_Y, y = prop, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity") +
  scale_fill_manual(values = c("#0072B2", "#E69F00", "#009E73"), name = "Satisfaction Change") +
  ylab("Percentage") +
  theme_classic() +
  theme(legend.position = "bottom") +
  geom_text(aes(label = paste0(round(prop), "%")), position = position_stack(vjust = 0.5))

#### 3.3.3.9 UNEMPLOYED
final_data_frame %>%
  count(UNEMPLOYED, SATISFACTION_CHANGE) %>%
  group_by(UNEMPLOYED) %>%
  mutate(freq = n/sum(n)) %>%
  ggplot(aes(x = UNEMPLOYED, y = freq, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  labs(x = "Unemployed", y = "Relative Frequency", fill = "Satisfaction Change")

#### 3.3.3.10 HOUSEHOLD_SIZE
final_data_frame %>%
  count(HOUSEHOLD_SIZE, SATISFACTION_CHANGE) %>%
  group_by(HOUSEHOLD_SIZE) %>%
  mutate(freq = n/sum(n)) %>%
  ggplot(aes(x = HOUSEHOLD_SIZE, y = freq, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  labs(x = "HOUSEHOLD_SIZE", y = "Relative Frequency", fill = "Satisfaction Change")

#### 3.3.3.11 WORKS_FROM_HOME
final_data_frame %>%
  filter(!is.na(WORKS_FROM_HOME)) %>% #fieleicht bei allen anderen einbauen, da NA nicht wirklich aussage kreftig (kleine menge von NA)
  count(WORKS_FROM_HOME, SATISFACTION_CHANGE) %>%
  group_by(WORKS_FROM_HOME) %>%
  mutate(freq = n/sum(n)) %>%
  ggplot(aes(x = WORKS_FROM_HOME, y = freq, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  labs(x = "WORKS_FROM_HOME", y = "Relative Frequency", fill = "Satisfaction Change")

#### 3.3.3.12 HIGHEST_EDUCATION_REACHED
final_data_frame %>%
  filter(!is.na(HIGHEST_EDUCATION_REACHED)) %>% #fieleicht bei allen anderen einbauen, da NA nicht wirklich aussage kreftig (kleine menge von NA)
  count(HIGHEST_EDUCATION_REACHED, SATISFACTION_CHANGE) %>%
  group_by(HIGHEST_EDUCATION_REACHED) %>%
  mutate(freq = n/sum(n)) %>%
  ggplot(aes(x = HIGHEST_EDUCATION_REACHED, y = freq, fill = SATISFACTION_CHANGE)) +
  geom_bar(stat = "identity", position = "stack") +
  labs(x = "HIGHEST_EDUCATION_REACHED", y = "Relative Frequency", fill = "Satisfaction Change") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
