/* Má výška HDP vliv na změny ve mzdách a cenách potravin? Neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem? */

/* 1. Agregace ukazatelů po letech. */

WITH yearly_data AS (
    SELECT
        year,
        AVG(DISTINCT average_salary) AS avg_wage,
        AVG(average_price) AS avg_price,
        AVG(DISTINCT gdp) AS avg_gdp
    FROM t_nikola_vorlova_project_sql_primary_final
    GROUP BY year
)

/* 2. Spočítání meziročních nárůstů. */

WITH yearly_data AS (
	SELECT
		year,
		AVG(DISTINCT average_salary) AS avg_wage,
		AVG(average_price) AS avg_price,
		AVG(DISTINCT gdp) AS avg_gdp
	FROM t_nikola_vorlova_project_sql_primary_final
	GROUP BY year
)
SELECT
	year,
	ROUND(
		(
			(avg_gdp - LAG(avg_gdp) OVER (ORDER BY year))
			/ LAG(avg_gdp) OVER (ORDER BY year)
			* 100
        )::numeric,
        2
	) AS gdp_growth_pct,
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
	) AS price_growth_pct,
FROM yearly_data
ORDER BY year;

/* 3. Přidání růstu následujícího roku. */

WITH yearly_data AS (
	SELECT
		year,
		AVG(DISTINCT average_salary) AS avg_wage,
		AVG(average_price) AS avg_price,
		AVG(DISTINCT gdp) AS avg_gdp
	FROM t_nikola_vorlova_project_sql_primary_final
	GROUP BY year
),
growth AS (
	SELECT
		year,
		ROUND(
			(
				((avg_gdp - LAG(avg_gdp) OVER (ORDER BY year))
				/ LAG(avg_gdp) OVER (ORDER BY year)) * 100
			)::numeric,
			2
		) AS gdp_growth_pct,
		ROUND(
			(
				((avg_wage - LAG(avg_wage) OVER (ORDER BY year))
				/ LAG(avg_wage) OVER (ORDER BY year)) * 100
			)::numeric,
			2
		) AS wage_growth_pct,
		ROUND(
			(
				((avg_price - LAG(avg_price) OVER (ORDER BY year))
				/ LAG(avg_price) OVER (ORDER BY year)) * 100
			)::numeric,
			2
		) AS price_growth_pct
	FROM yearly_data
)
SELECT
	year,
	gdp_growth_pct,
	wage_growth_pct,
	price_growth_pct,
	LEAD(wage_growth_pct)
		OVER (ORDER BY year) AS next_year_wage_growth,
	LEAD(price_growth_pct)
		OVER (ORDER BY year) AS next_year_price_growth
FROM growth
ORDER BY year;

-- V datech lze pozorovat částečnou souvislost mezi růstem HDP a růstem mezd, avšak vztah není jednoznačný.
-- V některých letech vyššího nárůstu HDP rostly výrazněji i mzdy a ceny potravin, nicméně v jiných letech mzdy a ceny rostly/snižovaly se v rozporu s trendem změny HDP.
-- Lze pozorovat mírně více souvislosti růstu mezi HDP a růstem mezd.