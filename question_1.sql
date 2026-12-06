/* Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají? */

/* 1. Zobrazení odvětví, ve kterých mzdy někdy klesaly.*/

WITH salary_trend AS (
    SELECT
        year,
        branch,
        average_salary,
        LAG(average_salary) OVER (
            PARTITION BY branch
            ORDER BY year
        ) AS previous_salary
    FROM t_nikola_vorlova_project_sql_primary_final
)
SELECT DISTINCT
    branch
FROM salary_trend
WHERE average_salary < previous_salary;

/* 2. Příprava datasetu, který zobrazuje pouze jeden záznam průměrné mzdy pro každý rok.*/

SELECT DISTINCT
	year,
	branch,
	average_salary
FROM t_nikola_vorlova_project_sql_primary_final
ORDER BY YEAR;

/* 3. Seřazení podle let, odvětví, zobrazení meziroční změny, ale stále chybí filtr u sloupečku 'trend' na Decrease. */

WITH wages AS (
	SELECT DISTINCT
		year,
		branch,
		average_salary
	FROM t_nikola_vorlova_project_sql_primary_final
)
SELECT
	year,
	branch,
	average_salary,
	LAG(average_salary) OVER (
		PARTITION BY branch
		ORDER BY year
	) AS previous_salary,
	CASE
		WHEN average_salary > 
			LAG(average_salary) OVER (
			PARTITION BY branch
			ORDER BY year
			)
		THEN 'Growth'
		WHEN average_salary < 
			LAG(average_salary) OVER (
			PARTITION BY branch
			ORDER BY year
			)
		THEN 'Decrease'
		ELSE 'Without change'
	END AS trend
FROM wages
ORDER BY branch, year;

/* 4. Výsledný filtr sloupečku 'trend' na Decrease. */

WITH wages AS (
	SELECT DISTINCT
		year,
		branch,
		average_salary
	FROM t_nikola_vorlova_project_sql_primary_final
),
salary_trend AS (
	SELECT
		year,
		branch,
		average_salary,
		LAG(average_salary) OVER (
			PARTITION BY branch
			ORDER BY year
		) AS previous_salary,
		CASE
			WHEN average_salary > 
				LAG(average_salary) OVER (
				PARTITION BY branch
				ORDER BY year
				)
			THEN 'Growth'
			WHEN average_salary < 
				LAG(average_salary) OVER (
				PARTITION BY branch
				ORDER BY year
				)
			THEN 'Decrease'
			ELSE 'Without change'
		END AS trend
	FROM wages
)
SELECT *
FROM salary_trend
WHERE trend IN ('Decrease')
ORDER BY branch, year;

/* Výsledek: Průměrné mzdy nerostly ve všech odvětvích v průběhu let. K meziročnímu poklesu došlo v odvětvích J (pro rok 2013), K (pro rok 2013), L (pro roky 2009 a 2013),
* M (pro roky 2010 a 2013), N (pro rok 2013), O (pro roky 2010 a 2011), P (pro rok 2010) a R (pro rok 2013).