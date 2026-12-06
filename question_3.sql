/* Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)? */

/* 1. Vytvoření výběru, ze kterého budu získávat data. */

SELECT
	YEAR,
	category_code,
	average_price
FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
GROUP BY
	YEAR,
	category_code,
	average_price
ORDER BY
	category_code,
	year;

/* 2. Zjištění absolutního rozdílu mezi jednotlivými roky. */

WITH prices AS (
	SELECT
		YEAR,
		category_code,
		average_price
	FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
	GROUP BY
		YEAR,
		category_code,
		average_price
)
SELECT
	YEAR,
	category_code,
	average_price,
	lag(average_price) OVER (
		PARTITION BY category_code
		ORDER BY YEAR
	) AS previous_price,
	(average_price) - (
	lag(average_price) OVER (
		PARTITION BY category_code
		ORDER BY YEAR
	)
) AS difference
FROM prices
ORDER BY category_code;

/* 3. Získání meziročního nárůstu pro každý rok a kategorii, ale stále chybí informace o tom, která kategorie zdražovala v průměru nejpomaleji za celé období.*/

WITH prices AS (
    SELECT DISTINCT
        year,
        category_code,
        average_price
    FROM t_nikola_vorlova_project_sql_primary_final
),
price_growth AS (
    SELECT
        year,
        category_code,
        average_price,
        LAG(average_price) OVER (
            PARTITION BY category_code
            ORDER BY year
        ) AS previous_price
    FROM prices
)
SELECT
    year,
    category_code,
    average_price,
    previous_price,
    ROUND(
        (
            (average_price - previous_price)
            / previous_price
        )::numeric * 100,
        2
    ) AS growth_pct
FROM price_growth
WHERE previous_price IS NOT NULL
ORDER BY category_code, year;

/* 4. Finální zobrazení kategorie, která zdražovala meziročně nejpomaleji (= nejnižší průměr meziročního nárůstu). */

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

/* Rajská jablka červená kulatá zdražovala meziročně nejpomaleji. */