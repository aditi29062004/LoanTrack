# LoanTrack – Business Requirements

## Business Objective

LoanTrack aims to develop an end-to-end banking analytics solution that analyses loan portfolios, repayment performance, loan-status outcomes and collection/recovery information using Python, SQL and Power BI.

The solution will help financial institutions monitor lending exposure, understand repayment patterns, identify loan segments associated with higher charge-off rates and evaluate recovery performance.

## Business Requirements

1. **Loan Portfolio Monitoring:** Monitor total loans, funded amounts, average loan size and outstanding principal.
2. **Repayment Analysis:** Analyse cumulative payments, principal received, interest collected and late fees.
3. **Credit Risk Monitoring:** Examine loan statuses, charge-offs and differences in outcomes across loan grades.
4. **Borrower Segmentation:** Compare loan outcomes across borrower income groups, loan purposes and credit grades.
5. **Collections and Recovery Analysis:** Evaluate recorded recoveries and late fees, particularly for charged-off loans.
6. **Management Reporting:** Present financial KPIs and analytical findings through SQL-based analysis and Power BI dashboards.

## Scope and Limitations

The selected LendingClub dataset contains loan-level records and cumulative repayment information. It does not provide a complete monthly EMI transaction history.

Therefore, LoanTrack will focus on loan-level repayment and status analysis. It will not claim to calculate exact missed EMI dates or Days Past Due without appropriate transaction-level data.