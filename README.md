# credit-risk-decision-tree

## Problem Statement
This project builds a binary classifier for **credit risk classification**: predict whether a loan applicant is `good` or `bad` credit risk using applicant and loan attributes.

## Dataset
- **Name:** German Credit Data (UCI Statlog)
- **Source:** UCI Machine Learning Repository
- **Link:** https://archive.ics.uci.edu/dataset/144/statlog+german+credit+data
- **Local file expected by script:** `data/credit_customers.csv`

Note: keep raw data out of version control if needed. The repo includes `data/.gitkeep` to preserve folder structure.

## Approach
- Model: **Decision Tree** (`rpart`)
- Features: **21 variables**
- Target: **binary creditworthiness** (`class`: `good` / `bad`)
- Split: 80/20 train-test with fixed seed (`set.seed(2023)`)
- Post-processing: cost-complexity pruning using the minimum cross-validation error CP value

## Results
- Reported model accuracy: **83%**

### Confusion Matrix Interpretation
An example confusion matrix from this workflow:

|               | Actual Bad | Actual Good |
|---------------|------------|-------------|
| Predicted Bad | 33         | 12          |
| Predicted Good| 26         | 129         |

Interpretation:
- `129` good applicants were correctly classified as good (true positives for `good`).
- `33` bad applicants were correctly classified as bad (true negatives for `good`).
- `12` applicants were predicted bad but were actually good (false negatives for `good`).
- `26` applicants were predicted good but were actually bad (false positives for `good`).

## How to Run
### 1. Prerequisites
- R (recommended: **R >= 4.3**)

### 2. Install packages
Install the packages listed at the top of `Credit_Risk.R`.

### 3. Place data file
Put the CSV at:
- `data/credit_customers.csv`

### 4. Run script
```bash
Rscript Credit_Risk.R
```

Outputs:
- Decision tree plot: `images/decision_tree.png`
- Confusion matrix image: `images/confusion_matrix.png`

## Limitations
- **Accuracy alone can be misleading**, especially with class imbalance.
- In this dataset, about **70%** of observations are `good`; a naive classifier that always predicts `good` already achieves ~70% accuracy.
- A reported 83% is useful, but should be evaluated with additional metrics such as precision, recall, F1-score, ROC-AUC, and cost-sensitive error analysis (false approvals can be expensive).
