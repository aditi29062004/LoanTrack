# LoanTrack -- Phase 6 Dashboard Validation & Finalization Report

**Project:** LoanTrack -- Loan Repayment & Collections Analytics
Platform\
**Phase:** 6 -- Dashboard Validation & Finalization\
**Status:** Completed\
**Data source:** LendingClub All Loan Data (2007--2018)\
**Reporting tool:** Microsoft Power BI\
**Database:** PostgreSQL (`loantrack_db`)

------------------------------------------------------------------------

## 1. Phase Objective

The objective of Phase 6 was to validate the Power BI dashboard built in
the preceding phase, review its calculations and visual presentation,
apply essential corrections, and prepare the dashboard for final
presentation.

The phase focused on validating the existing implementation. No
additional analytical features, KPI cards, or slicers were introduced as
part of this finalization step.

## 2. Dashboard Structure Reviewed

The completed report contains the following pages:

  -----------------------------------------------------------------------
  Page                    Dashboard page          Main content
  ----------------------- ----------------------- -----------------------
  1                       Portfolio Overview      Total loans, total
                                                  funded amount, total
                                                  payments received,
                                                  outstanding principal

  2                       Repayment & Credit Risk Principal repaid,
                                                  interest received,
                                                  payment-to-funded
                                                  ratio, charged-off
                                                  share

  3                       Portfolio & Risk        Loan distribution by
                          Analysis                repayment status;
                                                  charged-off rate by
                                                  loan grade

  4                       Grade-wise Portfolio    Funded amount by loan
                          Analysis                grade; loan count by
                                                  credit grade

  5                       Repayment & Collections Principal vs. interest
                          Analysis                received; recoveries by
                                                  loan status

  6                       Recovery Analysis       Loans with recoveries
                                                  by status; average
                                                  recovery by loan status
  -----------------------------------------------------------------------

The report was reviewed as a six-page Power BI report. Page names should
remain consistent with the final saved PBIX file.

## 3. KPI Reconciliation

The eight KPI values on the first two pages were checked by the project
owner against the expected values established during the PostgreSQL and
Power BI implementation. The project owner confirmed that all values
were consistent.

  KPI                             Validated value
  ------------------------- ---------------------
  Total Loans                           2,260,668
  Total Funded Amount         \$34,004,208,600.00
  Total Payments Received     \$27,314,649,582.93
  Outstanding Principal        \$9,510,384,856.44
  Principal Repaid            \$21,489,393,643.58
  Interest Received            \$5,496,560,266.06
  Payment-to-Funded Ratio                  80.33%
  Charged-Off Share                        11.88%

**Validation outcome:** KPI reconciliation was confirmed by the project
owner. The values above are the expected displayed values recorded for
the dashboard.

## 4. Analytical Chart Review

The dashboard charts were reviewed for metric selection, aggregation,
visible values, readability, and consistency with the analytical outputs
established in earlier phases.

### 4.1 Portfolio & Risk Analysis

**Charts reviewed:** - Loan Distribution by Repayment Status -
Charged-Off Rate by Loan Grade

The charged-off share displayed by grade was checked against the
previously established values:

  Loan grade     Charged-off share
  ------------ -------------------
  A                          3.28%
  B                          7.92%
  C                         13.18%
  D                         18.82%
  E                         26.57%
  F                         34.67%
  G                         37.48%

The chart communicates an increasing charged-off share from Grade A
through Grade G.

**Presentation correction:** An overlapping Grade C visual obscuring
part of the charged-off-rate chart was removed.

### 4.2 Grade-wise Portfolio Analysis

**Charts reviewed:** - Funded Amount by Loan Grade - Loan Count by
Credit Grade

The charts use the grade-level funded amount and loan-count fields from
`vw_grade_risk_summary`. The displayed distribution shows that Grades B
and C account for substantial loan volume and funded amounts.

### 4.3 Repayment & Collections Analysis

**Charts reviewed:** - Principal vs Interest Received - Recoveries by
Loan Status

The principal-versus-interest chart displays:

  Component               Amount   Share of the two-component comparison
  ------------------- ---------- ---------------------------------------
  Principal repaid      \$21.49B                                  79.63%
  Interest received      \$5.50B                                  20.37%

This is a comparison of principal and interest received; it is not a
complete breakdown of total payments because other components, including
late fees, are recorded separately.

The recoveries chart shows recorded recoveries grouped by loan status,
with the Charged Off category contributing the largest displayed
recovery amount (approximately \$324.81 million).

### 4.4 Recovery Analysis

**Charts reviewed:** - Loans with Recoveries by Status - Average
Recovery by Loan Status

The displayed values include:

  Metric                    Charged Off   Other visible category
  ----------------------- ------------- ------------------------
  Loans with recoveries         184,684                      748
  Average recovery           \$1,209.46                 \$594.50

The average recovery visual was corrected to use **Average of
`average_recovery`**, rather than **Sum of `average_recovery`**. The
source field is already an average calculated in the SQL view, and the
view contains one row per loan status. Average (or Max) therefore
preserves the value for each status rather than summing an average.

## 5. Corrections and Finalization Changes

The following changes were completed or confirmed during Phase 6:

1.  Confirmed that all eight KPI values matched the expected displayed
    values.
2.  Reviewed the loan-status distribution and grade-level
    charged-off-rate charts.
3.  Reviewed the funded-amount and loan-count charts by grade.
4.  Reviewed the principal-versus-interest and recovery charts.
5.  Corrected the aggregation of `average_recovery` from Sum to Average.
6.  Updated the average-recovery axis title to **Average Recovery
    (USD)**.
7.  Improved the recoveries chart display scale to make the largest
    recovery values easier to read.
8.  Removed the overlapping Grade C visual that obscured the
    charged-off-rate chart.
9.  Reviewed the dashboard pages for chart readability and presentation
    consistency.

No additional KPI cards, slicers, or charts were added during this
phase.

## 6. Key Analytical Findings

The dashboard communicates the following descriptive findings:

-   Charged-off share increases across loan grades, from 3.28% for Grade
    A to 37.48% for Grade G.
-   Grades B and C represent substantial portions of the portfolio by
    loan count and funded amount.
-   Principal repaid represents 79.63% of the principal-and-interest
    comparison, while interest received represents 20.37%.
-   Recorded recoveries are concentrated in the Charged Off loan-status
    category.
-   The number of loans with positive recorded recoveries is also
    concentrated in the Charged Off category.

These are descriptive observations from the available dataset. They
should not be presented as causal conclusions, borrower-level default
predictions, or measures of collection efficiency.

## 7. Dataset and Analytical Limitations

The following limitations remain relevant when interpreting the
dashboard:

1.  **No monthly EMI ledger:** The dataset is not a
    transaction-by-transaction monthly instalment ledger. Exact
    missed-EMI dates and reliable days-past-due (DPD) calculations
    cannot be derived from it.
2.  **Snapshot-based outstanding principal:** `out_prncp` represents
    outstanding principal in the available loan record/snapshot. It
    should not be interpreted as a write-off or realised loss amount.
3.  **Funded amount is not a loss measure:** `funded_amnt` represents
    funded loan principal, not the amount ultimately lost.
4.  **Recovery interpretation:** Recoveries grouped by loan status are
    descriptive. They do not, on their own, measure collection
    effectiveness or recovery rates.
5.  **Charged-off share interpretation:** The charged-off share is a
    descriptive share in the available dataset, not a matured-cohort
    default rate.
6.  **Borrower-level analysis:** Borrower-level analysis is constrained
    because a usable `member_id` field is not available in the project
    dataset.
7.  **Aggregated reporting views:** The Power BI model imports
    pre-aggregated reporting views. These views have different grains
    and do not automatically provide a shared loan-level dimensional
    model for every possible cross-filtering scenario. Measures should
    be interpreted at the grain of their source view.

## 8. Validation Outcome

  -----------------------------------------------------------------------
  Validation area                     Outcome
  ----------------------------------- -----------------------------------
  KPI reconciliation                  Completed; project owner confirmed
                                      all eight values

  Portfolio and risk chart review     Completed

  Grade-wise chart review             Completed

  Repayment and collections chart     Completed
  review                              

  Recovery chart review               Completed

  Average recovery aggregation        Corrected and reviewed

  Visual overlap correction           Completed

  Dataset limitations                 Documented
  -----------------------------------------------------------------------

The validation performed in this phase was a dashboard-level review
based on the established SQL/Python findings, the expected KPI values,
and the Power BI visuals. It should not be interpreted as a new
independent row-by-row audit of the source dataset or a full automated
regression test suite.

## 9. Phase Sign-off

**Phase 6 -- Dashboard Validation & Finalization: Completed.**

The LoanTrack Power BI dashboard has been reviewed, the identified
calculation and presentation correction has been applied, and the
relevant analytical limitations have been documented.

The dashboard is ready for project presentation, subject to retaining
the stated dataset limitations when discussing its findings.

------------------------------------------------------------------------

**Document:** `Phase_6_Dashboard_Validation_and_Finalization_Report.md`\
**Project:** LoanTrack -- Loan Repayment & Collections Analytics
Platform
