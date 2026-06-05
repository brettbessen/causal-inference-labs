# R Labs — Experiments and Causal Inference

**Brett Bessen** · Tec de Monterrey · Spring 2025

Companion R labs for *Experiments and Causal Inference*. Each folder contains the lab source (`.Rmd` or `.R`) and rendered output (`.html` or `.pdf`). Labs that require external data include a `README.txt` with download instructions.

---

## Contents

| Lab | Topic | Description | Data |
|-----|-------|-------------|------|
| 1 | R Basics | Objects, vectors, data frames, and loading packages | — |
| 2 | Descriptive Statistics | Bar charts, histograms, cross-tabulations, and group means | LAPOP Mexico 2023 |
| 3 | Central Limit Theorem | Simulation-based demonstration of the CLT and sampling distributions | — |
| 4 | Bivariate Hypothesis Testing | Chi-squared tests, t-tests, and bivariate correlation | LAPOP Mexico 2019 |
| 5 | Regression I | Simple OLS; interpreting coefficients, SEs, and model fit | — |
| 6 | Regression II | Multiple regression with controls and model comparison | — |
| 7 | Regression Diagnostics | Residual plots, influential observations, and multicollinearity | — |
| 8a | Analyzing Experiments | Estimating ATEs; randomization checks and covariate adjustment | — |
| 8b | Treatment Effects and Uncertainty | ATEs with regression, subgroup effects, multiple comparisons, and power | LAPOP Colombia 2023 |
| 9 | Interactions | Interaction terms; marginal effects and interaction plots | — |
| 10 | Mediation | Causal mediation analysis; direct and indirect effects | — |
| 11 | Instrumental Variables | 2SLS estimation; weak instruments and the first-stage F-test | — |
| 12 | Regression Discontinuity | Sharp RD design; local linear regression and bandwidth selection | — |
| 13 | Time Series Basics | Trends, autocorrelation, and country-year panel data | V-Dem v14 (install `vdemdata`) |
| 14 | Difference in Differences | Two-way fixed effects DiD; parallel trends and event-study plots | — |
| 15 | Event Studies | Dynamic treatment effects and leads/lags | — |
| 16 | Matching | Propensity score and exact matching; balance checks and ATT | — |
| — | Outputting Your Results | Exporting clean tables and plots to Word, PDF, and HTML | — |

---

## Data

**LAPOP** (Labs 2, 4, 8b) — Download the dataset and questionnaire from the LAPOP raw data archive:
[https://www.vanderbilt.edu/lapop/raw-data.php](https://www.vanderbilt.edu/lapop/raw-data.php)

**V-Dem** (Lab 13) — Data are loaded via the `vdemdata` R package. Install with:

```r
install.packages("devtools")
devtools::install_github("vdeminstitute/vdemdata")
```
