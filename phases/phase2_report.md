# LoanTrack – Phase 2 Implementation & Change Log

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Phase:** Phase 2 – Python Data Cleaning  
**Status:** Completed  
**Reference date:** 5 December 2026  
**Dataset:** LendingClub Accepted Loan Data (2007–2018)  
**Raw source:** `data/raw/accepted_2007_to_2018Q4.csv.gz`

---

## 1. Purpose

This document records the implementation work completed during Phase 2 of LoanTrack. It is an implementation/change log, not a replacement for the analytical findings and data-quality results maintained in `reports/data_quality_report.md`.

It records the notebooks, Python module, processed files, functions, workflow changes, and technical decisions introduced during this phase.

## 2. Phase 2 objective

Prepare the selected LendingClub loan fields for downstream analysis by:

- investigating missing values and data-quality issues;
- defining and applying documented cleaning rules;
- validating identifiers, dates, numeric fields, and financial relationships;
- exporting a cleaned dataset without modifying the raw source;
- moving reusable cleaning logic into a Python module; and
- generating machine-readable and written data-quality documentation.

## 3. Files created or updated

| File / folder | Change made | Purpose |
|---|---|---|
| `notebooks/02_data_cleaning.ipynb` | Created | Dedicated notebook for Phase 2 profiling, cleaning, validation, and report generation |
| `src/data_cleaning.py` | Created and implemented | Reusable, modular data-cleaning pipeline |
| `data/processed/` | Used for Phase 2 outputs | Stores cleaned data and audit/report files |
| `data/processed/loans_cleaned.csv` | Created | Main cleaned analytical dataset: 2,260,668 rows × 18 columns |
| `data/processed/incomplete_core_records.csv` | Created | Audit copy of the 33 records excluded from the main dataset |
| `data/processed/data_quality_report.csv` | Created | Machine-readable missing-value report for the cleaned dataset |
| `reports/data_quality_report.md` | Created | Main Phase 2 data-quality findings and validation report |

A temporary file, `data/processed/loans_cleaned_test.csv`, was created to verify that the reusable pipeline reproduced the notebook output. The two datasets were confirmed identical. The temporary test file was then designated for deletion; it is not a final project deliverable.

The original source file in `data/raw/` was preserved unchanged.

## 4. Notebook implementation

The notebook `notebooks/02_data_cleaning.ipynb` was used to perform the following work:

1. Imported and checked the Python environment, including Pandas and NumPy.
2. Defined raw and processed data paths.
3. Selected 18 business-relevant fields from the 151-column source.
4. Read the source data in chunks of 100,000 rows.
5. Profiled missing values across the selected fields.
6. isolated and exported the 33 incomplete core records for audit.
7. Checked loan ID completeness, uniqueness, and duplicates.
8. Audited and parsed `issue_d` and `last_pymnt_d` using `%b-%Y`.
9. Profiled 12 numeric fields for missing, negative, zero, minimum, and maximum values.
10. Investigated the eight tiny negative late-fee values and unusually high annual income observations.
11. Checked selected financial relationships, including funded amount versus loan amount, principal received versus funded amount, and outstanding principal versus funded amount.
12. Applied the cleaning rules and exported the cleaned dataset.
13. Validated the exported dataset.
14. Tested the reusable functions and generated the CSV data-quality report.

## 5. Reusable Python module

The file `src/data_cleaning.py` was implemented with constants and four reusable functions.

### Constants

- `SELECTED_COLUMNS` – the 18 source fields used by the project.
- `NUMERIC_COLUMNS` – the 12 fields converted to numeric values.
- `DATE_COLUMNS` – `issue_d` and `last_pymnt_d`.
- `CHUNK_SIZE` – default chunk size of 100,000 rows.

### Functions

| Function | Implementation |
|---|---|
| `load_data_in_chunks(raw_file, chunksize=CHUNK_SIZE)` | Reads only the selected columns from the raw source in chunks |
| `clean_chunk(chunk)` | Excludes incomplete core records, converts ID/numeric/date types, and normalizes negligible negative late-fee residuals |
| `clean_dataset(raw_file, output_file, chunksize=CHUNK_SIZE)` | Runs the cleaning process across the full source, writes the cleaned CSV incrementally, and returns processing counts |
| `generate_quality_report(cleaned_file, report_file)` | Scans the cleaned dataset in chunks, calculates missing-value counts and percentages, checks ID uniqueness and negative late fees, and exports a CSV report |

The module separates reusable processing logic from notebook exploration. This makes the cleaning procedure easier to rerun and maintain.

## 6. Cleaning and data-handling decisions implemented

| Data issue | Phase 2 action |
|---|---|
| 33 records missing core fields including `loan_status` and `funded_amnt` | Excluded from the main cleaned dataset and preserved in an audit CSV |
| Missing `annual_inc` after exclusion | Four values retained as null |
| Missing `last_pymnt_d` after exclusion | 2,427 values retained as null |
| Loan identifier | Converted to string; no duplicate IDs found |
| Date fields | Parsed using `%b-%Y`; invalid date strings were not found |
| Eight tiny negative `total_rec_late_fee` values | Normalized to zero as negligible floating-point residuals |
| Extreme annual income observations | Retained; no arbitrary capping or deletion |
| 21 cases where principal received exceeded funded amount | Retained; excess ranged approximately from $0.02 to $0.25 |
| Raw source | Preserved unchanged |

No imputation was performed for the remaining missing values.

## 7. Final output and validation

The cleaning process produced the following results:

| Metric | Result |
|---|---:|
| Original source records | 2,260,701 |
| Excluded incomplete records | 33 |
| Final cleaned records | 2,260,668 |
| Selected columns | 18 |
| Unique IDs in cleaned dataset | 2,260,668 |
| Duplicate IDs | 0 |
| Negative late fees after cleaning | 0 |
| Missing `issue_d` | 0 |
| Missing `last_pymnt_d` | 2,427 |
| Missing `annual_inc` | 4 |
| Total remaining missing values | 2,431 |

The reusable pipeline was executed independently. Its output had the same shape as the notebook-generated cleaned dataset, and `DataFrame.equals()` returned `True`.

## 8. Skills and technical practices used

### Python
- Defining and using reusable functions
- Creating and importing custom modules
- Reloading modules during notebook development
- Managing file paths with `pathlib`
- Iterating over chunk-based data readers
- Writing CSV output incrementally

### Pandas and data preparation
- `read_csv()` with `usecols`, `chunksize`, and `low_memory`
- Missing-value profiling and Boolean masks
- Numeric conversion with `to_numeric()`
- Date parsing with `to_datetime()` and explicit formats
- String dtype handling for identifiers
- CSV export and DataFrame equality checks

### Data quality and analytical practices
- Missing-value and duplicate-ID audits
- Numeric range and financial relationship checks
- Investigation of outliers without automatic deletion
- Documented treatment of negligible floating-point residuals
- Retention of audit records for excluded data
- Reproducible, chunk-based processing

## 9. Project structure after Phase 2

```text
Loan Tracker/
├── data/
│   ├── raw/
│   │   └── accepted_2007_to_2018Q4.csv.gz
│   └── processed/
│       ├── loans_cleaned.csv
│       ├── incomplete_core_records.csv
│       └── data_quality_report.csv
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   └── 02_data_cleaning.ipynb
├── reports/
│   ├── business_requirements.md
│   ├── data_dictionary.md
│   ├── kpi_definitions.md
│   ├── analysis_findings.md
│   ├── data_quality_report.md
│   └── phase2_implementation_log.md
├── sql/
├── src/
│   └── data_cleaning.py
├── download_dataset.py
├── README.md
└── requirements.txt
```

The `phase2_implementation_log.md` entry in the tree is this document. The temporary test CSV is not part of the intended final structure.

## 10. Phase 2 completion checklist

- [x] Created a separate data-cleaning notebook.
- [x] Selected and processed the 18 required fields.
- [x] Investigated missing values and recorded handling decisions.
- [x] Exported the 33 incomplete core records for audit.
- [x] Validated ID uniqueness and duplicates.
- [x] Parsed and audited the date fields.
- [x] Investigated numeric extremes and financial relationships.
- [x] Created the cleaned dataset.
- [x] Validated the cleaned dataset.
- [x] Implemented reusable cleaning functions.
- [x] Reproduced the notebook output using the reusable pipeline.
- [x] Generated the CSV data-quality report.
- [x] Created the written data-quality report.
- [x] Documented Phase 2 implementation changes.

## 11. Handoff to the next phase

**Phase 2 – Python Data Cleaning: Completed.**

The primary output for the next phase is `data/processed/loans_cleaned.csv`. Phase 3 is planned to cover PostgreSQL database development, including database/table design, loading the cleaned data, keys and constraints, and reconciliation of record counts and financial totals.

PostgreSQL development and SQL analytics have not been implemented as part of Phase 2.
