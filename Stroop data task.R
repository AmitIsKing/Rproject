
# R course for beginners
# Week 6
# Assignment by Amit

#### LOAD DATA ####

# 1. Load library
library(dplyr)
library(ggplot2)

# 2. Set variables
file_names = dir("data", pattern = "\\.csv$", full.names = TRUE)
df = data.frame()

# 3. Create for loop
for (file_name in file_names) {
  temp_df = read.csv(file_name)
  df = rbind(df, temp_df)
}

# 4. Verify data
print(dim(df))
print(head(df))


#### EXAMINE DATA ####

# 1. Set variables
variables = c("subject", "condition")
counts = c()

# 2. Create for loop
for (variable in variables) {
  counts = c(counts, length(unique(df[[variable]])))
}

# 3. Save results
n_subjects = counts[1]
n_conditions = counts[2]

# 4. Print results
print(c(n_subjects = n_subjects,
        n_conditions = n_conditions))


#### EXAMINE MISSING VALUES ####

# 1. Set variables
variables = c("rt")
missing_counts = c()
missing_percentages = c()

# 2. Create for loop
for (variable in variables) {
  missing_count = sum(is.na(df[[variable]]))
  missing_percentage = missing_count / nrow(df) * 100
  
  missing_counts = c(missing_counts, missing_count)
  missing_percentages = c(missing_percentages, missing_percentage)
}

# 3. Save results
n_missing_rt = missing_counts[1]
percentage_missing_rt = missing_percentages[1]

# 4. Print results
print(c(n_missing_rt = n_missing_rt,
        percentage_missing_rt = percentage_missing_rt))


#### VISUALIZE DATA ####

# 1. Create congruent histogram
congruent_graph = df |>
  filter(condition == "congruent") |>
  ggplot(aes(x = rt)) +
  geom_histogram() +
  labs(
    title = "Reaction Times - Congruent Condition",
    x = "Reaction Time",
    y = "Frequency"
  )

# 2. Create incongruent histogram
incongruent_graph = df |>
  filter(condition == "incongruent") |>
  ggplot(aes(x = rt)) +
  geom_histogram() +
  labs(
    title = "Reaction Times - Incongruent Condition",
    x = "Reaction Time",
    y = "Frequency"
  )

# 3. Display graphs
print(congruent_graph)
print(incongruent_graph)
