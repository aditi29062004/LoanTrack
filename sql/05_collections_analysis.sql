SELECT
    COUNT(*) AS total_loans,
    SUM(recoveries) AS total_recoveries,
    ROUND(AVG(recoveries), 2) AS average_recovery_per_loan,
    COUNT(*) FILTER (WHERE recoveries > 0) AS loans_with_recoveries,
    COUNT(*) FILTER (WHERE recoveries = 0) AS loans_without_recoveries
FROM fact_repayment;

SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    SUM(r.recoveries) AS total_recoveries,
    ROUND(AVG(r.recoveries), 2) AS average_recovery
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.loan_status
ORDER BY total_recoveries DESC;

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    SUM(r.recoveries) AS total_recoveries,
    ROUND(AVG(r.recoveries), 2) AS average_recovery
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.grade
ORDER BY total_recoveries DESC;

SELECT
    l.purpose,
    COUNT(*) AS total_loans,
    SUM(r.recoveries) AS total_recoveries,
    ROUND(AVG(r.recoveries), 2) AS average_recovery
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.purpose
ORDER BY total_recoveries DESC;

SELECT
    COUNT(*) AS charged_off_loans,
    SUM(r.recoveries) AS total_recoveries,
    ROUND(AVG(r.recoveries), 2) AS average_recovery_per_charged_off_loan,
    COUNT(*) FILTER (WHERE r.recoveries > 0) AS loans_with_recoveries,
    ROUND(
        COUNT(*) FILTER (WHERE r.recoveries > 0) * 100.0
        / COUNT(*),
        2
    ) AS percentage_of_charged_off_loans_with_recoveries
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
WHERE l.loan_status = 'Charged Off';