-- Otázka 3
   
WITH food_prices AS (
    SELECT DISTINCT
        year,
        food_category,
        average_price
    FROM t_tereza_necasova_project_sql_primary_final
),
price_growth AS (
    SELECT
        food_category,
        average_price,
        LAG(average_price) OVER (
            PARTITION BY food_category
            ORDER BY year
        ) AS previous_price
    FROM food_prices
)
SELECT
    food_category,
    ROUND(AVG(((average_price - previous_price) / previous_price) * 100), 2) AS average_percent_growth
FROM price_growth
WHERE previous_price IS NOT NULL
GROUP BY food_category
ORDER BY average_percent_growth
LIMIT 1;


