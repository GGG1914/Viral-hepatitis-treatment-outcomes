# Real-World Treatment Outcomes in Chronic Hepatitis C Patients in Eritrea

A reproducible R analysis of loss to follow-up (LTFU) among patients treated with direct-acting antivirals (DAAs) for chronic hepatitis C, reproducing the survival analysis of my first-author, peer-reviewed study.

## Publication

Ghebremeskel GG, Solomon MB, Achila OO, Mengistu ST, Asmelash RF, Mesfin AB, Hamida ME.
*Real-world treatment outcome of direct-acting antivirals and patient survival rates in chronic hepatitis C virus infection in Eritrea.*
Scientific Reports. 2023;13:20792.
[https://doi.org/10.1038/s41598-023-47258-7](https://doi.org/10.1038/s41598-023-47258-7)

The original analysis was carried out in SPSS. This repository re-implements it in R.

## Aim

To identify patient and treatment factors associated with loss to follow-up among patients with chronic hepatitis C receiving DAA treatment at two tertiary hospitals in Asmara, Eritrea.

## Data

The data are owned by the Eritrean Ministry of Health and cannot be shared publicly. The data file is not included in this repository. The code is shared to document the analysis.

- Multicentre retrospective cohort: 238 patients
- Outcome: time to loss to follow-up (days)
- Analysis sample: 168 patients with complete data on all model variables (38 LTFU events)
- Patients who died (n = 18) have no LTFU status and are excluded, as in the original analysis

## Methods

1. **Data preparation:** selection of the outcome and 12 candidate predictors, then removal of patients with missing values (complete-case analysis).
2. **Descriptive survival analysis:** Kaplan-Meier estimates and log-rank tests for each categorical variable.
3. **Univariate Cox regression:** one model per candidate variable.
4. **Multivariate Cox regression:** all 12 candidate variables entered together, reduced by **backward stepwise elimination** using likelihood-ratio tests (removal at p > 0.10). This reproduces the SPSS `COXREG /METHOD=BSTEP` procedure used in the paper.

Candidate variables: hospital, Gender, enrollment year, age, region (zoba), HBsAg testing, HIV status, baseline HCV viral load, DAA regimen, baseline FIB-4 category, baseline AST and baseline ALT.

Backward elimination removed region, sex and HBsAg testing, in that order.

Software: R (base R), `haven` (to read the SPSS file) and `survival`.

## Key results

Final multivariate Cox model (n = 168, 38 LTFU events):

see results in detail in the published manuscript.

These estimates reproduce the adjusted hazard ratios in Table 7 of the published paper.


## Limitations

- **Few events per variable:** the full model estimates 14 coefficients from 38 events (about 2.7 events per coefficient, below the common guide of 10), so estimates are imprecise.
- **Complete-case analysis:** 70 of 238 patients were excluded due to missing data, which may introduce bias. Multiple imputation would be a more robust alternative.
- **Stepwise selection:** selecting variables by p-value can overstate effect sizes and give overly narrow confidence intervals. Pre-specifying adjustment variables (e.g. using a causal diagram) is now generally preferred.
- **Deaths excluded:** patients who died are excluded rather than handled as a competing risk.
- **FIB-4 finding depends on adjustment:** the FIB-4 association is only present after adjustment for AST and ALT, which are themselves part of the FIB-4 calculation.

## Author

Ghirmay Ghebrekidan Ghebremeskel, MD
MPhil Population Health Sciences (Epidemiology), University of Cambridge
[ORCID](https://orcid.org/0000-0002-0275-2279)
