# LoanTrack – Loan Repayment & Collections Analytics Platform

## 1. Project Overview

LoanTrack is an end-to-end financial data analytics project designed to analyse loan portfolio performance, repayment behaviour, credit risk, and collection outcomes.

Using LendingClub loan data from 2007–2018, the project transforms raw loan records into structured analytical data, performs SQL-based financial analysis, identifies portfolio and repayment trends using Python, and presents key performance indicators through an interactive Power BI dashboard.

The project demonstrates a complete analytics workflow, from business understanding and data preparation to database development, financial analysis, and dashboard reporting.

## 2. Business Objective

The objective is to help financial institutions understand loan portfolio performance and repayment outcomes through data-driven analysis.

Key business objectives:

- Monitor loan portfolio size and funded amounts.
- Analyse repayment performance and outstanding principal.
- Identify credit risk patterns across loan grades and borrower segments.
- Examine charged-off loans and recovery outcomes.
- Evaluate principal, interest, and late-fee collections.
- Develop KPIs that support portfolio monitoring and collection-related decisions.

## 3. Dataset

**Source:** [LendingClub – All Loan Data (2007–2018)](https://www.kaggle.com/datasets/wordsforthewise/lending-club)

**Dataset:** Accepted Loans  
**Source file:** `accepted_2007_to_2018Q4.csv.gz`

The dataset contains historical loan-level information, including loan characteristics, borrower attributes, repayment amounts, recoveries, and loan outcomes.

| Attribute | Details |
|---|---|
| Original dataset columns | 151 |
| Selected analytical columns | 18 |
| Raw loan records | 2,260,701 |
| Cleaned loan records | 2,260,668 |
| Unique loan IDs in cleaned data | 2,260,668 |
| Analysis period | 2007–2018 |

The original dataset is retained locally and excluded from GitHub because of its size. Refer to the dataset source above to obtain it.

## 4. Technology Stack

| Area | Technologies |
|---|---|
| Programming | Python 3.11.9 |
| Data manipulation | Pandas, NumPy |
| Data visualization | Matplotlib, Seaborn |
| Database | PostgreSQL |
| Querying and analysis | SQL |
| Database management | pgAdmin |
| Business intelligence | Power BI, DAX |
| Development environment | Jupyter Notebook, VS Code |
| Dataset acquisition | KaggleHub |
| Version control | Git, GitHub |

## Power BI Dashboard Preview

LoanTrack includes an interactive six-page Power BI dashboard built using PostgreSQL reporting views. It provides an overview of loan portfolio performance, repayment trends, credit risk, and recovery analysis.

### 1. Portfolio Overview

![Portfolio Overview](docs/screenshots/01_portfolio_overview.png)

### 2. Repayment & Credit Risk

![Repayment & Credit Risk](docs/screenshots/02_repayment_credit_risk.png)

### 3. Portfolio & Risk Analysis

![Portfolio & Risk Analysis](docs/screenshots/03_portfolio_risk_analysis.png)

### 4. Grade-wise Portfolio Analysis

![Grade-wise Portfolio Analysis](docs/screenshots/04_grade_analysis.png)

### 5. Repayment & Collections Analysis

![Repayment & Collections Analysis](docs/screenshots/05_repayment_collections.png)

### 6. Recovery Analysis

![Recovery Analysis](docs/screenshots/06_recovery_analysis.png)

The complete Power BI dashboard is available at `dashboard/LoanTrack.pbix`.

## 5. Project Workflow

The project was implemented in six phases.

### Phase 1 – Business Understanding & Dataset Exploration

- Defined the business problem and analytical objectives.
- Selected and explored the LendingClub dataset.
- Identified relevant loan, borrower, repayment, and collection fields.
- Prepared business requirements, data dictionary, KPI definitions, and analytical questions.

### Phase 2 – Data Cleaning & Preprocessing

- Developed a reusable Python data-cleaning pipeline.
- Processed the large dataset using chunk-based processing.
- Selected 18 relevant analytical columns.
- Handled missing core records, data types, date fields, and numerical inconsistencies.
- Generated cleaned data and data quality reports.

**Output:** 2,260,668 cleaned loan records.

### Phase 3 – PostgreSQL Database Development

- Created the `loantrack_db` PostgreSQL database.
- Loaded cleaned loan data into a staging table.
- Developed analytical tables:
  - `fact_loans`
  - `fact_repayment`
  - `dim_date`
- Established primary and foreign key relationships.
- Validated record counts, uniqueness, financial reconciliation, and date relationships.

### Phase 4 – SQL-Based Financial Analysis

- Developed 35 analytical SQL queries and 5 validation queries.
- Performed portfolio, repayment, delinquency, collection, and segmentation analysis.
- Applied joins, aggregations, CTEs, CASE expressions, subqueries, and window functions.
- Created five reporting views:

| Reporting View | Purpose |
|---|---|
| `vw_portfolio_summary` | Overall loan portfolio metrics |
| `vw_loan_status_summary` | Loan distribution by status |
| `vw_grade_risk_summary` | Credit-grade risk analysis |
| `vw_repayment_summary` | Repayment performance |
| `vw_collections_summary` | Collection and recovery analysis |

### Phase 5 – Python EDA & Financial Insights

- Conducted exploratory and financial analysis using Pandas and NumPy.
- Examined loan distributions, interest rates, income, grades, and loan purposes.
- Analysed charged-off loans and recovery patterns.
- Evaluated Pearson and Spearman correlations.
- Generated 14 visualisations and 17 analytical summary tables.
- Documented findings and analytical limitations.

### Phase 6 – Power BI Dashboard & Validation

Developed a six-page Power BI dashboard using PostgreSQL reporting views.

| Dashboard Page | Focus |
|---|---|
| Portfolio Overview | Portfolio size and financial KPIs |
| Repayment & Credit Risk | Repayment performance and charge-offs |
| Portfolio & Risk Analysis | Loan status and grade-level risk |
| Grade-wise Portfolio Analysis | Funded amounts and loan distribution by grade |
| Repayment & Collections Analysis | Principal, interest, and recoveries |
| Recovery Analysis | Recovery counts and average recovery |

The dashboard includes eight KPI measures:

- Total Loans
- Total Funded Amount
- Total Payments Received
- Outstanding Principal
- Principal Repaid
- Interest Received
- Payment-to-Funded Ratio
- Charged-Off Share

## 6. Key Financial Findings

The following figures are based on the completed analysis.

| Metric | Result |
|---|---:|
| Total Loans | 2,260,668 |
| Total Funded Amount | $34.00 billion |
| Total Payments Received | $27.31 billion |
| Outstanding Principal | $9.51 billion |
| Principal Received | $21.49 billion |
| Interest Received | $5.50 billion |
| Payment-to-Funded Ratio | 80.33% |
| Charged-Off Share | 11.88% |

### Additional Insights

- Grades B and C account for 58.10% of loan records.
- Debt consolidation represents 56.53% of loans.
- The average interest rate is 13.09%.
- Grade G has a substantially higher charged-off share than Grade A.
- Recoveries are concentrated in charged-off loans, with positive recoveries observed in 68.77% of standard charged-off records.

Refer to `reports/financial_insights.md` for the detailed findings and supporting analysis.

## 7. Database Design

The analytical database uses three core tables:

| Table | Description |
|---|---|
| `fact_loans` | Loan-level attributes, funded amounts, and loan status |
| `fact_repayment` | Cumulative repayment, recovery, and outstanding balance fields |
| `dim_date` | Date dimension for issue and last-payment dates |

The staging table `stg_loans` was used during the data-loading process.

See `docs/loantrack_erd.png` for the database entity relationship diagram.

## 8. Repository Structure

```text
LoanTrack/
├── dashboard/
│   └── LoanTrack.pbix
├── data/
│   ├── raw/                  # Local dataset; excluded from GitHub
│   └── processed/            # Local processed data; excluded from GitHub
├── docs/
│   └── loantrack_erd.png
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_financial_eda.ipynb
├── outputs/
│   └── phase5/
│       ├── charts/
│       └── tables/
├── phases/
│   ├── phase1_report.md
│   ├── phase2_report.md
│   ├── phase3_report.md
│   ├── phase4_report.md
│   ├── phase5_report.md
│   └── phase6_report.md
├── reports/
│   ├── analysis_findings.md
│   ├── analytical_questions.md
│   ├── business_requirements.md
│   ├── data_dictionary.md
│   ├── data_quality_report.md
│   ├── financial_insights.md
│   └── kpi_definitions.md
├── sql/
│   ├── 01_basic_analysis.sql
│   ├── 02_portfolio_analysis.sql
│   ├── 03_repayment_analysis.sql
│   ├── 04_delinquency_analysis.sql
│   ├── 05_collections_analysis.sql
│   ├── 06_customer_segmentation.sql
│   ├── 07_advanced_sql.sql
│   ├── 08_reporting_views.sql
│   └── 09_data_validation.sql
├── src/
│   ├── data_cleaning.py
│   └── download_dataset.py
├── .gitignore
├── README.md
└── requirements.txt
```

## 9. Setup & Execution

### Prerequisites

- Python 3.11.9
- PostgreSQL
- pgAdmin
- Power BI Desktop
- Git

### Step 1 – Clone the Repository

```bash
git clone <repository-url>
cd LoanTrack
```

### Step 2 – Create a Python Environment

```bash
python -m venv venv
```

Activate it on Windows:

```powershell
.\venv\Scripts\Activate.ps1
```

### Step 3 – Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4 – Obtain the Dataset

Download the Accepted Loans dataset from the Kaggle source linked above.

Alternatively, the project includes `src/download_dataset.py`, which uses KaggleHub to download the dataset. Kaggle access and authentication may be required.

Place the source dataset in the local `data/raw/` directory.

### Step 5 – Run the Analysis

Use the notebooks in sequence:

1. `01_data_exploration.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_financial_eda.ipynb`

The reusable cleaning pipeline is available in `src/data_cleaning.py`.

### Step 6 – Database Analysis

Create the PostgreSQL database `loantrack_db`, load the cleaned dataset, and execute the SQL files in the `sql/` directory according to their analysis purpose.

The reporting views are defined in `08_reporting_views.sql`.

### Step 7 – Power BI Dashboard

Open `dashboard/LoanTrack.pbix` using Power BI Desktop.

The dashboard uses the PostgreSQL reporting views. Configure the database connection for your local environment when necessary.

## 10. Data Limitations & Analytical Assumptions

The analysis is subject to the following dataset limitations:

- The dataset provides cumulative loan-level repayment information, not a complete monthly EMI transaction history.
- `member_id` is entirely missing, so borrower-level analysis is not performed.
- `out_prncp` represents outstanding principal in the available snapshot; it is not a realised credit loss.
- `funded_amnt` is not equivalent to the amount written off.
- Charged-off share is descriptive and should not be interpreted as a matured-cohort probability of default.
- Payment-to-funded ratio is a portfolio-level measure, not an individual loan repayment rate.
- Positive recovery does not necessarily indicate full recovery of a charged-off loan.
- Correlation results indicate associations, not causation or predictive performance.

These limitations are considered when interpreting the financial findings and dashboard metrics.

## 11. Project Documentation

Additional project documentation is available in:

- `reports/` – Business requirements, data dictionary, KPI definitions, findings, and financial insights.
- `phases/` – Detailed implementation reports for Phases 1–6.
- `docs/` – Database entity relationship diagram.

## 12. Future Improvements

Potential extensions include:

- Adding a monthly repayment transaction dataset for EMI-level analysis.
- Developing vintage and cohort-based default analysis.
- Building predictive credit-risk models.
- Introducing automated data refresh and dashboard pipelines.
- Extending collections analysis with delinquency and recovery timelines.

---

**Project:** LoanTrack – Loan Repayment & Collections Analytics Platform  
**Domain:** Financial Analytics | Credit Risk | Loan Repayment & Collections
