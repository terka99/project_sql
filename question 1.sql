-- otazka 1, vypis rustu, poklesu

WITH wages_only AS (
    SELECT DISTINCT
        year,
        industry_branch,
        average_wage
    FROM t_tereza_necasova_project_sql_primary_final
),
wage_comparison AS (
    SELECT
        year,
        industry_branch,
        average_wage,
        LAG(average_wage) OVER (
            PARTITION BY industry_branch
            ORDER BY year
        ) AS previous_year_wage
    FROM wages_only
)
SELECT
    year,
    industry_branch,
    average_wage,
    previous_year_wage,
    ROUND((average_wage - previous_year_wage)::numeric, 2) AS difference,
    CASE
        WHEN previous_year_wage IS NULL THEN 'prvni sledovany rok'
        WHEN average_wage > previous_year_wage THEN 'rust'
        WHEN average_wage < previous_year_wage THEN 'pokles'
        ELSE 'beze zmeny'
    END AS trend
FROM wage_comparison
ORDER BY
    industry_branch,
    year;

-- vypis jen pro pokles
   
WITH wages_only AS (
    SELECT DISTINCT
        year,
        industry_branch,
        average_wage
    FROM t_tereza_necasova_project_sql_primary_final
),
wage_comparison AS (
    SELECT
        year,
        industry_branch,
        average_wage,
        LAG(average_wage) OVER (
            PARTITION BY industry_branch
            ORDER BY year
        ) AS previous_year_wage
    FROM wages_only
)
SELECT
    year,
    industry_branch,
    previous_year_wage,
    average_wage,
    ROUND((average_wage - previous_year_wage)::numeric, 2) AS difference,
    'pokles' AS trend
FROM wage_comparison
WHERE previous_year_wage IS NOT NULL
  AND average_wage < previous_year_wage
ORDER BY
    industry_branch,
    year;


