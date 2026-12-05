SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount
FROM fact_loans
GROUP BY grade
ORDER BY total_funded_amount DESC;

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount
FROM fact_loans
GROUP BY purpose
ORDER BY total_funded_amount DESC;

SELECT
    EXTRACT(YEAR FROM issue_date) AS issue_year,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount
FROM fact_loans
GROUP BY EXTRACT(YEAR FROM issue_date)
ORDER BY issue_year;

SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM fact_loans
GROUP BY grade
ORDER BY grade;

SELECT
    CASE
        WHEN loan_amnt <= 5000 THEN 'Up to 5K'
        WHEN loan_amnt <= 10000 THEN '5K–10K'
        WHEN loan_amnt <= 20000 THEN '10K–20K'
        WHEN loan_amnt <= 30000 THEN '20K–30K'
        ELSE '30K–40K'
    END AS loan_amount_range,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount
FROM fact_loans
GROUP BY loan_amount_range
ORDER BY MIN(loan_amnt);