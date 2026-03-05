# Package versions used/tested for this project (renv.lock substitute):
# dplyr 1.1.4
# tidyverse (not installed in this environment; set to your local version)
# tidymodels (not installed in this environment; set to your local version)
# tidyr 1.3.1
# corrplot (not installed in this environment; set to your local version)
# superml (not installed in this environment; set to your local version)
# DataExplorer (not installed in this environment; set to your local version)
# caret (not installed in this environment; set to your local version)
# rpart.plot (not installed in this environment; set to your local version)
# tree (not installed in this environment; set to your local version)
# rsample 1.3.1
# rpart 4.1.24
# ggplot2 3.5.2

library(dplyr)
library(tidyverse)
library(tidymodels)
library(tidyr)
library(corrplot)
library(superml)
library(DataExplorer)
library(caret)
library(rpart.plot)
library(tree)
library(rsample)
library(rpart)

# Load data from repository data folder
df <- read.csv("data/credit_customers.csv")

# Basic inspection
head(df, n = 25)
str(df)
names(df)

# EXPLORATORY DATA ANALYSIS
plot_str(df)
plot_missing(df)
plot_histogram(df)
plot_correlation(df, type = "continuous")
plot_bar(df)

# Bar plots of categorical explanatory variables
ggplot(data = df, aes(x = savings_status)) + geom_bar()
ggplot(data = df, aes(x = credit_history, fill = job)) + geom_bar(position = "fill")
ggplot(data = df, aes(x = checking_status)) + geom_bar()
ggplot(data = df, aes(x = purpose)) + geom_bar()
ggplot(data = df, aes(x = employment)) + geom_bar()
ggplot(data = df, aes(x = personal_status)) + geom_bar()
ggplot(data = df, aes(x = other_parties)) + geom_bar()
ggplot(data = df, aes(x = property_magnitude)) + geom_bar()
ggplot(data = df, aes(x = other_payment_plans)) + geom_bar()
ggplot(data = df, aes(x = housing)) + geom_bar()
ggplot(data = df, aes(x = job)) + geom_bar()
ggplot(data = df, aes(x = own_telephone)) + geom_bar()
ggplot(data = df, aes(x = foreign_worker)) + geom_bar()

# DATA SPLITTING
set.seed(2023)
split <- initial_split(df, prop = 0.8)
train <- training(split)
test <- testing(split)

# TRAINING AND FITTING MODEL
model1 <- rpart(class ~ ., data = train, method = "class")

# Evaluate and prune decision tree
printcp(model1)
bestcp <- model1$cptable[which.min(model1$cptable[, "xerror"]), "CP"]
pruned_model1 <- prune(model1, cp = bestcp)

# Save decision tree visualization
png("images/decision_tree.png", width = 1200, height = 800, res = 130)
rpart.plot(pruned_model1, main = "Pruned Decision Tree - German Credit")
dev.off()

# Predictions and confusion matrix
pred <- predict(pruned_model1, test, type = "class")
cm <- table(Predicted = pred, Actual = test$class)
print(cm)

# Save confusion matrix heatmap
cm_df <- as.data.frame(cm)
cm_plot <- ggplot(cm_df, aes(x = Actual, y = Predicted, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), size = 6) +
  scale_fill_gradient(low = "#f5f5f5", high = "#2166ac") +
  labs(title = "Confusion Matrix", x = "Actual", y = "Predicted") +
  theme_minimal(base_size = 14)

ggsave("images/confusion_matrix.png", cm_plot, width = 8, height = 6, dpi = 140)

# Accuracy
accuracy <- sum(diag(cm)) / sum(cm)
message(sprintf("Accuracy: %.2f%%", accuracy * 100))
