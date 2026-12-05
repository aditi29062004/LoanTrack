SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_loans
FROM fact_loans
GROUP BY loan_status
ORDER BY total_loans DESC;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(AVG(funded_amnt), 2) AS average_funded_amount
FROM fact_loans
GROUP BY loan_status
ORDER BY total_funded_amount DESC;

SELECT
    l.grade,
    COUNT(*) AS charged_off_loans,
    SUM(l.funded_amnt) AS total_funded_amount,
    SUM(r.total_pymnt) AS total_payments_received,
    SUM(r.recoveries) AS total_recoveries,
    SUM(r.out_prncp) AS total_outstanding_principal
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
WHERE l.loan_status = 'Charged Off'
GROUP BY l.grade
ORDER BY charged_off_loans DESC;

SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    SUM(r.out_prncp) AS total_outstanding_principal,
    ROUND(AVG(r.out_prncp), 2) AS average_outstanding_principal
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.loan_status
ORDER BY total_outstanding_principal DESC;

SELECT
    l.grade,
    l.loan_status,
    COUNT(*) AS total_loans
FROM fact_loans l
GROUP BY l.grade, l.loan_status
ORDER BY l.grade, total_loans DESC;