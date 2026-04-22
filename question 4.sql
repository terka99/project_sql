-- Otázka 4

WITH wages AS (
    SELECT
        year,
        AVG(average_wage) AS avg_wage
    FROM (
        SELECT DISTINCT
            year,
            industry_branch,
            average_wage
        FROM t_tereza_necasova_project_sql_primary_final
    ) AS wage_data
    GROUP BY year
),
prices AS (
    SELECT
        year,
        AVG(average_price) AS avg_price
    FROM (
        SELECT DISTINCT
            year,
            food_category,
            average_price
        FROM t_tereza_necasova_project_sql_primary_final
    ) AS price_data
    GROUP BY year
),
growth AS (
    SELECT
        wages.year,
        prices.avg_price,
        LAG(prices.avg_price) OVER (ORDER BY prices.year) AS previous_price,
        wages.avg_wage,
        LAG(wages.avg_wage) OVER (ORDER BY wages.year) AS previous_wage
    FROM wages
    JOIN prices
        ON wages.year = prices.year
)
SELECT
    year,
    ROUND((avg_price / previous_price - 1) * 100, 2) AS price_growth,
    ROUND((avg_wage / previous_wage - 1) * 100, 2) AS wage_growth,
    ROUND(
        ((avg_price / previous_price - 1) * 100)
        - ((avg_wage / previous_wage - 1) * 100),
        2
    ) AS difference
FROM growth
WHERE previous_price IS NOT NULL
  AND previous_wage IS NOT NULL
ORDER BY year;

