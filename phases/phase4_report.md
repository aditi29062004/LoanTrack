# LoanTrack – Phase 4 SQL Analytics Report

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Phase:** 4 – SQL Analytics  
**Status:** Completed and validated  
**Database:** PostgreSQL (`loantrack_db`)

## 1. Phase objective

Phase 4 used the PostgreSQL database developed in Phase 3 to answer portfolio, repayment, collections, risk-pattern and loan-segmentation questions through SQL. The work included analytical queries, reusable reporting views, validation checks and interpretation of the results.

This phase did not include Python EDA or a Power BI dashboard.

## 2. Database objects used

| Table | Purpose | Rows |
|---|---|---:|
| `stg_loans` | Staging copy of cleaned source data | 2,260,668 |
| `fact_loans` | Loan attributes, funding, grade, purpose, status and issue date | 2,260,668 |
| `fact_repayment` | Cumulative payment, principal, interest, fee, recovery and outstanding-principal fields | 2,260,668 |
| `dim_date` | Date attributes for issue and last-payment dates | 142 |

The analysis primarily joined `fact_loans` and `fact_repayment` using `loan_id`, and used `dim_date` for date-based analysis.

## 3. SQL work completed

**40 queries were executed and verified:** 35 analytical queries across SQL files 01–07 and five validation queries in file 09.

| File | Area |
|---|---|
| `sql/01_basic_analysis.sql` | Basic portfolio summaries |
| `sql/02_portfolio_analysis.sql` | Portfolio composition, grade, purpose and issue-period analysis |
| `sql/03_repayment_analysis.sql` | Payments, principal, interest, fees and outstanding principal |
| `sql/04_delinquency_analysis.sql` | Recorded loan-status and risk-related comparisons |
| `sql/05_collections_analysis.sql` | Recoveries and collections |
| `sql/06_customer_segmentation.sql` | Segmentation by loan attributes; interpret as **loan segmentation** |
| `sql/07_advanced_sql.sql` | Advanced analysis, ranking and cumulative calculations |
| `sql/08_reporting_views.sql` | Reusable reporting views |
| `sql/09_data_validation.sql` | Database and financial validation |

### SQL concepts practised

- `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`
- `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- PostgreSQL `FILTER (WHERE ...)`, `CASE WHEN`, `NULLIF`
- Joins, including `LEFT JOIN`
- Common Table Expressions (CTEs) and scalar subqueries
- Window functions: `RANK()` and cumulative `SUM() OVER()`
- Creating and querying views
- Duplicate, orphan-record, date-relationship and financial-reconciliation checks

**Naming clarification:** The planned file `06_customer_segmentation.sql` is retained in the workflow, but `member_id` is entirely missing from the dataset. Therefore, the work supports loan-level segmentation, not customer-level segmentation.

## 4. Reporting views created

Five reusable views were created:

| View | Purpose |
|---|---|
| `vw_portfolio_summary` | High-level portfolio measures |
| `vw_loan_status_summary` | Loan counts and measures by recorded status |
| `vw_grade_risk_summary` | Grade-level portfolio and recorded-outcome comparison |
| `vw_repayment_summary` | Repayment and outstanding-principal summaries |
| `vw_collections_summary` | Recovery and collections summaries |

## 5. Key analytical findings

### 5.1 Portfolio composition

- Total loans analysed: **2,260,668**.
- Total funded amount: approximately **$34.004 billion**.
- Grade C funded approximately **$9.77 billion (28.74%)**.
- Grade B funded approximately **$9.40 billion (27.65%)**.
- Grades B and C together represented approximately **56.39%** of funded amount.
- Debt consolidation was the largest purpose category: **1,277,877 loans** and approximately **$20.40 billion** funded.
- The 2018 issue cohort contained **495,242 loans**, with approximately **$7.94 billion** funded.

### 5.2 Average interest rate by grade

Average recorded interest rate ranged from **7.08% for Grade A** to **28.07% for Grade G**. This is a descriptive relationship, not evidence that grade alone causes a particular rate or outcome.

### 5.3 Recorded loan-status distribution

| Loan status | Loan count | Share of all loans |
|---|---:|---:|
| Fully Paid | 1,076,751 | 47.63% |
| Current | 878,317 | 38.85% |
| Charged Off | 268,559 | 11.88% |

These are descriptive shares of the full dataset, not matured-cohort charge-off rates.

### 5.4 Repayment and outstanding-principal measures

| Measure | Total |
|---|---:|
| Cumulative total payments | $27,314,649,582.93 |
| Principal received | $21,489,393,643.58 |
| Interest received | $5,496,560,266.06 |
| Late fees received | $3,432,718.26 |
| Recoveries | $325,262,956.86 |
| Outstanding principal snapshot | $9,510,384,856.44 |

Approximately **$9.13 billion** of recorded outstanding principal was associated with loans whose status was `Current`.

These are cumulative or snapshot loan-level fields, not monthly transaction-level cash flows.

### 5.5 Recorded Charged Off share by grade

| Grade | Recorded Charged Off share |
|---|---:|
| A | 3.28% |
| B | 7.92% |
| C | 13.18% |
| D | 18.82% |
| E | 26.57% |
| F | 34.67% |
| G | 37.48% |

The share increased across grades in this descriptive comparison. It is not a matured-cohort loss-rate calculation.

### 5.6 Loan-size and annual-income segmentation

- The analysed **$20,000–$30,000 loan-size band** had the highest recorded charge-off share among the bands compared: **13.18%**.
- Recorded Charged Off share by annual-income segment:

| Annual-income segment | Recorded Charged Off share |
|---|---:|
| Below $30,000 | 14.08% |
| $30,000–$60,000 | 13.59% |
| $60,000–$100,000 | 11.65% |
| $100,000–$150,000 | 9.38% |
| Above $150,000 | 7.94% |

These are descriptive loan-segment comparisons, not customer-level results and not evidence of causation.

### 5.7 Collections and recoveries

- Total recorded recoveries: **$325,262,956.86**.
- Loans with positive recoveries: **185,432**.
- Standard `Charged Off` loans with positive recoveries: **184,684**, or **68.77%** of 268,559 standard `Charged Off` loans.
- Recoveries for standard `Charged Off` loans: approximately **$324.811 million**.
- A separate credit-policy `Charged Off` status category contributed **$452,414.31** in recoveries.
- Grade C contributed approximately **$94.14 million** in recoveries.
- Debt-consolidation loans contributed approximately **$211.86 million** in recoveries.

Unless a query explicitly filters to positive recoveries, average recovery calculations include zero-recovery loans in the denominator.

## 6. Data validation and reconciliation

Five SQL validation queries were executed. The checks passed:

| Validation | Result |
|---|---:|
| Staging row count | 2,260,668 |
| `fact_loans` row count | 2,260,668 |
| `fact_repayment` row count | 2,260,668 |
| `dim_date` row count | 142 |
| Duplicate IDs in fact tables | 0 |
| Unmatched repayment records | 0 |
| Unmatched issue dates | 0 |
| Unmatched non-null last-payment dates | 0 |
| Missing last-payment dates | 2,427, preserved as expected |

Financial totals reconciled between staging and fact tables:

| Measure | Reconciled total |
|---|---:|
| Funded amount | $34,004,208,600.00 |
| Total payments | $27,314,649,582.93 |
| Recoveries | $325,262,956.86 |

## 7. Interpretation limits

Retain these limitations in reports, dashboards and interview explanations:

1. **No borrower-level analysis:** `member_id` is 100% missing. Describe results as loan-level, not customer-level.
2. **No monthly repayment ledger:** cumulative payment and recovery fields do not provide a complete monthly EMI transaction history.
3. **No exact missed-EMI dates or DPD:** the dataset does not support exact missed instalment dates or exact Days Past Due.
4. **Outstanding principal is not a loss:** `out_prncp` is a snapshot outstanding-principal measure, not a write-off amount.
5. **Funded amount is not written-off amount:** `funded_amnt` represents funded principal, not actual credit loss.
6. **Status shares are descriptive:** overall Charged Off share is not a matured-cohort charge-off rate.
7. **No causal claims:** differences across grades or segments are descriptive.
8. **Recovery denominator matters:** averages include zero-recovery loans unless the query explicitly filters them out.

## 8. Phase 4 deliverables checklist

- [ ] `sql/01_basic_analysis.sql`
- [ ] `sql/02_portfolio_analysis.sql`
- [ ] `sql/03_repayment_analysis.sql`
- [ ] `sql/04_delinquency_analysis.sql`
- [ ] `sql/05_collections_analysis.sql`
- [ ] `sql/06_customer_segmentation.sql`
- [ ] `sql/07_advanced_sql.sql`
- [ ] `sql/08_reporting_views.sql`
- [ ] `sql/09_data_validation.sql`
- [x] `reports/phase_4_sql_analytics_report.md` (this report)
- [ ] Add Phase 4 findings to the consolidated `analysis_findings.md`

The checklist records intended repository contents. Confirm that each SQL file is saved in the local project repository.

## 9. Skills demonstrated

- Analytical SQL and financial aggregation
- Joining fact tables and a date dimension
- CTEs, scalar subqueries and window functions
- Reusable reporting views
- Data-quality checks and financial reconciliation
- Translating query results into cautious business findings
- Documenting limitations and denominator choices

## 10. Phase completion summary

**Phase 4 – SQL Analytics is complete.** The project executed and verified 35 analytical queries and five validation queries, created five reusable reporting views, documented portfolio, repayment and collections findings, and reconciled core financial totals with staging data.

The next planned phase is **Phase 5 – Python EDA & Financial Insights**. It should build on the validated SQL findings. Power BI dashboard development remains a later phase in the project workflow.

---

**Document maintenance:** Keep this file as the detailed record of Phase 4 SQL work. Carry forward cross-phase findings into the consolidated `analysis_findings.md`.
