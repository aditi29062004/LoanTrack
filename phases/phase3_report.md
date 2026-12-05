# LoanTrack – Phase 3 Database Development Report

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Target role context:** HSBC Analyst Intern – Fraud & Credit Services  
**Phase:** Phase 3 – PostgreSQL Database Development  
**Completion date:** 5 December 2026  
**Status:** Core implementation completed and validated

---

## 1. Phase objective

The objective of Phase 3 was to load the approved Phase 2 cleaned dataset into PostgreSQL, separate loan attributes from cumulative repayment information, establish relational integrity, and validate record counts and key financial totals.

Approved input: `data/processed/loans_cleaned.csv`.

The Phase 2 audit file `data/processed/incomplete_core_records.csv` was not merged into the analytical dataset.

## 2. Environment and tools

| Component | Version / detail |
|---|---|
| Database | PostgreSQL 18.7 |
| Database administration | pgAdmin 4 |
| Command-line client | `psql` 18.7 |
| Database name | `loantrack_db` |
| Schema | `public` |
| Input | Cleaned CSV, 18 columns |

PostgreSQL was installed, pgAdmin 4 was configured, and the PostgreSQL `bin` directory was added to the Windows PATH. `psql --version` successfully returned PostgreSQL 18.7.

## 3. Database objects implemented

Four tables were created in the `public` schema.

| Table | Purpose | Validated rows |
|---|---|---:|
| `stg_loans` | Staging copy of the approved cleaned dataset | 2,260,668 |
| `fact_loans` | Loan-level attributes and status | 2,260,668 |
| `fact_repayment` | Cumulative repayment and recovery snapshot fields, one row per loan | 2,260,668 |
| `dim_date` | Date dimension for date-based reporting | 142 |

### 3.1 `stg_loans`

Created as the initial landing table for the Phase 2 cleaned CSV. It contains the 18 selected business fields.

Source-to-database mappings:
- CSV `id` → database `loan_id`
- CSV `issue_d` → database `issue_date`
- CSV `last_pymnt_d` → database `last_payment_date`

Financial values were stored using `NUMERIC` types, dates using `DATE`, and identifiers/categories using character types.

### 3.2 `fact_loans`

Stores loan-level descriptive and status attributes, including loan ID, loan amount, funded amount, installment, interest rate, annual income, issue date, loan status, grade and purpose.

The table contains 2,260,668 rows and 2,260,668 distinct loan IDs.

### 3.3 `fact_repayment`

Stores cumulative repayment snapshot fields available in the source: total payments, principal repaid, interest received, late fees, outstanding principal, last payment date, last payment amount and recoveries.

The table contains 2,260,668 rows and 2,260,668 distinct loan IDs.

**Interpretation constraint:** These are loan-level cumulative/snapshot fields. The source does not provide a complete monthly installment transaction ledger, so this table must not be described as a monthly payment-history table.

### 3.4 `dim_date`

A date dimension was created with 142 monthly date records, covering:
- Earliest date: `2007-06-01`
- Latest date: `2019-03-01`

It includes date attributes such as `date_id`, `full_date`, day, month, month name, quarter, year, day of week and day name.

## 4. Data loading process

The cleaned CSV was loaded into `public.stg_loans` using PostgreSQL's `psql` `\copy` command.

An explicit target-column list was supplied because the CSV headers (`id`, `issue_d`, `last_pymnt_d`) differed from the database column names (`loan_id`, `issue_date`, `last_payment_date`). The import used the CSV header row and UTF-8 encoding.

Successful import output:

```text
COPY 2260668
```

A subsequent row-count query returned 2,260,668 rows in `stg_loans`.

An earlier GUI import attempt failed because source fields were not aligned with the target table's expected column order/types. The explicit-column-list `\copy` approach resolved the mapping issue.

## 5. Relational model and constraints

The analytical model contains three related tables: `dim_date`, `fact_loans` and `fact_repayment`.

Implemented foreign-key relationships:

| Child table | Foreign-key column | Referenced table | Referenced column |
|---|---|---|---|
| `fact_loans` | `issue_date` | `dim_date` | `full_date` |
| `fact_repayment` | `loan_id` | `fact_loans` | `loan_id` |
| `fact_repayment` | `last_payment_date` | `dim_date` | `full_date` |

Primary keys were implemented on:
- `fact_loans.loan_id`
- `fact_repayment.loan_id`
- `dim_date.date_id`

`fact_repayment.loan_id` is unique in this model because the source provides one cumulative repayment snapshot per loan.

The ERD was generated in pgAdmin and arranged with `dim_date` on the left, `fact_loans` in the centre and `fact_repayment` on the right. All three relationships were visible. `stg_loans` remains a separate staging table and is intentionally not part of this three-table analytical ERD view.

No borrower/customer dimension was created because the source dataset's `member_id` field is entirely missing. A loan ID was not treated as a customer ID.

## 6. Validation results

### 6.1 Row-count and identifier validation

| Validation | Result |
|---|---:|
| `stg_loans` row count | 2,260,668 |
| `fact_loans` row count | 2,260,668 |
| Distinct IDs in `fact_loans` | 2,260,668 |
| `fact_repayment` row count | 2,260,668 |
| Distinct IDs in `fact_repayment` | 2,260,668 |
| `dim_date` row count | 142 |

The row counts and distinct-ID counts confirm one row per loan in each fact table.

### 6.2 Financial reconciliation

| Metric | Staging total | Fact-table total | Result |
|---|---:|---:|---|
| Funded amount (`funded_amnt`) | 34,004,208,600.00 | 34,004,208,600.00 (`fact_loans`) | Exact match |
| Total payments (`total_pymnt`) | 27,314,649,582.93 | 27,314,649,582.93 (`fact_repayment`) | Exact match |
| Recoveries (`recoveries`) | 325,262,956.86 | 325,262,956.86 (`fact_repayment`) | Exact match |

All three compared financial totals matched exactly. This provides evidence that the staging-to-fact transformations preserved these aggregate measures.

## 7. Key findings

1. The approved Phase 2 cleaned dataset was successfully loaded into PostgreSQL with all **2,260,668** records.
2. Both fact tables contain **2,260,668** records and **2,260,668** distinct loan IDs.
3. The date dimension contains **142** monthly date records covering June 2007 through March 2019.
4. The three foreign-key relationships connect loan issue dates and last-payment dates to the date dimension, and repayment snapshots to their corresponding loan records.
5. Funded amount, total payments and recoveries reconciled exactly between staging and fact tables.
6. The database separates descriptive loan attributes from cumulative repayment snapshot measures, providing a structured basis for subsequent SQL analysis.
7. The missing borrower identifier remains a source limitation; borrower-level modelling has therefore not been introduced.

## 8. Skills and concepts practised

**PostgreSQL and database administration**
- Installing PostgreSQL and configuring pgAdmin.
- Connecting to a local PostgreSQL server and database.
- Creating a database and tables.
- Using `psql` from the Windows terminal.
- Bulk CSV loading using `\copy`, header handling and explicit target-column mapping.

**SQL and relational database design**
- Creating staging and analytical tables.
- Selecting `VARCHAR`, `NUMERIC`, `DATE` and `INTEGER` data types.
- Separating loan attributes from repayment snapshot fields.
- Defining primary keys and foreign keys.
- Creating a date dimension.
- Understanding referential integrity and one-row-per-loan modelling.
- Querying row counts, distinct identifiers and financial aggregates.

**Data validation and financial controls**
- Validating bulk-load record counts.
- Checking uniqueness of loan IDs in fact tables.
- Confirming foreign-key relationships.
- Reconciling financial totals across staging and fact tables.

**Tools actually used:** PostgreSQL 18.7, pgAdmin 4, `psql` 18.7 and SQL.

SQLAlchemy, Psycopg2, automated SQL testing frameworks and Power BI were not implemented in this phase.

## 9. Data limitations and analytical guardrails

- Repayment fields are cumulative loan-level snapshots, not monthly installment transactions.
- Exact missed EMI dates and exact Days Past Due cannot be derived from these fields alone.
- `last_payment_date` is a month-level date encoded at the first day of the month in the cleaned source; it is not an exact payment day.
- The dataset does not contain a usable borrower identifier (`member_id` is entirely missing), so customer-level joins and borrower-level deduplication are unsupported.
- The reconciliation checks establish equality for the three tested aggregate measures; they do not, by themselves, prove every individual field or every possible transformation is correct.

## 10. Phase 3 completion checklist

- [x] Installed PostgreSQL 18.7 and configured pgAdmin 4.
- [x] Configured PATH and verified `psql`.
- [x] Created `loantrack_db`.
- [x] Created `public.stg_loans`.
- [x] Imported the approved Phase 2 cleaned CSV using `psql \copy`.
- [x] Verified 2,260,668 staging rows.
- [x] Created and populated `fact_loans`.
- [x] Created and populated `fact_repayment`.
- [x] Created and populated `dim_date` with 142 rows.
- [x] Established primary and foreign keys.
- [x] Validated fact-table row counts and distinct loan IDs.
- [x] Verified the three foreign-key relationships.
- [x] Generated and arranged the analytical ERD in pgAdmin.
- [x] Reconciled funded amount, total payments and recoveries with exact matches.

**Phase 3 core implementation status: COMPLETE AND VALIDATED.**

## 11. Repository filing location

Save this report in the project repository at:

```text
Loan Tracker/
└── reports/
    └── phase3_database_development_report.md
```

The report documents the work completed in Phase 3. Reusable SQL scripts and an exported ERD image should also be retained in the repository when saved; their export was not confirmed as part of this report.
