SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(funded_amnt), 2) AS average_funded_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(annual_inc), 2) AS average_annual_income
FROM fact_loans
GROUP BY grade
ORDER BY grade;

SELECT
    CASE
        WHEN annual_inc < 30000 THEN 'Below 30K'
        WHEN annual_inc < 60000 THEN '30K-60K'
        WHEN annual_inc < 100000 THEN '60K-100K'
        WHEN annual_inc < 150000 THEN '100K-150K'
        ELSE 'Above 150K'
    END AS income_segment,
    COUNT(*) AS total_loans,
    ROUND(AVG(funded_amnt), 2) AS average_funded_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM fact_loans
WHERE annual_inc IS NOT NULL
GROUP BY income_segment
ORDER BY MIN(annual_inc);

SELECT
    purpose,
    grade,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount
FROM fact_loans
GROUP BY purpose, grade
ORDER BY total_funded_amount DESC;

SELECT
    CASE
        WHEN loan_amnt <= 5000 THEN 'Up to 5K'
        WHEN loan_amnt <= 10000 THEN '5K-10K'
        WHEN loan_amnt <= 20000 THEN '10K-20K'
        WHEN loan_amnt <= 30000 THEN '20K-30K'
        ELSE '30K-40K'
    END AS loan_size_segment,
    loan_status,
    COUNT(*) AS total_loans
FROM fact_loans
GROUP BY loan_size_segment, loan_status
ORDER BY MIN(loan_amnt), total_loans DESC;

SELECT
    CASE
        WHEN annual_inc < 30000 THEN 'Below 30K'
        WHEN annual_inc < 60000 THEN '30K-60K'
        WHEN annual_inc < 100000 THEN '60K-100K'
        WHEN annual_inc < 150000 THEN '100K-150K'
        ELSE 'Above 150K'
    END AS income_segment,
    COUNT(*) AS total_loans,
    COUNT(*) FILTER (
        WHERE loan_status = 'Charged Off'
    ) AS charged_off_loans,
    ROUND(
        COUNT(*) FILTER (
            WHERE loan_status = 'Charged Off'
        ) * 100.0 / COUNT(*),
        2
    ) AS recorded_charged_off_share
FROM fact_loans
WHERE annual_inc IS NOT NULL
GROUP BY income_segment
ORDER BY MIN(annual_inc);