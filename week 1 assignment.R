# Assignment 1
# By Amit Israeli

#### Creating DF ####
# 1. Creating data
id = 1:100
age = sample(15:40, size = 100, replace = TRUE)
gender = sample(x = c("male", "female"), size = 100, replace = TRUE)
IQ = rnorm(100, mean = 100, sd = 15)
depression = rbinom(100, 1, 0.15)
Anxiety = sample(0:100, 100, replace = TRUE)

# 2. Creating DF
df = data.frame(
  id = id,
  age = age,
  gender = gender,
  iq = IQ,
  depression = depression,
  anxiety = Anxiety
)

# 3. Exporting to csv
write.csv(df, "depression_data.csv", row.names = FALSE)

#### Data Illustration ####
# 1. Calculating age statistics
age_stats = c(
  age_mean = mean(df$age),
  age_sd = sd(df$age),
  age_median = median(df$age),
  age_min = min(df$age),
  age_max = max(df$age)
)
print(age_stats)

# 2. General data statistics
print(summary(df))

# 3. Creating age histogram
hist(df$age, xlab = "Age", main = "Age Distribution")