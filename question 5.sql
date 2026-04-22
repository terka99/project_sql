--Otázka 5

WITH gdp_data AS (
    SELECT
        year,
        (
            (gdp - LAG(gdp) OVER (ORDER BY year))
            / LAG(gdp) OVER (ORDER BY year)
        ) * 100 AS gdp_growth
    FROM t_tereza_necasova_project_sql_secondary_final
),
yearly_wages AS (
    SELECT
        year,
        AVG(average_wage) AS avg_wage
    FROM (
        SELECT DISTINCT
            year,
            industry_branch,
            average_wage
        FROM t_tereza_necasova_project_sql_primary_final
    ) AS wages
    GROUP BY year
),
wage_growth AS (
    SELECT
        year,
        (
            (avg_wage - LAG(avg_wage) OVER (ORDER BY year))
            / LAG(avg_wage) OVER (ORDER BY year)
        ) * 100 AS wage_growth
    FROM yearly_wages
),
yearly_food_prices AS (
    SELECT
        year,
        AVG(average_price) AS avg_price
    FROM (
        SELECT DISTINCT
            year,
            food_category,
            average_price
        FROM t_tereza_necasova_project_sql_primary_final
    ) AS prices
    GROUP BY year
),
price_growth AS (
    SELECT
        year,
        (
            (avg_price - LAG(avg_price) OVER (ORDER BY year))
            / LAG(avg_price) OVER (ORDER BY year)
        ) * 100 AS price_growth
    FROM yearly_food_prices
)
SELECT
    g.year,
    ROUND(g.gdp_growth::numeric, 2) AS gdp_growth_pct,
    ROUND(w.wage_growth::numeric, 2) AS wage_growth_pct,
    ROUND(p.price_growth::numeric, 2) AS price_growth_pct,
    ROUND(LEAD(w.wage_growth) OVER (ORDER BY g.year)::numeric, 2) AS next_year_wage_growth_pct,
    ROUND(LEAD(p.price_growth) OVER (ORDER BY g.year)::numeric, 2) AS next_year_price_growth_pct
FROM gdp_data g
JOIN wage_growth w
    ON g.year = w.year
JOIN price_growth p
    ON g.year = p.year
WHERE g.gdp_growth IS NOT NULL
  AND w.wage_growth IS NOT NULL
  AND p.price_growth IS NOT NULL
ORDER BY g.year;

