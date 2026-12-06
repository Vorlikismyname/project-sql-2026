/* Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)? */

/* 1. Spočítání průměrné mzdy za každý rok. */

SELECT
    year,
    AVG(average_salary) AS avg_wage
FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
GROUP BY year;

/* 2. Spočítání průměrné ceny potravin za každý rok. */

SELECT
    year,
    AVG(average_price) AS avg_price
FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
GROUP BY year;

/* 3. Vypočítání meziročního růstu pomocí funkce LAG(). */

WITH yearly_data AS (
	SELECT
		year,
		AVG(DISTINCT tnvpspf.average_salary) AS avg_wage,
		AVG(tnvpspf.average_price) AS avg_price
	FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
	GROUP BY tnvpspf.year
)
SELECT
	year,
	ROUND(
    	(
        	(avg_wage - LAG(avg_wage) OVER (ORDER BY year))
			/ LAG(avg_wage) OVER (ORDER BY year)
			* 100
		)::NUMERIC,
		2
    ) AS wage_growth_pct,
    ROUND(
    	(
			(avg_price - LAG(avg_price) OVER (ORDER BY year))
			/ LAG(avg_price) OVER (ORDER BY year)
			* 100
		)::NUMERIC,
		2
	) AS price_growth_pct
FROM yearly_data
ORDER BY year;

/* 4. Přídání podmínky k zobrazení, kde byl růst cen potravin vyšší než růst mezd. */

WITH yearly_data AS (
    SELECT
        year,
        AVG(DISTINCT average_salary) AS avg_wage,
        AVG(average_price) AS avg_price
    FROM t_nikola_vorlova_project_sql_primary_final
    GROUP BY year
),
growth AS (
    SELECT
        year,
        ROUND(
            (
                (avg_wage - LAG(avg_wage) OVER (ORDER BY year))
                / LAG(avg_wage) OVER (ORDER BY year)
                * 100
            )::numeric,
            2
        ) AS wage_growth_pct,
        ROUND(
            (
 				(avg_price - LAG(avg_price) OVER (ORDER BY year))
                / LAG(avg_price) OVER (ORDER BY year)
                * 100
            )::numeric,
            2
        ) AS price_growth_pct
    FROM yearly_data
)
SELECT
    year,
    wage_growth_pct,
    price_growth_pct,
    ROUND(
        (price_growth_pct - wage_growth_pct)::numeric,
        2
    ) AS difference_pct
FROM growth
WHERE price_growth_pct - wage_growth_pct > 10
ORDER BY year;

/* Výsledkem je, že v žádném roce nebyl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %). */