/* Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)? */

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
yearly_comparison AS (
	SELECT
		s.year,
		s.avg_salary,
		p.avg_price,
		100.0 * (
			s.avg_salary
			/ NULLIF(LAG(s.avg_salary) OVER (ORDER BY s.year), 0)
			- 1
		) AS salary_growth_pct,
		100.0 * (
			p.avg_price
			/ NULLIF(LAG(p.avg_price) OVER (ORDER BY p.year), 0)
			- 1
		) AS price_growth_pct
	FROM yearly_salaries s
	JOIN yearly_prices p
		ON s.year = p.year
)
SELECT
	year,
	ROUND(salary_growth_pct::numeric, 2) AS salary_growth_pct,
	ROUND(price_growth_pct::numeric, 2) AS price_growth_pct,
	ROUND(
		(price_growth_pct - salary_growth_pct)::numeric, 2
	) AS growth_difference
FROM yearly_comparison
WHERE price_growth_pct - salary_growth_pct > 10
ORDER BY year;

/* Pro zodpovězení této otázky byly porovnány meziroční procentuální změny průměrných mezd a cen potravin v jednotlivých letech dostupného období.
Nejprve byla pro každý rok vypočítána průměrná mzda napříč sledovanými odvětvími a průměrná cena sledovaných potravin.
Následně byly pomocí funkce LAG() vypočítány meziroční procentuální změny obou ukazatelů.
Pro každý rok byl poté stanoven rozdíl mezi procentuálním růstem cen potravin a procentuálním růstem mezd.
Za výrazně vyšší růst cen potravin byl považován rozdíl přesahující 10 procentních bodů.

Výsledek analýzy:
Na základě provedeného výpočtu nebyl ve sledovaném období nalezen žádný rok, ve kterém by meziroční růst průměrných cen potravin převýšil růst průměrných mezd o více než 10 procentních bodů.

Závěr:
Výsledky ukazují, že ve sledovaném období nedošlo k překročení stanovené hranice výrazně vyššího růstu cen potravin oproti mzdám.
To však neznamená, že ceny potravin rostly ve všech letech pomaleji než mzdy. V některých letech mohl být růst cen potravin vyšší, ale rozdíl nedosáhl stanovené hranice 10 procentních bodů.
Výsledek se zároveň vztahuje k průměrným hodnotám sledovaných potravin a odvětví. Vývoj cen jednotlivých potravin se mohl od celkového průměru lišit. */