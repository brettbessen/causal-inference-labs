# R Labs — Experiments and Causal Inference

**Brett Bessen** · Tec de Monterrey · Spring 2025

Companion R labs for *Experiments and Causal Inference*. Each folder contains the lab source (`.Rmd` or `.R`) and rendered output (`.html` or `.pdf`). Labs that require external data include a `README.txt` with download instructions.

---

## Contents

| Lab | Topic | Description | Data |
|-----|-------|-------------|------|
| [1](<Lab 01 - R Basics/>) | R Basics | Objects, vectors, data frames, functions, and basic plots | — |
| [2](<Lab 02 - Descriptive Statistics/>) | Descriptive Statistics | Bar charts, histograms, cross-tabulations, and group means | LAPOP Mexico 2023 |
| [3](<Lab 03 - CLT/>) | Central Limit Theorem | Simulation-based demonstration of the CLT, sampling distributions, and confidence intervals | — |
| [4](<Lab 04 - Bivariate Hypothesis Testing/>) | Bivariate Hypothesis Testing | Chi-squared tests, t-tests, and bivariate correlation | LAPOP Mexico 2019 |
| [5](<Lab 05 - Regression Pt 1/>) | Regression I | Bivariate and multiple OLS regression; residuals and coefficient plots | — |
| [6](<Lab 06 - Regression 2/>) | Regression II | Regression with continuous and categorical predictors; predicted values and plots | — |
| [7](<Lab 07 - Regression Diagnostics/>) | Regression Diagnostics | Influential observations (DFBeta), outlier handling, and multicollinearity (VIF) | — |
| [8a](<Lab 08a - Analyzing Experiments/>) | Analyzing Experiments | Estimating ATEs with t-tests and regression; pre-treatment controls and covariate adjustment | — |
| [8b](<Lab 08b - Analyzing Experiments/>) | Treatment Effects and Uncertainty | ATEs with regression, subgroup effects, multiple comparisons, and power | LAPOP Colombia 2023 |
| [9](<Lab 09 - Interactions/>) | Interactions | Interaction terms; marginal effects and interaction plots | — |
| [10](<Lab 10 - Mediation/>) | Mediation | Causal mediation analysis; direct and indirect effects | — |
| [11](<Lab 11 - Instrumental Variables/>) | Instrumental Variables | 2SLS estimation; first-stage results | — |
| [12](<Lab 12 - Regression Disc/>) | Regression Discontinuity | Sharp RD design; local linear regression and bandwidth selection | — |
| [13](<Lab 13 - Time Series Basics/>) | Time Series Basics | Trends, autocorrelation, and country-year panel data | V-Dem v14 (install `vdemdata`) |
| [14](<Lab 14 - Diff in Diff/>) | Difference in Differences | DiD by hand and with regression; interaction estimator and clustered standard errors | — |
| [15](<Lab 15 - Event Studies/>) | Event Studies | Event study basics | — |
| [16](<Lab 16 - Matching/>) | Matching | Coarsened exact matching (CEM); balance checks and ATT estimation | — |
| [—](<Output your Results/>) | Outputting Your Results | Exporting clean tables and plots to Word, PDF, and HTML | — |

---

## Data

**LAPOP** (Labs 2, 4, 8b) — Download the dataset and questionnaire from the LAPOP raw data archive:
[https://www.vanderbilt.edu/lapop/raw-data.php](https://www.vanderbilt.edu/lapop/raw-data.php)

**V-Dem** (Lab 13) — Data are loaded via the `vdemdata` R package. Install with:

```r
install.packages("devtools")
devtools::install_github("vdeminstitute/vdemdata")
```
