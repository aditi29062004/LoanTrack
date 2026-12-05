CREATE OR REPLACE VIEW vw_portfolio_summary AS
SELECT
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(AVG(funded_amnt), 2) AS average_funded_amount,
    SUM(loan_amnt) AS total_loan_amount
FROM fact_loans;

CREATE OR REPLACE VIEW vw_loan_status_summary AS
SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS portfolio_percentage
FROM fact_loans
GROUP BY loan_status;

CREATE OR REPLACE VIEW vw_grade_risk_summary AS
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    COUNT(*) FILTER (
        WHERE l.loan_status = 'Charged Off'
    ) AS charged_off_loans,
    ROUND(
        COUNT(*) FILTER (
            WHERE l.loan_status = 'Charged Off'
        ) * 100.0 / COUNT(*),
        2
    ) AS charged_off_share,
    ROUND(AVG(l.int_rate), 2) AS average_interest_rate,
    SUM(l.funded_amnt) AS total_funded_amount
FROM fact_loans l
GROUP BY l.grade;

CREATE OR REPLACE VIEW vw_repayment_summary AS
SELECT
    COUNT(*) AS total_loans,
    SUM(total_pymnt) AS total_payments_received,
    SUM(total_rec_prncp) AS total_principal_received,
    SUM(total_rec_int) AS total_interest_received,
    SUM(total_rec_late_fee) AS total_late_fees_received,
    SUM(recoveries) AS total_recoveries,
    SUM(out_prncp) AS total_outstanding_principal
FROM fact_repayment;

CREATE OR REPLACE VIEW vw_collections_summary AS
SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    SUM(r.recoveries) AS total_recoveries,
    COUNT(*) FILTER (
        WHERE r.recoveries > 0
    ) AS loans_with_recoveries,
    ROUND(AVG(r.recoveries), 2) AS average_recovery
FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id
GROUP BY l.loan_status;

SELECT * FROM vw_portfolio_summary;

SELECT * FROM vw_loan_status_summary
ORDER BY total_loans DESC;

SELECT * FROM vw_grade_risk_summary
ORDER BY grade;

SELECT * FROM vw_repayment_summary;

SELECT * FROM vw_collections_summary;