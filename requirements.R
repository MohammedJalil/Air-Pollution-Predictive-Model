# Air Pollution Predictive Model - Required R Packages
# This script installs all necessary packages for the project

# Core data manipulation and visualization packages
required_packages <- c(
  "tidyverse",      # Data manipulation and visualization
  "dplyr",          # Data manipulation
  "ggplot2",        # Data visualization
  "readr",          # Data import
  "tidyr",          # Data tidying
  "stringr",        # String manipulation
  "forcats",        # Factor manipulation
  "purrr",          # Functional programming
  "tibble",         # Modern data frames
  "magrittr"        # Pipe operator
)

# Machine learning packages
ml_packages <- c(
  "randomForest",   # Random Forest algorithm
  "gbm",            # Gradient Boosting Machine
  "kknn",           # k-Nearest Neighbors
  "glmnet",         # Lasso and Ridge regression
  "caret",          # Classification and regression training
  "e1071"           # Support vector machines and other ML algorithms
)

# Modeling and evaluation packages
model_packages <- c(
  "tidymodels",     # Modeling framework
  "rsample",        # Resampling methods
  "parsnip",        # Model interface
  "workflows",      # Workflow management
  "yardstick",      # Model metrics
  "broom",          # Statistical model tidying
  "modelr"          # Modeling helpers
)

# Statistical and utility packages
utility_packages <- c(
  "corrplot",       # Correlation visualization
  "scales",         # Scale functions for ggplot2
  "viridis",        # Color palettes
  "gridExtra",      # Grid layout for plots
  "knitr",          # R Markdown processing
  "rmarkdown"       # R Markdown documents
)

# Combine all packages
all_packages <- c(required_packages, ml_packages, model_packages, utility_packages)

# Function to install packages if not already installed
install_if_missing <- function(packages) {
  for (package in packages) {
    if (!require(package, character.only = TRUE, quietly = TRUE)) {
      cat("Installing", package, "...\n")
      install.packages(package, dependencies = TRUE)
      library(package, character.only = TRUE)
      cat(package, "installed and loaded successfully.\n")
    } else {
      cat(package, "is already installed and loaded.\n")
    }
  }
}

# Install all required packages
cat("Installing required packages for Air Pollution Predictive Model...\n")
cat("==============================================================\n\n")

# Install core packages first
cat("Installing core packages...\n")
install_if_missing(required_packages)

# Install machine learning packages
cat("\nInstalling machine learning packages...\n")
install_if_missing(ml_packages)

# Install modeling packages
cat("\nInstalling modeling packages...\n")
install_if_missing(model_packages)

# Install utility packages
cat("\nInstalling utility packages...\n")
install_if_missing(utility_packages)

cat("\n==============================================================\n")
cat("All required packages have been installed and loaded!\n")
cat("You can now run the Project 2.Rmd file.\n")

# Verify all packages are available
cat("\nVerifying package availability...\n")
missing_packages <- c()
for (package in all_packages) {
  if (!require(package, character.only = TRUE, quietly = TRUE)) {
    missing_packages <- c(missing_packages, package)
  }
}

if (length(missing_packages) == 0) {
  cat("✓ All packages are successfully loaded and ready to use.\n")
} else {
  cat("⚠ The following packages could not be loaded:\n")
  cat(paste("  -", missing_packages), sep = "\n")
  cat("\nPlease check for any installation errors above.\n")
}
