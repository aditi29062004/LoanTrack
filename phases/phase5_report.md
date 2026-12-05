# LoanTrack – Phase 5 Implementation Report
## Python EDA & Financial Insights

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Target role:** HSBC Analyst Intern – Fraud & Credit Services  
**Phase:** 5 – Python EDA & Financial Insights  
**Status:** Completed; deliverables verified  
**Input dataset:** `data/processed/loans_cleaned.csv`  
**Analysis notebook:** `notebooks/03_financial_eda.ipynb`

---

## 1. Purpose

This report records the implementation changes, analytical features, generated outputs and important findings from Phase 5. It is an implementation/change log for future reference; the detailed business interpretation is maintained separately in `reports/financial_insights.md`.

Phase 5 used the validated cleaned LendingClub dataset to explore portfolio composition, repayment performance, recorded charge-off patterns, collections/recoveries and relationships between financial variables.

## 2. Input data and environment

- Dataset: LendingClub All Loan Data (2007–2018)
- Input file: `data/processed/loans_cleaned.csv`
- Records loaded: 2,260,668
- Selected columns: 18
- Python: 3.11.9
- Pandas: 3.1.2
- NumPy: 2.4.6
- Matplotlib: 3.11.2
- Seaborn: 0.13.2
- Environment: Jupyter Notebook

The notebook loaded the approved cleaned CSV, parsed `issue_d` and `last_pymnt_d` as dates, set display options and verified shape, data types, sample records and memory usage. The source dataset was not modified during EDA.

## 3. Implementation changes and features added

### 3.1 New notebook

Created:

`notebooks/03_financial_eda.ipynb`

The notebook contains the following analysis sections.

| Step | Analysis area | Implemented features |
|---|---|---|
| 1 | Environment and data loading | Library imports, display configuration, cleaned dataset loading, date parsing and schema verification |
| 2 | Univariate financial analysis | Descriptive statistics, distributions and charts for loan amount, interest rate, income, installments and repayment/recovery measures |
| 3 | Portfolio and loan segments | Loan counts, funding, average loan size, average interest rate and portfolio share by grade; purpose and yearly issuance analysis |
| 4 | Repayment performance | Portfolio financial summary, payment-to-funded ratio, status-level repayment comparison and outstanding principal by grade |
| 5 | Delinquency and charge-off | Exact standard `Charged Off` indicator; charge-off share by grade, purpose, income band and loan amount band |
| 6 | Collections and recovery | Total and positive recoveries, recovery averages, positive-recovery participation by grade and purpose |
| 7 | Financial relationships | Pearson and Spearman correlation matrices and correlations with the recorded charge-off indicator |
| 8 | Output generation | Saved chart images, summary tables and financial insights report |

### 3.2 Derived fields and analytical groupings

The notebook added the following analysis-only fields to the in-memory DataFrame:

- `issue_year`: year extracted from `issue_d`.
- `is_charged_off`: binary indicator equal to 1 only when `loan_status` is exactly `Charged Off`.
- `income_band`: annual-income groups: Below $30K, $30K–$50K, $50K–$75K, $75K–$100K, $100K–$150K and Above $150K.
- `loan_amount_band`: loan amount groups from Up to $5K through $30K–$40K.

These are EDA fields; the approved cleaned CSV was not overwritten. Credit-policy `Charged Off` records remained separate from the exact standard `Charged Off` category.

### 3.3 Analysis and visualisation features

- Descriptive statistics using `DataFrame.describe()`.
- Histograms and a boxplot for financial distributions.
- Grouped portfolio summaries by grade, purpose, issue year and loan status.
- Segment-level recorded charged-off shares with explicit counts and denominators.
- Recovery amount and positive-recovery participation analysis.
- Pearson and Spearman correlation calculations and heatmaps.
- CSV export of analytical summary tables.
- PNG export of selected charts.

## 4. Key analytical results recorded

### 4.1 Portfolio and financial distribution

- Average loan amount: **$15,046.93**; median: **$12,900**.
- Average interest rate: **13.09%**; median: **12.62%**.
- Average annual income: **$77,992.43**; median: **$65,000**.
- Average monthly installment: **$445.81**; median: **$377.99**.
- Grades B and C represented **58.10%** of loan records.
- Debt consolidation represented **56.53%**; credit card represented **22.87%**.
- 2018 had the highest annual issuance count: **495,242 loans**.

### 4.2 Repayment performance

| Metric | Phase 5 Python result |
|---|---:|
| Total funded amount | $34,004,208,600.00 |
| Total payments received | $27,314,649,582.62 |
| Principal received | $21,489,393,643.58 |
| Interest received | $5,496,560,266.06 |
| Late fees received | $3,432,718.19 |
| Outstanding principal | $9,510,384,856.44 |
| Total recoveries | $325,262,956.86 |
| Payment-to-funded ratio | 80.33% |

The payment-to-funded ratio is cumulative recorded payments divided by original funded amount. It is a portfolio-level descriptive comparison, not an individual loan repayment rate.

### 4.3 Recorded charge-off analysis

- Standard `Charged Off` records: **268,559**.
- Overall recorded charged-off share: **11.88%**.
- Grade A share: **3.28%**.
- Grade G share: **37.48%**.
- Highest purpose-level share: Small business, **18.55%** (4,580 charged-off records out of 24,689).
- Income-band shares ranged from **14.14%** for Below $30K to **7.74%** for Above $150K using the Phase 5 band definitions.
- Highest loan-amount-band share: **13.39%** for $20K–$25K.

These are descriptive shares of records in the specified segments, not matured-cohort default rates or probabilities of default.

### 4.4 Collections and recovery

- Recoveries across all loans: **$325,262,956.86**.
- Recoveries from standard `Charged Off` loans: **$324,810,542.55**.
- Standard charged-off loans with positive recoveries: **184,684**.
- Positive-recovery participation: **68.77%**.
- Average recovery across all standard charged-off loans: **$1,209.46**.
- Average recovery among positive-recovery loans: **$1,758.74**.
- Grade C had the largest total recovery amount: approximately **$94.09 million**.
- Debt consolidation had the largest purpose-level recovery amount: approximately **$211.72 million**.

### 4.5 Correlation analysis

Both Pearson and Spearman correlation matrices were generated.

Selected relationships with `is_charged_off`:

| Variable | Pearson | Spearman |
|---|---:|---:|
| Recoveries | 0.52 | 0.81 |
| Interest rate | 0.20 | 0.20 |
| Total payments | -0.14 | -0.14 |
| Principal received | -0.23 | -0.26 |
| Outstanding principal | -0.21 | -0.29 |
| Annual income | -0.02 | -0.06 |

Recoveries are a post-origination collections measure and are structurally associated with charged-off status. These correlations are exploratory and must not be presented as evidence of origination-time prediction or causation.

## 5. Files and folders created

### Notebook and report

- `notebooks/03_financial_eda.ipynb`
- `reports/financial_insights.md` – business findings and interpretations.
- `reports/phase5_implementation_report.md` – this implementation/change report.

### Output directories

- `outputs/phase5/charts/`
- `outputs/phase5/tables/`

### 14 chart files

1. `01_loan_amount_distribution.png`
2. `02_interest_rate_distribution.png`
3. `03_income_distribution.png`
4. `04_loan_distribution_by_grade.png`
5. `05_loan_purpose_distribution.png`
6. `06_yearly_issuance.png`
7. `07_repayment_by_status.png`
8. `08_chargeoff_by_grade.png`
9. `09_chargeoff_by_income.png`
10. `10_chargeoff_by_loan_amount.png`
11. `11_positive_recovery_distribution.png`
12. `12_recoveries_by_grade.png`
13. `13_pearson_correlation.png`
14. `14_spearman_correlation.png`

### 17 CSV summary tables

1. `financial_summary.csv`
2. `grade_summary.csv`
3. `purpose_summary.csv`
4. `yearly_summary.csv`
5. `repayment_summary.csv`
6. `status_summary.csv`
7. `grade_repayment.csv`
8. `chargeoff_by_grade.csv`
9. `chargeoff_by_purpose.csv`
10. `chargeoff_by_income.csv`
11. `chargeoff_by_loan_amount.csv`
12. `recovery_summary.csv`
13. `recovery_by_grade.csv`
14. `recovery_by_purpose.csv`
15. `pearson_correlation.csv`
16. `spearman_correlation.csv`
17. `chargeoff_correlation.csv`

## 6. Verification performed

The final notebook verification output confirmed:

- Financial insights report exists.
- 14 PNG charts were saved.
- 17 CSV summary tables were saved.
- The notebook was used to perform the analysis and generate outputs.

The user confirmed the verification output. The verification cell printed the notebook filename but did not independently test the notebook file's existence; ensure the notebook is saved in the project repository.

## 7. Reconciliation notes

Phase 5 Python values were close to the Phase 3/4 PostgreSQL values, but small differences were observed:

- Total payments: Phase 5 Python **$27,314,649,582.62** versus Phase 4 SQL **$27,314,649,582.93** (difference: $0.31).
- Late fees: Phase 5 Python **$3,432,718.19** versus Phase 4 SQL **$3,432,718.26** (difference: $0.07).

The Phase 4 and Phase 5 income-band charge-off figures also differ because the segment definitions/boundaries need to be aligned before presenting a single cross-phase result. Preserve the documented Phase 5 bins when reproducing its current figures.

These items should be explicitly checked and documented during Phase 6 analytical validation.

## 8. Limitations and interpretation guardrails

- Repayment fields are cumulative loan-level snapshots, not a monthly EMI transaction ledger. Exact missed EMI dates, monthly cash flows and exact DPD cannot be reconstructed.
- `funded_amnt` is not the actual write-off amount.
- `out_prncp` is an outstanding-principal snapshot, not realised loss.
- Overall recorded Charged Off share is descriptive, not a matured-cohort charge-off rate.
- `member_id` is entirely missing; analysis is at loan level, not borrower/customer level.
- Payment-to-funded ratio is not an individual loan repayment rate.
- Positive recovery does not mean the original loan loss was fully recovered.
- Recovery averages must distinguish all charged-off loans from positive-recovery loans only.
- Loan age and origination vintage affect cumulative repayment comparisons.
- Correlation does not establish causation or predictive capability.

## 9. Handover to Phase 6

Phase 5 implementation and output generation are complete. The next phase is **Phase 6 – Documentation, Testing & Analytical Validation**.

Phase 6 should:
1. Finalise KPI definitions, populations and denominators.
2. Validate Python and SQL calculations and database integrity.
3. Investigate the small financial reconciliation differences.
4. Align segment boundaries before cross-phase comparisons.
5. Record test cases, expected/actual results, failures and fixes.
6. Approve a reconciled analytical baseline before Power BI development in Phase 7.

**Phase 5 status: COMPLETE – 14 charts and 17 CSV summary tables saved; financial insights report created.**
