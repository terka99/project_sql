CREATE TABLE public.t_tereza_necasova_project_sql_primary_final AS
WITH payroll AS (
    SELECT
        cp.payroll_year AS year,
        cpib.name AS industry_branch,
        ROUND(AVG(cp.value)::numeric, 2) AS average_wage
    FROM czechia_payroll cp
    JOIN czechia_payroll_industry_branch cpib
        ON cp.industry_branch_code = cpib.code
    WHERE cp.value_type_code = 5958
      AND cp.calculation_code = 200
      AND cp.industry_branch_code IS NOT NULL
    GROUP BY
        cp.payroll_year,
        cpib.name
),
prices AS (
    SELECT
        EXTRACT(YEAR FROM cpr.date_from)::int AS year,
        cpc.code AS category_code,
        cpc.name AS food_category,
        cpc.price_value,
        cpc.price_unit,
        ROUND(AVG(cpr.value)::numeric, 2) AS average_price
    FROM czechia_price cpr
    JOIN czechia_price_category cpc
        ON cpr.category_code = cpc.code
    WHERE cpr.region_code IS NULL
    GROUP BY
        EXTRACT(YEAR FROM cpr.date_from),
        cpc.code,
        cpc.name,
        cpc.price_value,
        cpc.price_unit
),
common_years AS (
    SELECT year FROM payroll
    INTERSECT
    SELECT year FROM prices
)
SELECT
    p.year,
    p.industry_branch,
    p.average_wage,
    pr.category_code,
    pr.food_category,
    pr.price_value,
    pr.price_unit,
    pr.average_price
FROM payroll p
JOIN prices pr
    ON p.year = pr.year
JOIN common_years cy
    ON p.year = cy.year
ORDER BY
    p.year,
    p.industry_branch,
    pr.food_category;
