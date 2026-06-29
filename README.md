# Econometrics Project – Does IQ Affect Wages? (Academic Project)

## Overview

This project is an empirical econometrics analysis conducted using Stata, aiming to investigate the relationship between cognitive ability (IQ) and wages.

The central research question is:

> Does IQ have a statistically significant effect on wages?

The analysis is based on the well-known Card dataset and applies standard econometric techniques including OLS regression, robustness checks, and instrumental variable estimation.

---

## Dataset

The dataset used is the `card.dta` dataset from Wooldridge:

- Source: http://fmwww.bc.edu/ec-p/data/wooldridge/card.dta
- Cross-sectional data on wages, education, cognitive ability, and family background variables

---

## Methodology

### 1. Exploratory Data Analysis

The first step consists of:
- summary statistics
- distribution analysis of key variables
- correlation analysis between wage, IQ, education, and experience
- graphical inspection (scatter plots and histograms)

---

### 2. Baseline OLS Regressions

A sequence of linear regressions is estimated to study the effect of IQ on wages:

- Wage ~ IQ
- Wage ~ IQ + parental education
- Wage ~ IQ + parental education + experience
- Wage ~ IQ + controls (education, experience, etc.)

Robust standard errors are used throughout the analysis.

---

### 3. Interaction Effects

An interaction model is estimated to test heterogeneity in the effect of IQ:

- IQ × parental education level

This allows investigation of whether the return to IQ differs across background conditions.

---

### 4. Endogeneity and Instrumental Variables

To address potential endogeneity of IQ, an instrumental variable approach is used:

- First stage: IQ ~ instrument + controls
- Second stage (2SLS): Wage ~ predicted IQ + controls

The instrument used is `libcrd14`.

---

## Key Results

The project compares:
- OLS estimates with increasing controls
- IV estimates to address bias
- robustness of the IQ–wage relationship

The results are reported using:
- coefficient estimates
- standard errors
- R² and sample size

---

## Econometric Tools Used

- OLS regression
- Robust standard errors
- Correlation analysis
- Interaction terms
- Instrumental Variables (2SLS)

---

## Software

- Stata

---

## Research Objective

This project aims to:
- understand the causal relationship between cognitive ability and wages
- apply core econometric methods covered in coursework
- address potential omitted variable bias and endogeneity

---

## Limitations

- Cross-sectional data only
- Potential instrument validity constraints
- Simplified labor market model
- Limited set of controls

---

## Conclusion

The analysis provides an empirical assessment of the relationship between IQ and wages, highlighting how the estimated effect varies depending on model specification and identification strategy (OLS vs IV).
