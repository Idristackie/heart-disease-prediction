
# Heart Disease Risk Prediction

### A Comparative Analysis of Statistical and Machine Learning Models

University of Ghana | Undergraduate Group Research Project | 2026

## Overview

This project compares logistic regression, decision tree and random forest classifiers for predicting heart disease using the Cleveland heart disease dataset. The analysis investigates predictive performance, model interpretability and the reliability of evaluation on a small clinical benchmark dataset.

## Dataset

The original analysis describes 303 records and 13 clinical predictors, with a binary `target` column (0 = No, 1 = Yes in the code).

The required input is `Heart_disease_cleveland_new.csv`. The supplied project CSV is included in the local package beside the R Markdown file.

### Dataset Characteristics

| Characteristic | Description |
|---|---:|
| Total observations | 303 |
| Clinical predictors | 13 |
| Target variable | 1 |
| Patients with heart disease | 139 |
| Patients without heart disease | 164 |
| Missing values | 0 |
| Exact duplicate records | 0 |

The dataset is excluded from Git commits by default until redistribution permissions are confirmed. Do not substitute another Cleveland dataset variant without verifying coding, labels, row order and provenance.

**Data source:** [UCI Heart Disease Dataset](https://archive.ics.uci.edu/dataset/45/heart+disease)

### Dataset Variables

Expected columns: `age`, `sex`, `cp`, `trestbps`, `chol`, `fbs`, `restecg`, `thalach`, `exang`, `oldpeak`, `slope`, `ca`, `thal`, `target`.

## Methodology

- Data audit, descriptive statistics, visualizations, exploratory group comparisons and correlations.
- Stratified 80:20 training/test split (242/61 based on the reported class counts), with seed 123.
- Five repetitions of stratified 10-fold cross-validation on the training set, with shared folds for all three models (150 cross-validation fits).
- Logistic regression: binomial GLM, reference-category indicator encoding for cp, restecg, slope and thal; continuous predictors standardized using fitting-set means and standard deviations.
- Decision tree: Gini splitting, complexity parameter 0.01, minimum split size 20 and maximum depth 5.
- Random forest: 500 trees and four encoded columns considered at each split. Both tree models retain original continuous units and full category indicators.
- Final models refitted on the entire training set and evaluated on held-out patients using accuracy, precision, recall, specificity, F1-score and ROC-AUC.
- Classification threshold: 0.50.
- Model interpretation: odds ratios, VIF, Cook's distance, spline diagnostics, decision tree rules and random forest importance.
- Test-set AUC confidence intervals calculated using DeLong's method.

## Reported Results

The following figures were reported in the original research. The supplied dataset has been inspected, but the models have not been independently rerun during repository preparation.

| Model | Mean CV ROC-AUC | Test ROC-AUC | Test Accuracy |
|---|---:|---:|---:|
| Logistic Regression | 0.886 | **0.937** | **88.5%** |
| Decision Tree | 0.788 | 0.824 | 80.3% |
| Random Forest | **0.899** | 0.922 | 86.9% |

Random forest achieved the highest reported mean cross-validation AUC, whereas logistic regression achieved the highest reported held-out AUC and accuracy. These differences do not establish superiority in other populations.

## Reproduce the Analysis

### Prerequisites

- R
- RStudio (optional)
- Pandoc for R Markdown rendering

### Instructions

1. Ensure the supplied `Heart_disease_cleveland_new.csv` is located in the same directory as `Group_3_Analysis.Rmd`.
2. If cloning from GitHub, obtain the processed dataset separately unless its redistribution has been authorized.
3. Open R in the repository directory and run:

```r
source("install_packages.R")

rmarkdown::render(
  "Group_3_Analysis.Rmd",
  output_format = "html_document"
)
```

Alternatively, open the R Markdown file in RStudio and select **Knit to HTML**.

Word output is also configured in the original file. Figures are generated in the `ggplot_figures/` directory.

Package versions from the original research environment were not supplied. Record `sessionInfo()` after a successful run.

## Limitations

- The small dataset and test sample limit statistical precision and generalizability.
- Full-sample exploratory summaries are descriptive, not independent validation.
- No external validation is provided.
- Feature importance does not establish causal relationships.
- This research is educational and is not a clinically validated diagnostic tool.

## Repository Contents

| File | Description |
|---|---|
| `Group_3_Analysis.Rmd` | Original research analysis |
| `Heart_disease_cleveland_new.csv` | Processed dataset for local reproduction, subject to redistribution permissions |
| `install_packages.R` | R dependency installation script |
| `README.md` | Project documentation, methodology and reproduction instructions |
| `.gitignore` | Excludes local workspace files, generated files and unverified dataset files |

## Credits and Acknowledgements

**Institution:** University of Ghana

**Repository Contributor:** Idris Tackie

**Research Supervisor:** Prof. Eric Nyarko

**Year:** 2026

This project was conducted as part of the undergraduate research requirements at the University of Ghana.

All coauthor names, contributions and permissions should be confirmed before making the repository public.

## License

No open-source license has been assigned pending agreement among the rights holders.
