# Exploratory Data Analysis: Top Intelligent People Dataset
# Author: Data Scientist
# Date: 2024

# Load required libraries
library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)
library(scales)
library(corrplot)
library(gridExtra)
library(viridis)
library(knitr)
library(DT)

# Set theme for better visualizations
theme_set(theme_minimal() + 
          theme(plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
                plot.subtitle = element_text(hjust = 0.5, size = 12),
                axis.title = element_text(size = 12),
                axis.text = element_text(size = 10),
                legend.title = element_text(size = 12),
                legend.text = element_text(size = 10)))

# Load the dataset
data <- read_csv("../data/top_intelligent.csv")

# Display basic information about the dataset
cat("=== DATASET OVERVIEW ===\n")
cat("Number of rows:", nrow(data), "\n")
cat("Number of columns:", ncol(data), "\n")
cat("Column names:", paste(names(data), collapse = ", "), "\n\n")

# Display first few rows
cat("=== FIRST FEW ROWS ===\n")
print(head(data, 10))

# Display data structure
cat("\n=== DATA STRUCTURE ===\n")
str(data)

# Display summary statistics
cat("\n=== SUMMARY STATISTICS ===\n")
summary(data)

# Check for missing values
cat("\n=== MISSING VALUES ===\n")
missing_summary <- data %>%
  summarise_all(~sum(is.na(.))) %>%
  gather(key = "Variable", value = "Missing_Count") %>%
  mutate(Missing_Percentage = round(Missing_Count / nrow(data) * 100, 2))

print(missing_summary)

# Data cleaning and preprocessing
cat("\n=== DATA CLEANING ===\n")

# Convert IQ to numeric, handling any non-numeric values
data$IQ <- as.numeric(as.character(data$IQ))

# Convert Birth Year to numeric (note the column name has spaces)
data$`Birth Year` <- as.numeric(as.character(data$`Birth Year`))

# Clean up some inconsistencies in the data
data_clean <- data %>%
  # Remove rows with missing IQ values
  filter(!is.na(IQ)) %>%
  # Remove unrealistic IQ values (above 200 or below 70)
  filter(IQ >= 70 & IQ <= 200) %>%
  # Remove unrealistic birth years (before 1500 or after 2000)
  filter(`Birth Year` >= 1500 & `Birth Year` <= 2000) %>%
  # Create age groups
  mutate(Age_Group = case_when(
    `Birth Year` >= 1900 ~ "20th Century",
    `Birth Year` >= 1800 ~ "19th Century", 
    `Birth Year` >= 1700 ~ "18th Century",
    TRUE ~ "Before 18th Century"
  )) %>%
  # Create IQ categories
  mutate(IQ_Category = case_when(
    IQ >= 180 ~ "Genius (180+)",
    IQ >= 160 ~ "Very Superior (160-179)",
    IQ >= 140 ~ "Superior (140-159)",
    IQ >= 120 ~ "Above Average (120-139)",
    TRUE ~ "Average (70-119)"
  ))

cat("Rows after cleaning:", nrow(data_clean), "\n")
cat("Rows removed:", nrow(data) - nrow(data_clean), "\n")

# 1. IQ Distribution Analysis
cat("\n=== IQ DISTRIBUTION ANALYSIS ===\n")

# Basic IQ statistics
iq_stats <- data_clean %>%
  summarise(
    Mean_IQ = mean(IQ, na.rm = TRUE),
    Median_IQ = median(IQ, na.rm = TRUE),
    SD_IQ = sd(IQ, na.rm = TRUE),
    Min_IQ = min(IQ, na.rm = TRUE),
    Max_IQ = max(IQ, na.rm = TRUE),
    Q1 = quantile(IQ, 0.25, na.rm = TRUE),
    Q3 = quantile(IQ, 0.75, na.rm = TRUE)
  )

print(iq_stats)

# Create IQ distribution plot
iq_hist <- ggplot(data_clean, aes(x = IQ)) +
  geom_histogram(binwidth = 5, fill = "steelblue", alpha = 0.7, color = "black") +
  geom_vline(xintercept = mean(data_clean$IQ, na.rm = TRUE), 
             color = "red", linetype = "dashed", size = 1) +
  geom_vline(xintercept = median(data_clean$IQ, na.rm = TRUE), 
             color = "green", linetype = "dashed", size = 1) +
  labs(title = "Distribution of IQ Scores",
       subtitle = "Red line = Mean, Green line = Median",
       x = "IQ Score",
       y = "Frequency") +
  theme_minimal()

print(iq_hist)

# IQ by category
iq_category_summary <- data_clean %>%
  group_by(IQ_Category) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2)
  ) %>%
  arrange(desc(Count))

print(iq_category_summary)

# 2. Gender Analysis
cat("\n=== GENDER ANALYSIS ===\n")

gender_summary <- data_clean %>%
  group_by(Gender) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE),
    Median_IQ = median(IQ, na.rm = TRUE)
  )

print(gender_summary)

# Gender distribution plot
gender_plot <- ggplot(data_clean, aes(x = Gender, fill = Gender)) +
  geom_bar(alpha = 0.7) +
  geom_text(stat = 'count', aes(label = ..count..), vjust = -0.5) +
  labs(title = "Gender Distribution",
       x = "Gender",
       y = "Count") +
  scale_fill_manual(values = c("Female" = "pink", "Male" = "lightblue")) +
  theme_minimal() +
  theme(legend.position = "none")

print(gender_plot)

# IQ by gender
iq_gender_plot <- ggplot(data_clean, aes(x = Gender, y = IQ, fill = Gender)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "IQ Distribution by Gender",
       x = "Gender",
       y = "IQ Score") +
  scale_fill_manual(values = c("Female" = "pink", "Male" = "lightblue")) +
  theme_minimal() +
  theme(legend.position = "none")

print(iq_gender_plot)

# 3. Field of Expertise Analysis
cat("\n=== FIELD OF EXPERTISE ANALYSIS ===\n")

field_summary <- data_clean %>%
  group_by(`Field of Expertise`) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE),
    Median_IQ = median(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(field_summary)

# Top fields plot
top_fields <- field_summary %>%
  head(10)

field_plot <- ggplot(top_fields, aes(x = reorder(`Field of Expertise`, Count), y = Count)) +
  geom_bar(stat = "identity", fill = "steelblue", alpha = 0.7) +
  coord_flip() +
  labs(title = "Top 10 Fields of Expertise",
       x = "Field of Expertise",
       y = "Count") +
  theme_minimal()

print(field_plot)

# IQ by field
iq_field_plot <- ggplot(data_clean, aes(x = reorder(`Field of Expertise`, IQ, FUN = median), y = IQ)) +
  geom_boxplot(fill = "lightgreen", alpha = 0.7) +
  coord_flip() +
  labs(title = "IQ Distribution by Field of Expertise",
       x = "Field of Expertise",
       y = "IQ Score") +
  theme_minimal()

print(iq_field_plot)

# 4. Country Analysis
cat("\n=== COUNTRY ANALYSIS ===\n")

country_summary <- data_clean %>%
  group_by(Country) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE),
    Median_IQ = median(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(country_summary)

# Top countries plot
top_countries <- country_summary %>%
  head(15)

country_plot <- ggplot(top_countries, aes(x = reorder(Country, Count), y = Count)) +
  geom_bar(stat = "identity", fill = "orange", alpha = 0.7) +
  coord_flip() +
  labs(title = "Top 15 Countries by Number of Intelligent People",
       x = "Country",
       y = "Count") +
  theme_minimal()

print(country_plot)

# 5. Birth Year and Age Analysis
cat("\n=== BIRTH YEAR AND AGE ANALYSIS ===\n")

# Birth year distribution
birth_year_plot <- ggplot(data_clean, aes(x = `Birth Year`)) +
  geom_histogram(binwidth = 20, fill = "purple", alpha = 0.7, color = "black") +
  labs(title = "Distribution of Birth Years",
       x = "Birth Year",
       y = "Frequency") +
  theme_minimal()

print(birth_year_plot)

# Age groups analysis
age_group_summary <- data_clean %>%
  group_by(Age_Group) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE),
    Median_IQ = median(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(age_group_summary)

age_group_plot <- ggplot(data_clean, aes(x = Age_Group, fill = Age_Group)) +
  geom_bar(alpha = 0.7) +
  geom_text(stat = 'count', aes(label = ..count..), vjust = -0.5) +
  labs(title = "Distribution by Age Group",
       x = "Age Group",
       y = "Count") +
  theme_minimal() +
  theme(legend.position = "none")

print(age_group_plot)

# 6. Awards Analysis
cat("\n=== AWARDS ANALYSIS ===\n")

awards_summary <- data_clean %>%
  group_by(Awards) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(awards_summary)

# Top awards
top_awards <- awards_summary %>%
  head(10)

awards_plot <- ggplot(top_awards, aes(x = reorder(Awards, Count), y = Count)) +
  geom_bar(stat = "identity", fill = "gold", alpha = 0.7) +
  coord_flip() +
  labs(title = "Top 10 Award Types",
       x = "Awards",
       y = "Count") +
  theme_minimal()

print(awards_plot)

# 7. Education Analysis
cat("\n=== EDUCATION ANALYSIS ===\n")

education_summary <- data_clean %>%
  group_by(Education) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(education_summary)

# Top education types
top_education <- education_summary %>%
  head(10)

education_plot <- ggplot(top_education, aes(x = reorder(Education, Count), y = Count)) +
  geom_bar(stat = "identity", fill = "darkgreen", alpha = 0.7) +
  coord_flip() +
  labs(title = "Top 10 Education Types",
       x = "Education",
       y = "Count") +
  theme_minimal()

print(education_plot)

# 8. Correlation Analysis
cat("\n=== CORRELATION ANALYSIS ===\n")

# Create correlation matrix for numeric variables
numeric_data <- data_clean %>%
  select(IQ, `Birth Year`) %>%
  na.omit()

if(nrow(numeric_data) > 1) {
  correlation_matrix <- cor(numeric_data)
  print(correlation_matrix)
  
  # Correlation plot
  corrplot(correlation_matrix, method = "color", type = "upper", 
           order = "hclust", tl.cex = 0.8, tl.col = "black")
}

# 9. Notable Works Analysis
cat("\n=== NOTABLE WORKS ANALYSIS ===\n")

# Extract unique notable works
notable_works <- data_clean %>%
  group_by(`Notable Works`) %>%
  summarise(
    Count = n(),
    Mean_IQ = mean(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count)) %>%
  head(15)

print(notable_works)

# 10. Influence Analysis
cat("\n=== INFLUENCE ANALYSIS ===\n")

influence_summary <- data_clean %>%
  group_by(Influence) %>%
  summarise(
    Count = n(),
    Percentage = round(n() / nrow(data_clean) * 100, 2),
    Mean_IQ = mean(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Count))

print(influence_summary)

# Top influences
top_influences <- influence_summary %>%
  head(10)

influence_plot <- ggplot(top_influences, aes(x = reorder(Influence, Count), y = Count)) +
  geom_bar(stat = "identity", fill = "darkred", alpha = 0.7) +
  coord_flip() +
  labs(title = "Top 10 Areas of Influence",
       x = "Influence",
       y = "Count") +
  theme_minimal()

print(influence_plot)

# 11. Multivariate Analysis
cat("\n=== MULTIVARIATE ANALYSIS ===\n")

# IQ vs Birth Year scatter plot
iq_birth_plot <- ggplot(data_clean, aes(x = `Birth Year`, y = IQ, color = Gender)) +
  geom_point(alpha = 0.6, size = 2) +
  geom_smooth(method = "lm", se = TRUE, alpha = 0.3) +
  labs(title = "IQ vs Birth Year by Gender",
       x = "Birth Year",
       y = "IQ Score",
       color = "Gender") +
  scale_color_manual(values = c("Female" = "pink", "Male" = "lightblue")) +
  theme_minimal()

print(iq_birth_plot)

# IQ by Field and Gender
iq_field_gender_plot <- ggplot(data_clean, aes(x = `Field of Expertise`, y = IQ, fill = Gender)) +
  geom_boxplot(alpha = 0.7) +
  coord_flip() +
  labs(title = "IQ Distribution by Field and Gender",
       x = "Field of Expertise",
       y = "IQ Score",
       fill = "Gender") +
  scale_fill_manual(values = c("Female" = "pink", "Male" = "lightblue")) +
  theme_minimal()

print(iq_field_gender_plot)

# 12. Summary Statistics Table
cat("\n=== SUMMARY STATISTICS TABLE ===\n")

summary_table <- data_clean %>%
  group_by(`Field of Expertise`) %>%
  summarise(
    Count = n(),
    Mean_IQ = round(mean(IQ, na.rm = TRUE), 2),
    Median_IQ = round(median(IQ, na.rm = TRUE), 2),
    SD_IQ = round(sd(IQ, na.rm = TRUE), 2),
    Min_IQ = min(IQ, na.rm = TRUE),
    Max_IQ = max(IQ, na.rm = TRUE)
  ) %>%
  arrange(desc(Mean_IQ))

print(summary_table)

# 13. Key Insights
cat("\n=== KEY INSIGHTS ===\n")

cat("1. Dataset Overview:\n")
cat("   - Total records:", nrow(data_clean), "\n")
cat("   - Average IQ:", round(mean(data_clean$IQ, na.rm = TRUE), 2), "\n")
cat("   - IQ range:", min(data_clean$IQ, na.rm = TRUE), "to", max(data_clean$IQ, na.rm = TRUE), "\n\n")

cat("2. Gender Distribution:\n")
gender_dist <- table(data_clean$Gender)
cat("   - Female:", gender_dist["Female"], "(", round(gender_dist["Female"]/nrow(data_clean)*100, 1), "%)\n")
cat("   - Male:", gender_dist["Male"], "(", round(gender_dist["Male"]/nrow(data_clean)*100, 1), "%)\n\n")

cat("3. Top Fields of Expertise:\n")
top_3_fields <- field_summary %>% head(3)
for(i in 1:nrow(top_3_fields)) {
  cat("   ", i, ".", top_3_fields$`Field of Expertise`[i], ":", top_3_fields$Count[i], "people\n")
}
cat("\n")

cat("4. Top Countries:\n")
top_3_countries <- country_summary %>% head(3)
for(i in 1:nrow(top_3_countries)) {
  cat("   ", i, ".", top_3_countries$Country[i], ":", top_3_countries$Count[i], "people\n")
}
cat("\n")

cat("5. Age Distribution:\n")
age_dist <- table(data_clean$Age_Group)
for(i in 1:length(age_dist)) {
  cat("   -", names(age_dist)[i], ":", age_dist[i], "(", round(age_dist[i]/nrow(data_clean)*100, 1), "%)\n")
}

# Save plots to file
cat("\n=== SAVING PLOTS ===\n")
ggsave("../plots/iq_distribution.png", iq_hist, width = 10, height = 6)
ggsave("../plots/gender_distribution.png", gender_plot, width = 8, height = 6)
ggsave("../plots/field_distribution.png", field_plot, width = 10, height = 8)
ggsave("../plots/country_distribution.png", country_plot, width = 10, height = 8)
ggsave("../plots/birth_year_distribution.png", birth_year_plot, width = 10, height = 6)
ggsave("../plots/iq_vs_birth_year.png", iq_birth_plot, width = 10, height = 6)

cat("Plots saved successfully!\n")
cat("EDA completed successfully!\n") 