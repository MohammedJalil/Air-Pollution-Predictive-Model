# 🌬️ Air Pollution Predictive Model - Quick Demo
# This script provides a quick overview of the project capabilities

cat("🌬️ Air Pollution Predictive Model - Quick Demo\n")
cat("==============================================\n\n")

# Load required packages (install if needed)
required_packages <- c("tidyverse", "randomForest", "gbm", "kknn")

# Function to install and load packages
load_packages <- function(packages) {
  for (pkg in packages) {
    if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
      cat("Installing", pkg, "...\n")
      install.packages(pkg, dependencies = TRUE)
    }
    library(pkg, character.only = TRUE)
    cat("✓", pkg, "loaded\n")
  }
}

cat("Loading required packages...\n")
load_packages(required_packages)

# Demo data (small sample for demonstration)
cat("\n📊 Creating demo dataset...\n")
set.seed(123)
demo_data <- data.frame(
  CMAQ = rnorm(100, mean = 15, sd = 5),
  imp_a500 = runif(100, 0, 1),
  imp_a1000 = runif(100, 0, 1),
  imp_a5000 = runif(100, 0, 1),
  lat = runif(100, 25, 50),
  lon = runif(100, -125, -65),
  zcta_pop = rpois(100, 50000)
)

# Generate synthetic PM2.5 values based on predictors
demo_data$value <- 10 + 
                   0.3 * demo_data$CMAQ + 
                   2 * demo_data$imp_a500 + 
                   1.5 * demo_data$imp_a1000 + 
                   0.8 * demo_data$imp_a5000 +
                   rnorm(100, 0, 2)

cat("✓ Demo dataset created with", nrow(demo_data), "samples\n")

# Split data
train_size <- floor(0.8 * nrow(demo_data))
train_indices <- sample(seq_len(nrow(demo_data)), size = train_size)
train_data <- demo_data[train_indices, ]
test_data <- demo_data[-train_indices, ]

cat("✓ Data split: Training =", nrow(train_data), "Testing =", nrow(test_data), "\n\n")

# Quick model demonstration
cat("🤖 Training Machine Learning Models...\n")

# 1. Linear Regression
cat("1. Linear Regression...\n")
lm_model <- lm(value ~ CMAQ + imp_a500 + imp_a1000 + imp_a5000, data = train_data)
lm_pred <- predict(lm_model, test_data)
lm_rmse <- sqrt(mean((test_data$value - lm_pred)^2))
cat("   RMSE:", round(lm_rmse, 4), "\n")

# 2. Random Forest
cat("2. Random Forest...\n")
rf_model <- randomForest(value ~ ., data = train_data, ntree = 100)
rf_pred <- predict(rf_model, test_data)
rf_rmse <- sqrt(mean((test_data$value - rf_pred)^2))
cat("   RMSE:", round(rf_rmse, 4), "\n")

# 3. Gradient Boosting
cat("3. Gradient Boosting...\n")
gb_model <- gbm(value ~ ., data = train_data, n.trees = 100, distribution = "gaussian")
gb_pred <- predict(gb_model, test_data, n.trees = 100)
gb_rmse <- sqrt(mean((test_data$value - gb_pred)^2))
cat("   RMSE:", round(gb_rmse, 4), "\n")

# Model comparison
cat("\n📈 Model Performance Comparison:\n")
cat("================================\n")
cat("Linear Regression: RMSE =", round(lm_rmse, 4), "\n")
cat("Random Forest:     RMSE =", round(rf_rmse, 4), "\n")
cat("Gradient Boosting: RMSE =", round(gb_rmse, 4), "\n")

best_model <- c("Linear Regression", "Random Forest", "Gradient Boosting")[which.min(c(lm_rmse, rf_rmse, gb_rmse))]
cat("\n🏆 Best Model:", best_model, "\n")

# Quick visualization
cat("\n📊 Creating quick visualization...\n")
library(ggplot2)

# Actual vs Predicted plot
comparison_data <- data.frame(
  Actual = test_data$value,
  Linear = lm_pred,
  RandomForest = rf_pred,
  GradientBoosting = gb_pred
)

# Reshape for plotting
plot_data <- tidyr::gather(comparison_data, Model, Predicted, -Actual)

p <- ggplot(plot_data, aes(x = Actual, y = Predicted, color = Model)) +
  geom_point(alpha = 0.6) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "black") +
  labs(title = "Actual vs Predicted PM2.5 Values",
       subtitle = "Quick Demo Results",
       x = "Actual PM2.5",
       y = "Predicted PM2.5") +
  theme_minimal() +
  facet_wrap(~Model, scales = "free")

print(p)

cat("\n🎉 Demo completed successfully!\n")
cat("This demonstrates the core functionality of the Air Pollution Predictive Model.\n")
cat("For the full analysis, run the complete Project 2.Rmd file.\n\n")

cat("📚 Next Steps:\n")
cat("1. Run 'source(\"requirements.R\")' to install all packages\n")
cat("2. Open 'Project 2.Rmd' in RStudio\n")
cat("3. Click 'Knit' to generate the complete report\n")
cat("4. Explore the full dataset and all model results\n")
