# LoanTrack – Data Dictionary

**Dataset:** LendingClub All Loan Data (2007–2018)  
**Source file:** `accepted_2007_to_2018Q4.csv.gz`

## 1. Loan Identification

| Column | Description | Business Use |
|---|---|---|
| `id` | Unique loan identifier | Counting and identifying loans |

## 2. Loan and Financial Details

| Column | Description | Business Use |
|---|---|---|
| `loan_amnt` | Amount requested by the borrower | Loan amount analysis |
| `funded_amnt` | Amount funded by the lender | Portfolio size and exposure |
| `installment` | Scheduled monthly payment amount | Understanding repayment obligations |
| `int_rate` | Interest rate assigned to the loan | Interest rate and risk analysis |
| `annual_inc` | Borrower's stated annual income | Borrower profile analysis |
| `grade` | LendingClub-assigned loan grade | Credit risk segmentation |
| `purpose` | Stated purpose of the loan | Loan purpose analysis |
| `term` | Loan repayment term | Loan segmentation |

## 3. Loan Dates and Status

| Column | Description | Business Use |
|---|---|---|
| `issue_d` | Month and year the loan was issued | Loan issuance trends |
| `loan_status` | Current reported status of the loan | Portfolio and credit risk monitoring |
| `last_pymnt_d` | Date of the most recent recorded payment | Last payment analysis |

## 4. Repayment and Collections

| Column | Description | Business Use |
|---|---|---|
| `total_pymnt` | Total payments received on the loan | Overall repayment analysis |
| `total_rec_prncp` | Total principal received | Principal repayment analysis |
| `total_rec_int` | Total interest received | Interest collection analysis |
| `total_rec_late_fee` | Total late fees received | Late fee analysis |
| `last_pymnt_amnt` | Amount of the most recent payment | Recent payment analysis |
| `recoveries` | Post charge-off recovery amount | Collections and recovery analysis |
| `out_prncp` | Remaining outstanding principal | Outstanding portfolio exposure |

## 5. Important Interpretation Notes

1. `funded_amnt` represents the amount funded, not necessarily the amount ultimately lost.
2. `total_pymnt`, `total_rec_prncp`, and `total_rec_int` are cumulative loan-level amounts, not individual monthly transactions.
3. `recoveries` represents amounts recovered after charge-off; it should not be confused with regular repayments.
4. `out_prncp` represents outstanding principal and should not automatically be treated as a financial loss.
5. `last_pymnt_d` records the most recent payment date. It does not provide a complete payment history.
6. The descriptions above are preliminary business interpretations and will be checked against the dataset documentation and actual values during exploration.

