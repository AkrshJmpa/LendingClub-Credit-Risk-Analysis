
WITH grade_risk AS (
    SELECT
        grade,

        COUNT(*) AS total_loans,

        SUM(loan_amnt::NUMERIC) AS total_loan_amount,

        COUNT(*) FILTER (
            WHERE loan_status IN ('Charged Off', 'Default')
        ) AS defaulted_loans,

        SUM(loan_amnt::NUMERIC) FILTER (
            WHERE loan_status IN ('Charged Off', 'Default')
        ) AS defaulted_loan_exposure,

        SUM(recoveries::NUMERIC) FILTER (
            WHERE loan_status IN ('Charged Off', 'Default')
        ) AS total_recoveries,

        COUNT(*) FILTER (
            WHERE loan_status IN ('Charged Off', 'Default')
        ) * 100.0 / COUNT(*) AS default_rate,

        SUM(recoveries::NUMERIC) FILTER (
            WHERE loan_status IN ('Charged Off', 'Default')
        ) * 100.0 /
        NULLIF(
            SUM(loan_amnt::NUMERIC) FILTER (
                WHERE loan_status IN ('Charged Off', 'Default')
            ), 0
        ) AS recovery_rate,

        100.0 - (
            SUM(recoveries::NUMERIC) FILTER (
                WHERE loan_status IN ('Charged Off', 'Default')
            ) * 100.0 /
            NULLIF(
                SUM(loan_amnt::NUMERIC) FILTER (
                    WHERE loan_status IN ('Charged Off', 'Default')
                ), 0
            )
        ) AS lgd_proxy

    FROM raw_lendingclub

    WHERE loan_status IN (
        'Fully Paid',
        'Charged Off',
        'Default'
    )

    GROUP BY grade
),

stress_calculation AS (
    SELECT
        *,

        default_rate * 1.20 AS stressed_pd,

        LEAST(lgd_proxy + 5, 100) AS stressed_lgd,

        total_loan_amount * 1.05 AS stressed_ead

    FROM grade_risk
),

ecl_calculation AS (
    SELECT
        *,

        (default_rate / 100.0)
        * (lgd_proxy / 100.0)
        * total_loan_amount AS historical_ecl,

        (stressed_pd / 100.0)
        * (stressed_lgd / 100.0)
        * stressed_ead AS stressed_ecl

    FROM stress_calculation
)

SELECT
    grade,

    total_loans,
    defaulted_loans,

    -- Historical and stressed PD
    ROUND(default_rate, 2) AS historical_pd,
    ROUND(stressed_pd, 2) AS stressed_pd,

    -- Historical and stressed LGD
    ROUND(lgd_proxy, 2) AS historical_lgd,
    ROUND(stressed_lgd, 2) AS stressed_lgd,

    -- Historical and stressed EAD
    ROUND(total_loan_amount, 2) AS historical_ead,
    ROUND(stressed_ead, 2) AS stressed_ead,

    -- Historical and stressed ECL
    ROUND(historical_ecl, 2) AS historical_ecl,
    ROUND(stressed_ecl, 2) AS stressed_ecl,

    -- Additional ECL
    ROUND(
        stressed_ecl - historical_ecl,
        2
    ) AS additional_ecl,

    -- Contribution to total additional ECL
    ROUND(
        (stressed_ecl - historical_ecl)
        / NULLIF(
            SUM(stressed_ecl - historical_ecl) OVER (),
            0
        ) * 100,
        2
    ) AS ecl_contribution_percentage,

    -- Historical and stressed ECL ratios
    ROUND(
        historical_ecl
        / NULLIF(total_loan_amount, 0) * 100,
        2
    ) AS historical_ecl_ratio,

    ROUND(
        stressed_ecl
        / NULLIF(stressed_ead, 0) * 100,
        2
    ) AS stressed_ecl_ratio

FROM ecl_calculation

ORDER BY grade;
