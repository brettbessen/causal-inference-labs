# R Labs — Experiments and Causal Inference

**Brett Bessen** · Tec de Monterrey · Spring 2025

Companion R labs for *Experiments and Causal Inference*. Each folder contains the lab source (`.Rmd` or `.R`) and rendered output (`.html` or `.pdf`). Labs that require external data include a `README.txt` with download instructions.

---

## Contents

| Lab | Topic | Data |
|-----|-------|------|
| 1 | R Basics | — |
| 2 | Descriptive Statistics | LAPOP Mexico 2023 |
| 3 | Central Limit Theorem | — |
| 4 | Bivariate Hypothesis Testing | LAPOP Mexico 2019 |
| 5 | Regression I | — |
| 6 | Regression II | — |
| 7 | Regression Diagnostics | — |
| 8a | Analyzing Experiments | — |
| 8b | Treatment Effects and Uncertainty | LAPOP Colombia 2023 |
| 9 | Interactions | — |
| 10 | Mediation | — |
| 11 | Instrumental Variables | — |
| 12 | Regression Discontinuity | — |
| 13 | Time Series Basics | V-Dem (R package) |
| 14 | Difference in Differences | — |
| 15 | Event Studies | — |
| 16 | Matching | — |
| — | Outputting Your Results | — |

---

## Data

**LAPOP** (Labs 2, 4, 8b) — Download the dataset and questionnaire from the LAPOP raw data archive:
[https://www.vanderbilt.edu/lapop/raw-data.php](https://www.vanderbilt.edu/lapop/raw-data.php)

**V-Dem** (Lab 13) — Data are loaded via the `vdemdata` R package. Install with:

```r
install.packages("devtools")
devtools::install_github("vdeminstitute/vdemdata")
```
