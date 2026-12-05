# LoanTrack – Financial Insights Report

## 1. Project Overview

LoanTrack is a loan repayment and collections analytics project built using LendingClub loan data covering 2007–2018.

This report documents the exploratory financial analysis performed using the cleaned dataset containing **2,260,668 loan records and 18 selected columns**.

The objective was to understand portfolio composition, repayment performance, recorded charge-offs, collections and recovery patterns, and relationships between financial variables.

## 2. Dataset and Analysis Scope

- Dataset: LendingClub All Loan Data (2007–2018)
- Analytical input: `data/processed/loans_cleaned.csv`
- Records analysed: 2,260,668
- Tools: Python, Pandas, NumPy, Matplotlib and Seaborn
- Analysis environment: Jupyter Notebook

The analysis used the validated cleaned dataset from the earlier project phases.

## 3. Financial Distribution Analysis

### Loan Amount
- Average loan amount: $15,046.93
- Median loan amount: $12,900
- 75% of loans were $20,000 or below.
- Loan amounts ranged from $500 to $40,000.

The portfolio was concentrated in small-to-medium-sized loans, with a right-skewed distribution.

### Interest Rate
- Average interest rate: 13.09%
- Median interest rate: 12.62%
- Middle 50% of loans had interest rates between 9.49% and 15.99%.

### Annual Income
- Average annual income: $77,992.43
- Median annual income: $65,000
- Four income records were missing.

The income distribution was strongly right-skewed. Extreme values were retained rather than removed without evidence.

### Monthly Installment
- Average installment: $445.81
- Median installment: $377.99

Most loans had relatively moderate monthly installment amounts.

## 4. Portfolio Composition Analysis

### Credit Grade
- Grade B represented 29.35% of loans.
- Grade C represented 28.75%.
- Grades B and C together accounted for 58.10% of the portfolio.
- Average interest rates increased from 7.08% for Grade A to 28.07% for Grade G.

This reflects a clear relationship between assigned credit grade and loan pricing.

### Loan Purpose
- Debt consolidation represented 56.53% of loans.
- Credit card represented 22.87%.
- Together, these purposes accounted for 79.40% of the portfolio.

### Yearly Issuance
- Loan issuance increased substantially between 2012 and 2015.
- 2018 recorded the highest volume, with 495,242 loans.
- Total funded amount in 2018 was approximately $7.94 billion.

## 5. Repayment Performance

| Metric | Amount |
|---|---:|
| Total funded amount | $34.00 billion |
| Total payments received | $27.31 billion |
| Principal received | $21.49 billion |
| Interest received | $5.50 billion |
| Outstanding principal | $9.51 billion |
| Total recoveries | $325.26 million |

The cumulative payment-to-funded ratio was **80.33%**.

This is a portfolio-level comparison of recorded cumulative payments with original funded amounts. It is not an individual loan repayment rate.

### Loan Status Findings
- Fully Paid loans represented 47.63% of records.
- Current loans represented 38.85%.
- Standard Charged Off loans represented 11.88%.
- Current loans accounted for approximately $9.13 billion in outstanding principal.

Outstanding principal is an exposure measure and should not be treated as realised credit loss.

## 6. Delinquency and Charge-off Analysis

The analysis used the exact `Charged Off` status for the standard charge-off indicator. Credit-policy charge-off records were kept separate.

The overall recorded charged-off share was **11.88%**.

### By Credit Grade

| Grade | Recorded charged-off share |
|---|---:|
| A | 3.28% |
| B | 7.92% |
| C | 13.18% |
| D | 18.82% |
| E | 26.57% |
| F | 34.67% |
| G | 37.48% |

The recorded charged-off share increased consistently across risk grades.

### By Annual Income
- Below $30K: 14.14%
- $30K–$50K: 13.80%
- $50K–$75K: 12.43%
- $75K–$100K: 10.88%
- $100K–$150K: 9.24%
- Above $150K: 7.74%

Lower-income segments had higher recorded charged-off shares in this dataset.

### By Loan Purpose
- Small business had the highest recorded charged-off share at 18.55%.
- Debt consolidation had the largest absolute number of charged-off loans, with 165,014 records.

### By Loan Amount
The highest recorded charged-off share was observed in the $20K–$25K band at 13.39%. The share declined slightly for larger loan bands.

These are descriptive historical portfolio shares, not matured-cohort default rates or probabilities of default.

## 7. Collections and Recovery Analysis

- Total recoveries across all loans: $325.26 million.
- Recoveries from standard charged-off loans: $324.81 million.
- Standard charged-off loans: 268,559.
- Loans with positive recoveries: 184,684.
- Positive-recovery share: 68.77%.
- Average recovery across all standard charged-off loans: $1,209.46.
- Average recovery among positive-recovery loans: $1,758.74.

### Recovery by Credit Grade
- Grade C had the largest total recovery amount at approximately $94.09 million.
- Grade D followed with approximately $77.99 million.
- Positive-recovery participation was highest in Grades F and G.

### Recovery by Loan Purpose
- Debt consolidation accounted for approximately $211.72 million in recoveries.
- Credit card loans accounted for approximately $57.95 million.
- Debt consolidation dominated total recoveries due to its large portfolio and charged-off loan volume.

The positive-recovery share indicates whether any recovery was recorded, not whether the original loan loss was fully recovered.

## 8. Correlation Analysis

Pearson and Spearman correlations were calculated to examine relationships between financial variables.

Key observations:

- Loan amount and funded amount were almost perfectly correlated.
- Loan amount and installment had a strong positive relationship.
- Total payments and principal received had a strong positive relationship.
- Interest rate showed a weak positive association with recorded charge-off status.
- Recoveries showed a strong positive Spearman association with recorded charge-off status.

The recovery relationship is partly structural because recoveries are associated with the post-charge-off collections process. It should not be interpreted as evidence of future default prediction.

## 9. Key Business Insights

1. The portfolio was concentrated in Grade B and C loans.
2. Debt consolidation and credit-card refinancing dominated lending activity.
3. Higher credit-risk grades had substantially higher recorded charged-off shares.
4. Lower annual income bands showed higher recorded charged-off shares.
5. Current loans accounted for a substantial amount of outstanding principal.
6. Recoveries were concentrated in debt consolidation loans and Grades C and D.
7. Positive recovery participation did not imply full recovery of charged-off amounts.
8. Loan age and origination year need consideration when comparing cumulative repayment figures.

## 10. Analytical Limitations

- The dataset contains cumulative loan-level repayment snapshots rather than a monthly transaction ledger.
- Exact missed EMI dates and exact days past due cannot be reconstructed.
- Funded amount is not the same as written-off amount.
- Outstanding principal is not equivalent to realised credit loss.
- The overall recorded charged-off share is not a matured-cohort default rate.
- Member ID is entirely missing, preventing reliable borrower-level segmentation.
- Recovery averages differ depending on whether zero-recovery loans are included.
- Loan age and origination vintage affect cumulative repayment comparisons.
- Correlation does not establish causation or predictive capability.

## 11. Deliverables

- `notebooks/03_financial_eda.ipynb`
- `reports/financial_insights.md`
- `outputs/phase5/charts/`
- `outputs/phase5/tables/`

## 12. Conclusion

Phase 5 provides a Python-based exploratory and financial analysis of the LendingClub portfolio. It identifies portfolio concentration, repayment patterns, recorded charge-off differences and collections trends.

The results provide a documented analytical foundation for the next stage of the LoanTrack project, while keeping the limitations of the underlying dataset explicit.