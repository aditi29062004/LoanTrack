# LoanTrack – KPI Definitions

## 1. Portfolio KPIs

| KPI | Definition |
|---|---|
| Total Loans Issued | Count of unique loans issued |
| Total Funded Amount | Sum of the amount funded across loans |
| Average Loan Amount | Total loan amount divided by the number of loans |
| Outstanding Principal | Sum of the remaining outstanding principal |

## 2. Repayment KPIs

| KPI | Definition |
|---|---|
| Total Payments Received | Sum of cumulative payments received |
| Principal Repaid | Sum of principal received |
| Interest Received | Sum of interest received |
| Late Fees Collected | Sum of late fees received |
| Principal Repayment Ratio | Principal received divided by funded amount × 100 |

## 3. Credit Risk KPIs

| KPI | Definition |
|---|---|
| Charged-Off Loan Count | Number of loans with a Charged Off status |
| Charge-Off Rate | Charged-off loans divided by total loans × 100 |
| Average Interest Rate | Average interest rate across loans |
| Average Annual Income | Average borrower annual income |
| Outstanding Exposure | Outstanding principal across the selected loan portfolio or segment |

## 4. Collections KPIs

| KPI | Definition |
|---|---|
| Total Recoveries | Sum of amounts recovered |
| Average Recovery Amount | Total recoveries divided by the number of charged-off loans |
| Recovery by Grade | Total recoveries grouped by loan grade |
| Recovery by Purpose | Total recoveries grouped by loan purpose |

## 5. Important Calculation Notes

1. All monetary values should use a consistent currency unit.
2. Ratios should be displayed as percentages.
3. Charge-off rate should use a clearly defined denominator. Initially, we will use all loans in the selected dataset unless the analysis specifies another eligible population.
4. Average recovery amount should be interpreted carefully because some charged-off loans may have zero recoveries.
5. These KPIs are based on cumulative loan-level fields, not a month-by-month transaction ledger.
6. The dataset's outstanding principal field should not automatically be interpreted as the bank's total financial loss.

