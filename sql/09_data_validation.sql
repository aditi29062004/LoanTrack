SELECT
    (SELECT COUNT(*) FROM stg_loans) AS staging_count,
    (SELECT COUNT(*) FROM fact_loans) AS fact_loans_count,
    (SELECT COUNT(*) FROM fact_repayment) AS repayment_count,
    (SELECT COUNT(*) FROM dim_date) AS date_dimension_count;

SELECT
    'fact_loans' AS table_name,
    COUNT(*) AS duplicate_ids
FROM (
    SELECT loan_id
    FROM fact_loans
    GROUP BY loan_id
    HAVING COUNT(*) > 1
) duplicates
UNION ALL
SELECT
    'fact_repayment',
    COUNT(*)
FROM (
    SELECT loan_id
    FROM fact_repayment
    GROUP BY loan_id
    HAVING COUNT(*) > 1
) duplicates;

SELECT
    COUNT(*) AS unmatched_repayment_records
FROM fact_repayment r
LEFT JOIN fact_loans l
    ON r.loan_id = l.loan_id
WHERE l.loan_id IS NULL;

SELECT
    (SELECT SUM(funded_amnt) FROM stg_loans)
        AS staging_funded_amount,

    (SELECT SUM(funded_amnt) FROM fact_loans)
        AS fact_funded_amount,

    (SELECT SUM(total_pymnt) FROM stg_loans)
        AS staging_total_payments,

    (SELECT SUM(total_pymnt) FROM fact_repayment)
        AS fact_total_payments,

    (SELECT SUM(recoveries) FROM stg_loans)
        AS staging_recoveries,

    (SELECT SUM(recoveries) FROM fact_repayment)
        AS fact_recoveries;

SELECT
    COUNT(*) FILTER (
        WHERE d1.full_date IS NULL
    ) AS unmatched_issue_dates,

    COUNT(*) FILTER (
        WHERE r.last_payment_date IS NOT NULL
          AND d2.full_date IS NULL
    ) AS unmatched_last_payment_dates,

    COUNT(*) FILTER (
        WHERE r.last_payment_date IS NULL
    ) AS missing_last_payment_dates

FROM fact_loans l
JOIN fact_repayment r
    ON l.loan_id = r.loan_id

LEFT JOIN dim_date d1
    ON l.issue_date = d1.full_date

LEFT JOIN dim_date d2
    ON r.last_payment_date = d2.full_date;