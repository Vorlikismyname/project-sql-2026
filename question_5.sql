/* Má výška HDP vliv na změny ve mzdách a cenách potravin? Neboli, pokud HDP vzroste výrazněji v jednom roce,
 * projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem? */

WITH salary_data AS (
	SELECT DISTINCT
		year,
		branch,
		average_salary
	FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
),
yearly_salaries AS (
	SELECT
		year,
		AVG(average_salary) AS avg_salary
	FROM salary_data
	GROUP BY year
),
price_data AS (
	SELECT DISTINCT
		year,
		category_code,
		average_price
	FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
),
yearly_prices AS (
	SELECT
		year,
		AVG(average_price) AS avg_price
	FROM price_data
	GROUP BY year
),
gdp_data AS (
	SELECT DISTINCT
		year,
		gdp
	FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
),
yearly_gdp AS (
	SELECT
		year,
		AVG(gdp) AS avg_gdp
	FROM gdp_data
	GROUP BY year
),
growth AS (
	SELECT
		s.year,
		ROUND(
			(
				(g.avg_gdp - LAG(g.avg_gdp) OVER (ORDER BY s.year))
				/ NULLIF(LAG(g.avg_gdp) OVER (ORDER BY s.year), 0) * 100
			)::numeric,
			2
		) AS gdp_growth_pct,
		ROUND(
			(
				(s.avg_salary - LAG(s.avg_salary) OVER (ORDER BY s.year))
				/ NULLIF(LAG(s.avg_salary) OVER (ORDER BY s.year), 0) * 100
			)::numeric,
			2
		) AS salary_growth_pct,
		ROUND(
			(
				(p.avg_price - LAG(p.avg_price) OVER (ORDER BY s.year))
				/ NULLIF(LAG(p.avg_price) OVER (ORDER BY s.year), 0) * 100
			)::numeric,
			2
		) AS price_growth_pct
	FROM yearly_salaries s
	JOIN yearly_prices p
		ON s.year = p.year
	JOIN yearly_gdp g
		ON s.year = g.year
), growth_comparison AS (
    SELECT
        year,
        gdp_growth_pct,
        salary_growth_pct,
        LEAD(salary_growth_pct)
            OVER (ORDER BY year) AS next_year_salary_growth,
        price_growth_pct,
        LEAD(price_growth_pct)
            OVER (ORDER BY year) AS next_year_price_growth
    FROM growth
),
correlations AS (
    SELECT
        ROUND(
            CORR(gdp_growth_pct, salary_growth_pct)::numeric, 3
        ) AS gdp_salary_corr,
        ROUND(
            CORR(gdp_growth_pct, price_growth_pct)::numeric, 3
        ) AS gdp_price_corr,
        ROUND(
            CORR(gdp_growth_pct, next_year_salary_growth)::numeric, 3
        ) AS gdp_next_salary_corr,
        ROUND(
            CORR(gdp_growth_pct, next_year_price_growth)::numeric, 3
        ) AS gdp_next_price_corr
    FROM growth_comparison
)
SELECT
    gc.*,
    c.*
FROM growth_comparison gc
CROSS JOIN correlations c
ORDER BY gc.year;

/* Pro vyhodnocení vztahu mezi růstem HDP, mezd a cen potravin byly vypočítány meziroční procentuální změny jednotlivých ukazatelů.
Následně byla pomocí korelačního koeficientu analyzována jejich vzájemná souvislost ve stejném roce a s posunem o jeden rok.

Z výsledků vyplývá:
- Mezi růstem HDP a růstem mezd ve stejném roce byla zjištěna středně silná pozitivní korelace (0,443).
- Mezi růstem HDP a růstem cen potravin ve stejném roce byla zjištěna středně silná pozitivní korelace (0,487).
- Nejsilnější pozitivní korelace byla zjištěna mezi růstem HDP a růstem mezd v následujícím roce (0,678).
- Mezi růstem HDP a růstem cen potravin v následujícím roce nebyla zjištěna významnější lineární korelace (-0,030).

Závěr:
Výsledky naznačují, že růst HDP souvisí především s růstem mezd, přičemž silnější vztah se projevuje s ročním zpožděním.
U cen potravin byla pozorována pozitivní souvislost s růstem HDP ve stejném roce, avšak v následujícím roce se tato souvislost prakticky neprojevila.
Je však nutné zdůraznit, že korelace neprokazuje příčinnou souvislost. Z výsledků proto nelze jednoznačně tvrdit, že růst HDP přímo způsobuje růst mezd nebo cen potravin. */
