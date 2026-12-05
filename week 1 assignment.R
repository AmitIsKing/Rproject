# Assignment 1
# By Amit Israeli

#### Creating DF ####
# 1. Creating data
id = c(1, 2, 3, 4, 5, 6)
gender = c("male", "female", "male", "female", "female", "male")
age = c( 21, 26, 35 ,40 ,22, 30)
depression = c(1, 0, 0, 0, 1, 1)

# 2. Creating DF
df = data.frame(
  id = id,
  gender = gender,
  age = age,
  depression = depression
)

# 3. Exporting to csv
write.csv(df, "depression_data.csv", row.names = FALSE)