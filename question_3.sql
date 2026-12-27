/* Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)? */

WITH prices AS (
	SELECT DISTINCT
		year,
		category_code,
		category_name,
		average_price
	FROM t_nikola_vorlova_project_sql_primary_final
),
price_growth AS (
	SELECT
		year,
		category_code,
		category_name,
		average_price,
		LAG(average_price) OVER (
			PARTITION BY category_code
			ORDER BY year
		) AS previous_price
	FROM prices
)
SELECT
	category_code,
	category_name,
	ROUND(AVG(((average_price - previous_price) / previous_price) * 100)::numeric, 2) AS avg_growth_pct
FROM price_growth
WHERE previous_price IS NOT NULL
GROUP BY
	category_code,
	category_name
ORDER BY avg_growth_pct
LIMIT 1;

/* Výsledek analýzy: 
Nejnižší průměrná meziroční procentuální změna ceny ve srovnání s ostatními sledovanými kategoriemi potravin, byla zaznamenána u cukru krystalového (-1.92 %).

Závěr:
Na základě provedené analýzy lze konstatovat, že cukr krystalový byl z hlediska průměrné meziroční procentuální změny cen nejpomaleji zdražující potravinou ve sledovaném období.
Tento výsledek však neznamená, že jeho cena rostla každoročně. V jednotlivých letech mohlo docházet také k poklesům cen, které ovlivnily výslednou průměrnou hodnotu.
Analýza tedy hodnotí průměrný cenový vývoj za celé sledované období, nikoliv nepřetržitý růst cen v každém jednotlivém roce. */