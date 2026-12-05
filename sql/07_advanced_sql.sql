SELECT
    grade,
    SUM(funded_amnt) AS total_funded_amount,
    RANK() OVER (
        ORDER BY SUM(funded_amnt) DESC
    ) AS funding_rank
FROM fact_loans
GROUP BY grade
ORDER BY funding_rank;

SELECT
    grade,
    SUM(funded_amnt) AS total_funded_amount,
    ROUND(
        SUM(funded_amnt) * 100.0
        / SUM(SUM(funded_amnt)) OVER (),
        2
    ) AS funding_contribution_percentage
FROM fact_loans
GROUP BY grade
ORDER BY total_funded_amount DESC;

WITH grade_risk AS (
    SELECT
        grade,
        COUNT(*) AS total_loans,
        COUNT(*) FILTER (
            WHERE loan_status = 'Charged Off'
        ) AS charged_off_loans
    FROM fact_loans
    GROUP BY grade
)
SELECT
    grade,
    total_loans,
    charged_off_loans,
    ROUND(
        charged_off_loans * 100.0 / total_loans,
        2
    ) AS charged_off_share
FROM grade_risk
ORDER BY charged_off_share DESC;

SELECT
    EXTRACT(YEAR FROM issue_date)::INTEGER AS issue_year,
    COUNT(*) AS total_loans,
    SUM(funded_amnt) AS yearly_funding,
    SUM(SUM(funded_amnt)) OVER (
        ORDER BY EXTRACT(YEAR FROM issue_date)
    ) AS cumulative_funding
FROM fact_loans
GROUP BY EXTRACT(YEAR FROM issue_date)
ORDER BY issue_year;

WITH grade_chargeoff AS (
    SELECT
        grade,
        COUNT(*) AS total_loans,
        COUNT(*) FILTER (
            WHERE loan_status = 'Charged Off'
        ) AS charged_off_loans
    FROM fact_loans
    GROUP BY grade
),
grade_rates AS (
    SELECT
        grade,
        total_loans,
        charged_off_loans,
        charged_off_loans * 100.0 / total_loans
            AS charged_off_share
    FROM grade_chargeoff
)
SELECT
    grade,
    total_loans,
    charged_off_loans,
    ROUND(charged_off_share, 2) AS charged_off_share
FROM grade_rates
WHERE charged_off_share > (
    SELECT
        COUNT(*) FILTER (
            WHERE loan_status = 'Charged Off'
        ) * 100.0 / COUNT(*)
    FROM fact_loans
)
ORDER BY charged_off_share DESC;
