# LoanTrack – Phase 2: Data Cleaning and Quality Report

## 1. Project Overview

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Dataset:** LendingClub Accepted Loan Data (2007–2018)  
**Source file:** `accepted_2007_to_2018Q4.csv.gz`  
**Phase:** Phase 2 – Data Cleaning and Quality Validation

The objective of this phase was to investigate data quality, define appropriate cleaning rules, transform selected columns, generate a cleaned analytical dataset, and implement reusable Python cleaning functions.

The original raw dataset was preserved without modification.

## 2. Dataset Overview

| Metric | Value |
|---|---:|
| Original records | 2,260,701 |
| Original columns | 151 |
| Selected columns | 18 |
| Unique loan IDs | 2,260,701 |
| Duplicate loan IDs | 0 |

The analysis focused on 18 selected fields covering loan information, borrower income, loan status, repayment information, recoveries, and payment dates.

## 3. Missing-Value Analysis

The initial dataset inspection identified the following missing values:

| Column | Missing Records |
|---|---:|
| `last_pymnt_d` | 2,460 |
| `annual_inc` | 37 |
| Most other selected fields | 33 each |
| `id` | 0 |

Further investigation established that 33 records were missing both `loan_status` and `funded_amnt`. These were the same 33 incomplete records.

### Cleaning decision

- Excluded the 33 incomplete records from the main analytical dataset.
- Preserved them separately in `data/processed/incomplete_core_records.csv`.
- Retained missing annual income and last payment dates as null values.
- Did not use arbitrary imputation.

## 4. Data-Type and Date Validation

The loan ID was converted to a string data type to preserve its identifier semantics.

The date fields were converted using the `%b-%Y` format.

| Column | Transformation |
|---|---|
| `issue_d` | String to datetime |
| `last_pymnt_d` | String to datetime |

Initial date validation found:

| Column | Missing | Invalid |
|---|---:|---:|
| `issue_d` | 33 | 0 |
| `last_pymnt_d` | 2,460 | 0 |

After excluding incomplete records, no missing issue dates remained.

Dates are represented using the first day of their respective month. This is a month-level representation, not an assertion of the actual payment day.

## 5. Numerical and Financial Validation

Twelve numerical columns were inspected for missing values, negative values, zero values, and extreme values.

### 5.1 Negative late fees

Eight records contained extremely small negative late-fee values, ranging approximately from -0.0000000095 to -0.0000000002.

These were treated as floating-point precision residuals and normalized to zero.

No other negative financial values were identified in the selected financial validation.

### 5.2 Extreme annual income

The annual income field contained unusually high values, including a maximum of $110,000,000.

These values were retained rather than automatically capped or deleted because they may represent genuine observations or source-data anomalies requiring further investigation.

Only four annual income values remain missing in the cleaned dataset.

### 5.3 Financial relationship validation

The following relationships were checked:

| Validation | Violations |
|---|---:|
| Funded amount exceeds loan amount | 0 |
| Principal received exceeds funded amount | 21 |
| Outstanding principal exceeds funded amount | 0 |
| Negative financial values | 0 |

The 21 principal-excess records were investigated.

Their excess ranged from approximately $0.02 to $0.25, with no record exceeding $1.

These records were retained without modifying the reported financial values. The differences were documented rather than treated as material errors.

## 6. Cleaning Rules Applied

The following rules were implemented:

1. Exclude records missing core analytical fields (`loan_status` or `funded_amnt`).
2. Preserve excluded records separately for audit purposes.
3. Convert loan IDs to string.
4. Convert numerical fields to numeric data types.
5. Parse date fields using the `%b-%Y` format.
6. Normalize negligible negative late-fee residuals to zero.
7. Preserve missing annual income and last payment dates.
8. Retain extreme annual income observations.
9. Retain small principal-excess observations without modification.
10. Preserve the original raw dataset unchanged.

## 7. Final Dataset Validation

The final cleaned dataset was validated successfully.

| Validation | Result |
|---|---:|
| Original records | 2,260,701 |
| Excluded records | 33 |
| Final cleaned records | 2,260,668 |
| Selected columns | 18 |
| Unique IDs | 2,260,668 |
| Duplicate IDs | 0 |
| Negative late fees | 0 |
| Missing issue dates | 0 |

### Remaining missing values

| Column | Missing Records | Percentage |
|---|---:|---:|
| `last_pymnt_d` | 2,427 | 0.1074% |
| `annual_inc` | 4 | 0.0002% |
| All other selected columns | 0 | 0% |

Total remaining missing values: **2,431**.

## 8. Reusable Python Cleaning Pipeline

The cleaning logic was implemented in `src/data_cleaning.py`.

The module contains:

- `load_data_in_chunks()` – reads selected columns in manageable chunks.
- `clean_chunk()` – applies cleaning transformations to an individual chunk.
- `clean_dataset()` – processes and exports the complete cleaned dataset.
- `generate_quality_report()` – generates missing-value and data-quality statistics.

The pipeline uses chunk-based processing with a default chunk size of 100,000 records to reduce memory consumption.

### Reproducibility validation

The reusable pipeline was executed independently and compared against the notebook-generated cleaned dataset.

| Metric | Notebook Output | Function Output |
|---|---:|---:|
| Records | 2,260,668 | 2,260,668 |
| Columns | 18 | 18 |
| Dataset equality | — | True |

Both datasets were identical.

## 9. Phase 2 Deliverables

| Deliverable | Location |
|---|---|
| Data cleaning notebook | `notebooks/02_data_cleaning.ipynb` |
| Reusable cleaning module | `src/data_cleaning.py` |
| Cleaned dataset | `data/processed/loans_cleaned.csv` |
| Incomplete-record audit | `data/processed/incomplete_core_records.csv` |
| Data-quality CSV report | `data/processed/data_quality_report.csv` |
| Written data-quality report | `reports/data_quality_report.md` |

## 10. Data Limitations and Considerations

- The selected dataset contains loan-level cumulative repayment and snapshot fields, not a monthly installment transaction ledger.
- Exact missed EMI dates and Days Past Due (DPD) cannot be reconstructed reliably from the selected fields alone.
- Missing last payment dates should not automatically be interpreted as payment defaults.
- Extreme income values have been retained and may require additional investigation during analysis.
- Loan status distributions are descriptive and should not automatically be interpreted as matured-cohort default rates.

## 11. Conclusion

Phase 2 successfully transformed the selected LendingClub dataset into a cleaned, validated, and reproducible analytical dataset.

The final dataset contains 2,260,668 records and 18 selected columns, with zero duplicate IDs, zero negative late fees, and no missing core analytical fields.

The cleaning process is implemented through reusable Python functions and supported by audit files and data-quality reports.

**Phase 2 – Data Cleaning and Quality Validation: Completed.**