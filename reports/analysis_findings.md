# Initial Dataset Profiling – Findings

## Loan Status Distribution

- Total loan records: 2,260,701
- Fully Paid: 1,076,751 (47.63%)
- Current: 878,317 (38.85%)
- Charged Off: 268,559 (11.88%)
- Late (31–120 days): 21,467 (0.95%)
- In Grace Period: 8,436 (0.37%)
- Late (16–30 days): 4,349 (0.19%)

### Initial Observations

1. Fully Paid loans represent the largest segment of the dataset.
2. Current loans account for approximately 38.85% of all records.
3. Charged Off loans account for approximately 11.88% of the portfolio.
4. Late and Grace Period loans represent smaller segments.
5. Loans marked as not meeting credit policy should be examined separately.

These are descriptive observations, not conclusions about the causes of loan defaults.

## Loan Grade Distribution

| Grade | Loan Count | Percentage |
|---|---:|---:|
| A | 433,027 | 19.15% |
| B | 663,557 | 29.35% |
| C | 650,053 | 28.75% |
| D | 324,424 | 14.35% |
| E | 135,639 | 6.00% |
| F | 41,800 | 1.85% |
| G | 12,168 | 0.54% |

### Initial Observations

1. Grade B represents the largest segment.
2. Grades B and C together account for approximately 58.10% of all loans.
3. Grades F and G represent a relatively small share of the dataset.
4. Grade distribution will be useful for subsequent charge-off and recovery analysis.

These observations describe the distribution only and do not establish the risk level of each grade.

## Loan Purpose Distribution

| Purpose | Loan Count | Percentage |
|---|---:|---:|
| Debt consolidation | 1,277,877 | 56.53% |
| Credit card | 516,971 | 22.87% |
| Home improvement | 150,457 | 6.66% |
| Other | 139,440 | 6.17% |
| Major purchase | 50,445 | 2.23% |
| Medical | 27,488 | 1.22% |
| Small business | 24,689 | 1.09% |
| Car | 24,013 | 1.06% |
| Vacation | 15,525 | 0.69% |
| Moving | 15,403 | 0.68% |
| House | 14,136 | 0.63% |
| Wedding | 2,355 | 0.10% |
| Renewable energy | 1,445 | 0.06% |
| Educational | 424 | 0.02% |

### Initial Observations

1. Debt consolidation is the most common loan purpose, representing 56.53% of records.
2. Credit card loans represent 22.87%.
3. Together, these two categories account for approximately 79.40% of all loans.
4. The portfolio is concentrated in a small number of borrowing purposes.
5. Loan count distribution does not necessarily represent the distribution of funded financial exposure.

# Numerical Profiling – Initial Findings

## 1. Loan Amounts

- Average loan amount: $15,046.93
- Median loan amount: $12,900
- Average funded amount: $15,041.66
- Maximum loan amount: $40,000

## 2. Interest Rate and Instalments

- Average interest rate: 13.09%
- Median interest rate: 12.62%
- Average monthly instalment: $445.81
- Maximum interest rate: 30.99%

## 3. Borrower Income

- Average annual income: $77,992.43
- Median annual income: $65,000
- Minimum annual income: $0
- Maximum annual income: $110,000,000

The maximum income requires further investigation during data cleaning and validation.

## 4. Repayment

- Average cumulative total payment: $12,082.56
- Average principal received: $9,505.77
- Average interest received: $2,431.39
- Average late fees received: $1.52

## 5. Outstanding Principal and Recoveries

- Average outstanding principal: $4,206.89
- Average last payment amount: $3,429.35
- Average recoveries: $143.88

### Initial Observations

1. Average loan amount is higher than the median.
2. Annual income contains an extreme maximum value.
3. Outstanding principal and recoveries have medians of zero.
4. Financial fields contain potential extreme values requiring investigation.
5. All repayment amounts represent cumulative loan-level values rather than monthly transaction records.

These findings are preliminary and do not establish data errors or causal relationships.

## Loan Status vs Financial Performance

### Key Findings

1. Fully Paid loans have an average outstanding principal of zero and average cumulative payments of $16,453.24.
2. Current loans have average outstanding principal of $10,390.05.
3. Charged-Off loans have average cumulative payments of $8,291.08 and average recoveries of $1,209.46.
4. Loans in the Late (31–120 days) category have average outstanding principal of $11,377.76.
5. In Grace Period loans have the highest average funded amount among the main loan statuses, at $17,672.56.

### Business Interpretation

- Fully Paid loans show completed repayment according to their reported status.
- Current loans retain outstanding principal and represent active portfolio exposure.
- Charged-Off loans are an important segment for collections and recovery analysis.
- Late-payment categories can help identify loans requiring closer monitoring.
- Average recovery across charged-off loans includes loans with zero recoveries.

### Data Limitations

1. These are cumulative loan-level values, not monthly transaction metrics.
2. Outstanding principal should not automatically be interpreted as financial loss.
3. Average recoveries are calculated across all loans in each status.
4. Records with missing loan status and funded amount produce an undefined average.
5. These descriptive comparisons do not establish causation or predict future defaults.

