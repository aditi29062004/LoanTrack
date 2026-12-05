-- Query 1: Total number of loans
SELECT
    COUNT(*) AS total_loans
FROM fact_loans;


-- Query 2: Total funded amount
SELECT
    SUM(funded_amnt) AS total_funded_amount
FROM fact_loans;


-- Query 3: Average loan amount
SELECT
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount
FROM fact_loans;


-- Query 4: Minimum and maximum loan amount
SELECT
    MIN(loan_amnt) AS minimum_loan,
    MAX(loan_amnt) AS maximum_loan
FROM fact_loans;


-- Query 5: Total loans by loan status
SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM fact_loans
GROUP BY loan_status
ORDER BY total_loans DESC;
