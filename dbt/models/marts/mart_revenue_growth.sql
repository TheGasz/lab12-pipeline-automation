WITH monthly_revenue AS (
    SELECT
        strftime(date_key, '%Y-%m') AS month,
        SUM(total_amount) AS total_revenue
    FROM {{ ref('fact_sales') }}
    GROUP BY 1
)

SELECT
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month))
        / NULLIF(LAG(total_revenue) OVER (ORDER BY month), 0) * 100,
        2
    ) AS mom_growth_pct
FROM monthly_revenue
ORDER BY month