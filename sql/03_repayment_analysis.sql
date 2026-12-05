SELECT
    COUNT(*) AS total_loans,
    SUM(total_pymnt) AS total_payments_received,
    SUM(total_rec_prncp) AS total_principal_received,
    SUM(total_rec_int) AS total_interest_received,
    SUM(total_rec_late_fee) AS total_late_fees_received,
    SUM(recoveries) AS total_recoveries,
    SUM(out_prncp) AS total_outstanding_principal
FROM fact_repayment;

SELECT
    ROUND(AVG(total_pymnt), 2) AS average_total_payment,
    ROUND(AVG(total_rec_prncp), 2) AS average_principal_received,
    ROUND(AVG(total_rec_int), 2) AS average_interest_received,
    ROUND(AVG(out_prncp), 2) AS average_outstanding_principal
FROM fact_repayment;

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    SUM(r.total_pymnt) AS total_payments_received,
    ROUND(AVG(r.total_pymnt), 2) AS average_payment,
    SUM(r.out_prncp) AS total_outstanding_principal
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.grade
ORDER BY total_payments_received DESC;

SELECT
    l.purpose,
    COUNT(*) AS total_loans,
    SUM(r.total_pymnt) AS total_payments_received,
    ROUND(AVG(r.total_pymnt), 2) AS average_payment
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.purpose
ORDER BY total_payments_received DESC;

SELECT
    l.grade,
    SUM(l.funded_amnt) AS total_funded_amount,
    SUM(r.total_pymnt) AS total_payments_received,
    ROUND(
        SUM(r.total_pymnt) / NULLIF(SUM(l.funded_amnt), 0) * 100,
        2
    ) AS cumulative_payment_to_funding_ratio
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.grade
ORDER BY l.grade;