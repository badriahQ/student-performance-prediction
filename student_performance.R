
# STUDENT PERFORMANCE – LOGISTIC REGRESSION PROJECT


library(ggplot2)

# 1) Load Data
df <- read.csv("Students Performance Dataset.csv", stringsAsFactors = FALSE)

# 2) Create Target Variable (Pass_Fail)
df$Pass_Fail <- ifelse(df$Total_Score >= 60, 1, 0)
df$Pass_Fail <- factor(df$Pass_Fail, levels = c(0,1),
                       labels = c("Fail","Pass"))

# 3) Select Variables
model_data <- df[, c(
  "Pass_Fail",
  "Gender",
  "Department",
  "Attendance....",
  "Study_Hours_per_Week",
  "Stress_Level..1.10.",
  "Sleep_Hours_per_Night",
  "Total_Score"
)]

# Convert categorical variables
model_data$Gender <- as.factor(model_data$Gender)
model_data$Department <- as.factor(model_data$Department)

# 4) Train / Test Split
set.seed(123)
train_index <- sample(1:nrow(model_data),
                      size = 0.7 * nrow(model_data))

train_data <- model_data[train_index, ]
test_data  <- model_data[-train_index, ]

# 5) Logistic Regression Model
logit_model <- glm(
  Pass_Fail ~ Gender + Department + Attendance.... +
    Study_Hours_per_Week + Stress_Level..1.10. +
    Sleep_Hours_per_Night,
  data = train_data,
  family = binomial
)

summary(logit_model)

# 6) Predictions & Accuracy
prob_test <- predict(logit_model, newdata = test_data,
                     type = "response")

pred_class <- ifelse(prob_test >= 0.5, "Pass", "Fail")
pred_class <- factor(pred_class, levels = c("Fail","Pass"))

accuracy <- mean(pred_class == test_data$Pass_Fail)
accuracy

# 7) Visualizations (Red / Green)

# Plot 1: Distribution of Pass vs Fail
ggplot(model_data, aes(x = Pass_Fail, fill = Pass_Fail)) +
  geom_bar() +
  scale_fill_manual(values = c("Fail" = "red", "Pass" = "green")) +
  ggtitle("Distribution of Pass vs Fail")

# Plot 2: Attendance vs Total Score by Pass/Fail
ggplot(model_data,
       aes(x = Attendance....,
           y = Total_Score,
           color = Pass_Fail)) +
  geom_point(alpha = 0.6) +
  scale_color_manual(values = c("Fail" = "red", "Pass" = "green")) +
  ggtitle("Attendance vs Total Score by Pass/Fail")

# Plot 3: Predicted Probability of Passing (Test Set)
plot_df <- data.frame(Prob = prob_test, Actual = test_data$Pass_Fail)

ggplot(plot_df, aes(x = Prob, fill = Actual)) +
  geom_histogram(bins = 20, alpha = 0.6, position = "identity") +
  scale_fill_manual(values = c("Fail" = "red", "Pass" = "green")) +
  ggtitle("Predicted Probability of Passing (Test Set)") +
  theme_minimal()
