# LoanTrack — Phase 1 Implementation & Findings Report

**Phase:** 1 — Business Understanding & Dataset Exploration  
**Project:** LoanTrack — Loan Repayment & Collections Analytics Platform  
**Status:** Exploration completed; supporting-document consolidation and verification remain  
**Dataset:** LendingClub All Loan Data (2007–2018), accepted loans  
**Source file:** `accepted_2007_to_2018Q4.csv.gz`

---

## 1. Purpose and scope

This report records the work completed during Phase 1: business understanding, dataset selection, environment setup, initial data validation, exploratory analysis, findings, and interpretation limitations. It is a phase-specific implementation reference. It does not claim that data cleaning, database development, SQL analytics, Python EDA beyond the Phase 1 exploration, or dashboard development has been completed.

## 2. Business understanding

LoanTrack is a portfolio monitoring and loan repayment analytics project intended to demonstrate analyst-relevant skills in understanding a lending portfolio, examining repayment outcomes, monitoring loan statuses, studying risk segments, and analysing collections-related fields.

The intended business analysis areas are:
- Portfolio overview: loan volumes and funded amounts.
- Repayment performance: cumulative payments and principal repayment.
- Status monitoring: fully paid, current, late, grace-period, default, and charged-off loans.
- Risk segmentation: comparisons by grade, purpose, and borrower income.
- Collections and recoveries: late fees and recovery amounts.
- Reporting: documented KPI definitions, findings, and validation.

**Context limitation:** The source is public LendingClub data. LoanTrack is an independent portfolio analytics project and is not HSBC data or a representation of HSBC's internal systems or operations.

## 3. Dataset selection and access

The project initially considered another Kaggle loan-default dataset, but access was restricted. The project therefore selected the publicly accessible Kaggle dataset **LendingClub All Loan Data (2007–2018)** by `wordsforthewise`.

| Item | Selected value |
|---|---|
| Kaggle dataset identifier | `wordsforthewise/lending-club` |
| Selected file | `accepted_2007_to_2018Q4.csv.gz` |
| Data scope | Accepted loan records |
| Download method | KaggleHub |
| Project location | `data/raw/accepted_2007_to_2018Q4.csv.gz` |

A `download_dataset.py` script was created and successfully executed using KaggleHub. The observed KaggleHub cache path was:

```text
C:\Users\Aditi Sharma\.cache\kagglehub\datasets\wordsforthewise\lending-club\versions\3\accepted_2007_to_2018Q4.csv.gz
```

The Kaggle API token is configured locally for authentication and must never be committed to Git or shared. The raw source file must remain unchanged; later processing should write separate outputs under `data/processed/`.

## 4. Environment and project setup

Python 3.11.9 was selected. The following packages were installed and verified during Phase 1:

| Package | Verified version / status |
|---|---|
| Python | 3.11.9 |
| Pandas | 3.1.2 |
| NumPy | 2.4.6 |
| Matplotlib | 3.11.2 |
| Seaborn | 0.13.2 |
| KaggleHub | 1.0.3 |
| Jupyter | Installed and working |

On the Windows environment, `pip` was not directly available on PATH; package commands were run with `py -m pip`.

The project folders created were `data/raw`, `data/processed`, `notebooks`, `reports`, `sql`, and `src`. Root-level files include `README.md`, `download_dataset.py`, and `requirements.txt`. The exploration notebook was created at `notebooks/01_data_exploration.ipynb`, and its kernel was set to Python 3.11.9. Required library imports were verified successfully.

## 5. Dataset structure and initial validation

A chunk-based inspection approach was used because the source file is large. This avoided loading the full dataset into memory for every check.

### 5.1 Dimensions and IDs

| Measure | Result |
|---|---:|
| Total records | 2,260,701 |
| Total columns | 151 |
| Unique loan IDs | 2,260,701 |
| Duplicate loan IDs | 0 |
| Columns with at least one missing value | 150 |
| Columns with no missing values | 1 (`id`) |

The `id` field was unique across the inspected dataset. Pandas emitted a `DtypeWarning` for mixed types in `id` during chunked processing; the full ID uniqueness check nevertheless found no duplicates. Explicit dtype handling and a complete type audit are deferred to Phase 2.

### 5.2 Selected analytical fields

The following 18 fields were identified as relevant to the initial business questions:

| Field | Intended use |
|---|---|
| `id` | Loan record identifier |
| `loan_amnt` | Requested loan amount |
| `funded_amnt` | Funded loan amount |
| `installment` | Scheduled installment amount |
| `int_rate` | Loan interest rate |
| `annual_inc` | Borrower annual income |
| `issue_d` | Loan issue month |
| `loan_status` | Recorded loan status |
| `grade` | Lending grade |
| `purpose` | Loan purpose |
| `total_pymnt` | Cumulative payment amount |
| `total_rec_prncp` | Cumulative principal received |
| `total_rec_int` | Cumulative interest received |
| `total_rec_late_fee` | Cumulative late fees received |
| `out_prncp` | Outstanding principal snapshot |
| `last_pymnt_d` | Last payment month |
| `last_pymnt_amnt` | Last recorded payment amount |
| `recoveries` | Recovery amount recorded |

These 18 fields were confirmed to exist. This was an initial field-selection exercise, not a full validation of all 151 columns.

## 6. Missing-value findings

- 150 of 151 columns contain at least one missing value.
- `id` has no missing values.
- `member_id` is entirely missing: 2,260,701 records (100%).
- Several hardship-related fields are approximately 99.52% missing.
- Several settlement-related fields are approximately 98.49% missing.

Selected-field missing-value observations:

| Field / group | Missing values |
|---|---:|
| `id` | 0 |
| Most selected financial fields | 33 each |
| `annual_inc` | 37 |
| `issue_d` | 33 |
| `last_pymnt_d` | 2,460 |
| `member_id` | 2,260,701 (100%) |

No rows were removed and no values were imputed during Phase 1. Missing-value treatment is deferred to Phase 2 and must be based on field meaning and analytical requirements rather than blanket rules.

## 7. Loan status distribution

| Loan status | Count | Share |
|---|---:|---:|
| Fully Paid | 1,076,751 | 47.63% |
| Current | 878,317 | 38.85% |
| Charged Off | 268,559 | 11.88% |
| Late (31–120 days) | 21,467 | 0.95% |
| In Grace Period | 8,436 | 0.37% |
| Late (16–30 days) | 4,349 | 0.19% |
| Does not meet credit policy – Fully Paid | 1,988 | 0.09% |
| Does not meet credit policy – Charged Off | 761 | 0.03% |
| Default | 40 | Approximately 0.00% |
| Missing status | 33 | Approximately 0.00% |

**Interpretation:** Fully Paid is the largest category (47.63%), followed by Current (38.85%) and Charged Off (11.88%). Late and grace-period categories are small but should remain distinguishable. The two “Does not meet credit policy” categories should not be silently merged into the standard categories. The 11.88% figure is a descriptive share of all records labelled Charged Off, not a cohort-adjusted charge-off rate or a forecast of credit losses.

## 8. Loan grade distribution

| Grade | Count | Share |
|---|---:|---:|
| B | 663,557 | 29.35% |
| C | 650,053 | 28.75% |
| A | 433,027 | 19.15% |
| D | 324,424 | 14.35% |
| E | 135,639 | 6.00% |
| F | 41,800 | 1.85% |
| G | 12,168 | 0.54% |
| Missing | 33 | Approximately 0.00% |

Grades B and C together represent approximately 58.10% of records. This describes dataset composition only; it does not establish that a grade has higher or lower charge-off risk. That requires status comparisons by grade in later analysis.

## 9. Loan purpose distribution

| Purpose | Count | Share |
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
| Missing | 33 | Approximately 0.00% |

Debt consolidation is the most common purpose (56.53%), followed by credit card (22.87%). Together they represent approximately 79.40% of loan records. These are loan-count shares, not shares of funded value or outstanding exposure.

## 10. Issue-date coverage

| Measure | Result |
|---|---|
| Earliest valid issue month | April 2008 |
| Latest valid issue month | September 2018 |
| Distinct valid issue-month categories | 139 |
| Missing `issue_d` values | 33 |

The source values were inspected as strings. Date parsing, standardization, and chronological validation are Phase 2 tasks.

## 11. Numerical descriptive statistics

The following statistics were calculated for 12 selected numerical fields. Amounts are shown in the dataset's monetary units; no currency conversion or re-denomination was performed.

| Field | Count | Mean | Median | Min | Max |
|---|---:|---:|---:|---:|---:|
| `loan_amnt` | 2,260,668 | 15,046.93 | 12,900.00 | 500.00 | 40,000.00 |
| `funded_amnt` | 2,260,668 | 15,041.66 | 12,875.00 | 500.00 | 40,000.00 |
| `installment` | 2,260,668 | 445.81 | 377.99 | 4.93 | 1,719.83 |
| `int_rate` | 2,260,668 | 13.09 | 12.62 | 5.31 | 30.99 |
| `annual_inc` | 2,260,664 | 77,992.43 | 65,000.00 | 0.00 | 110,000,000.00 |
| `total_pymnt` | 2,260,668 | 12,082.56 | 9,329.72 | 0.00 | 63,296.88 |
| `total_rec_prncp` | 2,260,668 | 9,505.77 | 7,000.00 | 0.00 | 40,000.00 |
| `total_rec_int` | 2,260,668 | 2,431.39 | 1,525.94 | 0.00 | 28,192.50 |
| `total_rec_late_fee` | 2,260,668 | 1.52 | 0.00 | Approximately 0.00 | 1,484.34 |
| `out_prncp` | 2,260,668 | 4,206.89 | 0.00 | 0.00 | 40,000.00 |
| `last_pymnt_amnt` | 2,260,668 | 3,429.35 | 600.57 | 0.00 | 42,192.05 |
| `recoveries` | 2,260,668 | 143.88 | 0.00 | 0.00 | 39,859.55 |

### Quartiles

| Field | 25th percentile | 75th percentile |
|---|---:|---:|
| `loan_amnt` | 8,000.00 | 20,000.00 |
| `funded_amnt` | 8,000.00 | 20,000.00 |
| `installment` | 251.65 | 593.32 |
| `int_rate` | 9.49 | 15.99 |
| `annual_inc` | 46,000.00 | 93,000.00 |
| `total_pymnt` | 4,546.46 | 16,940.87 |
| `total_rec_prncp` | 3,000.00 | 13,899.10 |
| `total_rec_int` | 728.19 | 3,108.06 |
| `total_rec_late_fee` | 0.00 | 0.00 |
| `out_prncp` | 0.00 | 6,149.94 |
| `last_pymnt_amnt` | 310.33 | 3,743.75 |
| `recoveries` | 0.00 | 0.00 |

### Initial observations

- Mean loan amount (15,046.93) is above the median (12,900.00), suggesting a right-skewed distribution.
- Annual income mean is 77,992.43 and median is 65,000.00. The maximum of 110,000,000 and minimum of zero warrant investigation during cleaning; they should not be automatically changed or deleted based only on summary statistics.
- Median late fees and recoveries are zero, while maximum values are substantially higher, indicating positive values are concentrated in a subset of records.
- Median outstanding principal is zero, while the mean is 4,206.89, reflecting a mix of zero and positive outstanding-principal values.

## 12. Financial-field comparison by loan status

| Loan status | Loan count | Avg funded | Avg outstanding | Avg cumulative payments | Avg recoveries |
|---|---:|---:|---:|---:|---:|
| Fully Paid | 1,076,751 | 14,125.85 | 0.00 | 16,453.24 | 0.00 |
| Current | 878,317 | 15,942.78 | 10,390.05 | 7,997.49 | 0.00 |
| Charged Off | 268,559 | 15,557.06 | 0.00 | 8,291.08 | 1,209.46 |
| Late (31–120 days) | 21,467 | 16,946.61 | 11,377.76 | 8,885.14 | 0.00 |
| In Grace Period | 8,436 | 17,672.56 | 10,910.90 | 10,550.68 | 0.00 |
| Late (16–30 days) | 4,349 | 17,391.12 | 9,870.61 | 11,025.50 | 0.00 |
| Does not meet credit policy – Fully Paid | 1,988 | 8,679.38 | 0.00 | 10,539.32 | 0.00 |
| Does not meet credit policy – Charged Off | 761 | 9,248.13 | 0.00 | 4,819.22 | 594.50 |
| Default | 40 | 14,350.62 | 9,573.33 | 8,329.18 | 0.00 |
| Missing status | 33 | Not available | Not available | Not available | Not available |

### Findings

- Fully Paid records have average outstanding principal of zero and average cumulative payments of 16,453.24.
- Current records have average outstanding principal of 10,390.05.
- Charged Off records have average cumulative payments of 8,291.08 and average recoveries of 1,209.46.
- Late (31–120 days) records have average outstanding principal of 11,377.76.
- In Grace Period has the highest average funded amount among the main status categories shown, at 17,672.56.
- Average recovery for Charged Off includes all loans in that group, including loans with zero recovery.
- The 33 records with missing status have no counted funded-amount values in this aggregation, so their group averages are unavailable.

These are descriptive comparisons of loan-level fields. They do not establish causation, exact payment timelines, or the amount of financial loss.

## 13. Interpretation boundaries and limitations

1. The selected fields are loan-level cumulative values or snapshots, not a monthly repayment transaction ledger.
2. Exact missed EMI dates cannot be inferred from the selected data.
3. Exact Days Past Due (DPD) must not be calculated from the available status labels alone.
4. `out_prncp` is an outstanding-principal snapshot; it is not automatically a charge-off amount or financial loss.
5. `funded_amnt` is the funded loan amount, not the amount lost on a charged-off loan.
6. The 11.88% Charged Off share is a descriptive dataset composition figure, not a cohort-adjusted default or loss rate.
7. `total_pymnt`, `total_rec_prncp`, and `total_rec_int` are cumulative values, not monthly transactions.
8. Missing values require field-aware treatment; no blanket imputation or row deletion should be applied without justification.
9. Annual income includes zero and very high values; these require validation and documented treatment rather than assumptions.
10. Findings describe the selected LendingClub dataset and should not be presented as representative of all lenders or HSBC's actual portfolio.

## 14. Phase 1 implementation checklist

| Activity | Status | Notes |
|---|---|---|
| Define business context and analytical goals | Completed | Portfolio, repayment, risk, and collections focus established |
| Select accessible public dataset | Completed | LendingClub accepted-loan dataset selected |
| Download dataset | Completed | KaggleHub download script executed successfully |
| Set up Python environment | Completed | Python 3.11.9 and core libraries verified |
| Create project folders | Completed | `data`, `notebooks`, `reports`, `sql`, and `src` created |
| Create exploration notebook | Completed | `notebooks/01_data_exploration.ipynb` |
| Inspect dimensions and selected fields | Completed | 2,260,701 rows, 151 columns; 18 fields selected |
| Check missing values | Completed | Dataset-wide and selected-field checks performed |
| Check duplicate IDs | Completed | No duplicate IDs observed |
| Examine categorical distributions | Completed | Status, grade, and purpose |
| Examine issue-date coverage | Completed | April 2008–September 2018 |
| Calculate numerical summaries | Completed | Statistics and quartiles for 12 fields |
| Compare financial fields by status | Completed | Group-level averages calculated |
| Record interpretation limitations | Completed | Included in this report |
| Consolidate and verify Phase 1 documentation | Pending verification | Confirm supporting reports and README are saved and consistent |
| Begin Phase 2 data cleaning | Not started | Wait until Phase 1 documentation is checked and signed off |

## 15. Recommended project location and related documents

Save this report as `reports/phase_1_implementation_report.md`:

```text
LoanTrack/
├── data/
│   ├── raw/
│   │   └── accepted_2007_to_2018Q4.csv.gz
│   └── processed/
├── notebooks/
│   └── 01_data_exploration.ipynb
├── reports/
│   ├── business_requirements.md
│   ├── data_dictionary.md
│   ├── kpi_definitions.md
│   ├── analysis_findings.md
│   └── phase_1_implementation_report.md
├── sql/
├── src/
├── README.md
├── download_dataset.py
└── requirements.txt
```

The four supporting documents (`business_requirements.md`, `data_dictionary.md`, `kpi_definitions.md`, and `analysis_findings.md`) should be checked for completeness and consistency. This phase report is an implementation record and does not replace those documents.

## 16. Handover to Phase 2

Phase 1 established the business context, selected the dataset, configured the environment, inspected the source data, and documented the main findings and limitations.

**Next action:** Verify that the Phase 1 supporting reports and README are saved in the project structure, then mark Phase 1 documentation as finalized. Only after that verification should the project move to **Phase 2 — Python Data Cleaning**.

Phase 2 will handle safe raw-data reading, explicit data types, date parsing, investigation and treatment of missing/anomalous values, and creation of a separate processed dataset. No Phase 2 cleaning or transformation is recorded as completed in this report.

---

**End of Phase 1 report**
