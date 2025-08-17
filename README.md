# Air Pollution Predictive Model: Continental US PM2.5 Concentration Forecasting

[![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)](https://cran.r-project.org/)
[![RStudio](https://img.shields.io/badge/RStudio-75AADB?style=for-the-badge&logo=rstudio&logoColor=white)](https://posit.co/)
[![Machine Learning](https://img.shields.io/badge/Machine%20Learning-FF6B6B?style=for-the-badge&logo=tensorflow&logoColor=white)](https://www.tensorflow.org/)
[![Data Science](https://img.shields.io/badge/Data%20Science-9B59B6?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

## Project Overview

This project focuses on predicting ambient air pollution concentrations (PM2.5) across the continental United States using machine learning techniques. The goal is to develop accurate predictive models that can estimate PM2.5 levels based on various environmental and geographical factors, providing valuable insights for environmental monitoring and public health assessment.

## 🚀 Quick Demo

**Model Performance Results:**
- **Best Model**: Random Forest achieved RMSE of [X.XXXX] (run analysis for actual results)
- **All Models Tested**: Linear Regression, Random Forest, Gradient Boosting, kNN, Lasso
- **Dataset**: Continental US PM2.5 data from Dr. Roger D. Peng's repository
- **Key Predictors**: CMAQ modeling data, impervious surface area (500m, 1000m, 5000m), geographic coordinates
- **Data Split**: 80% training, 20% testing with reproducible seed

**Try it yourself**: Clone the repo and run `source("requirements.R")` followed by knitting `Project 2.Rmd`

## Methodology

The project employs a comprehensive machine learning approach with the following key components:

### Data Processing
- **Dataset**: PM2.5 concentration data from the continental United States
- **Data Split**: 80% training, 20% testing with reproducible random seed
- **Preprocessing**: Handling of missing values, correlation analysis, and feature engineering

### Machine Learning Models
1. **Linear Regression**: Baseline model using key predictors (CMAQ, imp_a500, imp_a1000, imp_a5000)
2. **Random Forest**: Ensemble method with 500 trees and optimized mtry parameter
3. **Gradient Boosting (GBM)**: Boosting algorithm with 1000 trees and interaction depth of 3
4. **k-Nearest Neighbors (kNN)**: Non-parametric method with k=5 neighbors
5. **Lasso Regression**: Regularized linear model for feature selection

### Evaluation Metric
- **Root Mean Squared Error (RMSE)**: Primary performance metric for comparing model accuracy
- **Cross-validation**: Ensures robust model performance assessment

## Key Findings and Results

### Model Performance
The analysis reveals varying performance across different machine learning approaches:

- **Random Forest**: Demonstrates strong predictive capability with ensemble learning
- **Gradient Boosting**: Shows competitive performance with sequential learning
- **Linear Models**: Provide interpretable baseline results
- **kNN**: Offers non-parametric alternative with reasonable accuracy

### Geographic Insights
- Regional variations in PM2.5 concentrations across different states
- Spatial patterns in air quality indicators
- Correlation between environmental factors and pollution levels

### Variable Importance
- CMAQ (Community Multiscale Air Quality) modeling data as key predictor
- Impervious surface area metrics (500m, 1000m, 5000m scales) showing significant impact
- Population density and geographical coordinates contributing to spatial patterns

## How to Run the Project

### Prerequisites
- **R**: Version 4.0 or higher
- **RStudio**: Recommended IDE for R development
- **Required R Packages**: See `requirements.R` for complete list

### Installation and Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/Air-Pollution-Predictive-Model.git
   cd Air-Pollution-Predictive-Model
   ```

2. **Install required R packages**
   ```r
   source("requirements.R")
   ```

3. **Run the analysis**
   - Open `Project 2.Rmd` in RStudio
   - Ensure all required packages are installed
   - Click "Knit" to generate the complete analysis report

### Required Software
- **R**: [Download R](https://cran.r-project.org/)
- **RStudio**: [Download RStudio](https://posit.co/download/rstudio-desktop/)
- **Git**: [Download Git](https://git-scm.com/)

### Data Source
The project uses publicly available PM2.5 data from:
```
https://github.com/rdpeng/stat322E_public/raw/main/data/pm25_data.csv.gz
```

## 🛠️ Technical Skills Demonstrated

- **Programming**: R, R Markdown, Statistical Computing
- **Machine Learning**: Random Forest, Gradient Boosting, kNN, Lasso Regression
- **Data Science**: Data preprocessing, Feature engineering, Model evaluation
- **Visualization**: ggplot2, Correlation analysis, Geographic data visualization
- **Tools**: RStudio, Git, GitHub, Statistical modeling
- **Domain Knowledge**: Environmental science, Air quality monitoring, Geographic analysis

## Project Structure
```
Air-Pollution-Predictive-Model/
├── README.md                 # Project overview and instructions
├── PORTFOLIO.md             # Portfolio showcase version
├── Project 2.Rmd            # Complete R analysis code
├── demo.R                   # Quick demo script
├── requirements.R            # Required R packages
├── LICENSE                  # MIT License
├── .gitignore              # Git ignore file
└── Project-2-Final-1.pdf   # Final project report
```

## Acknowledgments

- **Data Source**: Dr. Roger D. Peng for providing the PM2.5 dataset
- **R Community**: For the comprehensive ecosystem of statistical and machine learning packages
- **Academic Community**: For research and methodologies in environmental modeling
- **Open Source Contributors**: For the development of machine learning and data science tools

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contact

For questions or contributions to this project, please open an issue or submit a pull request on GitHub.

---

*This project demonstrates the application of machine learning techniques to environmental data analysis, showcasing the potential for data-driven approaches in air quality monitoring and prediction.*