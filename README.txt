R Labs - Experiments and Causal Inference (Spring 2025)
Brett Bessen, Tec de Monterrey

These are the companion R labs for Experiments and Causal Inference,
taught at Tec de Monterrey in Spring 2025. Each folder contains the
lab source (.Rmd or .R) and rendered output (.html or .pdf).

Labs that use external datasets include a README.txt with download
instructions.

------------------------------------------------------------------------
CONTENTS
------------------------------------------------------------------------

Lab 1  - R Basics
         Introduction to R: objects, vectors, data frames, basic
         operations, and loading packages.

Lab 2  - Descriptive Statistics                [LAPOP Mexico 2023]
         Summarizing categorical and continuous variables; bar charts,
         histograms, boxplots, cross-tabulations, and group means.

Lab 3  - Central Limit Theorem
         Simulation-based demonstration of the CLT and sampling
         distributions.

Lab 4  - Bivariate Hypothesis Testing          [LAPOP Mexico 2019]
         Chi-squared tests, t-tests for difference in means, and
         bivariate correlation with significance tests.

Lab 5  - Regression I
         Simple OLS regression; interpretation of coefficients,
         standard errors, and model fit using US states data.

Lab 6  - Regression II
         Multiple regression with controls; model comparison and
         output tables using ANES data.

Lab 7  - Regression Diagnostics
         Residual plots, influential observations, heteroskedasticity,
         and multicollinearity using Mexican states data.

Lab 8a - Analyzing Experiments
         Estimating average treatment effects; randomization checks
         and covariate adjustment.

Lab 8b - Treatment Effects and Uncertainty     [LAPOP Colombia 2023]
         ATEs with regression, subgroup effects, multiple comparisons
         and corrections, and power analysis.

Lab 9  - Interactions
         Interaction terms in OLS; marginal effects and interaction
         plots using ANES data.

Lab 10 - Mediation
         Causal mediation analysis; direct and indirect effects using
         the mediation package.

Lab 11 - Instrumental Variables
         2SLS estimation; weak instruments and the first-stage F-test
         using the AJR colonial origins data.

Lab 12 - Regression Discontinuity
         Sharp RD design; local linear regression, bandwidth selection,
         and continuity checks.

Lab 13 - Time Series Basics                    [V-Dem via vdemdata]
         Working with time series data; trends, autocorrelation, and
         panel/country-year data using V-Dem.

Lab 14 - Difference in Differences
         Two-way fixed effects DiD; parallel trends and event-study
         plots.

Lab 15 - Event Studies
         Event-study designs; dynamic treatment effects and leads/lags
         using presidential approval data.

Lab 16 - Matching
         Propensity score and exact matching; balance checks and ATT
         estimation using the MatchIt package.

Supplemental - Outputting Your Results
         Exporting clean regression tables and plots to Word, PDF,
         and HTML using modelsummary and ggplot2.

------------------------------------------------------------------------

LAPOP data (Labs 2, 4, 8b) must be downloaded separately from:
https://www.vanderbilt.edu/lapop/raw-data.php

V-Dem data (Lab 13) is loaded via the vdemdata R package:
https://github.com/vdeminstitute/vdemdata
