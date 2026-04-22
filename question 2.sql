-- Otázka 2
   
WITH avg_wages AS (
    SELECT
        year,
        ROUND(AVG(average_wage), 2) AS avg_wage
    FROM (
        SELECT DISTINCT
            year,
            industry_branch,
            average_wage
        FROM t_tereza_necasova_project_sql_primary_final
    ) wages_data
    GROUP BY year
),
selected_prices AS (
    SELECT DISTINCT
        year,
        food_category,
        average_price,
        price_value,
        price_unit
    FROM t_tereza_necasova_project_sql_primary_final
    WHERE food_category IN ('Mléko polotučné pasterované', 'Chléb konzumní kmínový')
)
SELECT
    prices.year,
    prices.food_category,
    ROUND((wages.avg_wage / prices.average_price * prices.price_value)::numeric, 0) AS quantity_can_buy,
    prices.price_unit
FROM selected_prices AS prices
JOIN avg_wages AS wages
    ON prices.year = wages.year
WHERE prices.year IN (
    SELECT MIN(year) FROM t_tereza_necasova_project_sql_primary_final
    UNION
    SELECT MAX(year) FROM t_tereza_necasova_project_sql_primary_final
)
ORDER BY
    prices.year,
    prices.food_category;


