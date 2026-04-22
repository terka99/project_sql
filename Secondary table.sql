CREATE TABLE public.t_tereza_necasova_project_sql_secondary_final AS
SELECT
    c.country,
    e.year,
    e.gdp
FROM economies e
JOIN countries c
    ON e.country = c.country
WHERE c.country IN ('Czech Republic', 'Czechia');



