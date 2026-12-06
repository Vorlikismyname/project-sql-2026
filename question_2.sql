/* Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období v dostupných datech cen a mezd? */

/* 1. Vytvoření dotazu pomocí primary table s podmínkami. */

SELECT
	YEAR,
	category_code,
	category_name,
	avg(average_salary) AS avg_salary_all_branches,
	avg(average_price) AS avg_price,
	round(avg(average_salary) / (average_price)::numeric, 2) AS amount_can_buy
FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
WHERE
	YEAR IN (2006, 2013)
	AND category_code IN (111301, 114201)
GROUP BY
	tnvpspf.YEAR,
	tnvpspf.category_code,
	tnvpspf.category_name,
	tnvpspf.average_price
ORDER BY
	tnvpspf.YEAR,
	tnvpspf.category_code;

/* Za první srovnatelné období, rok 2006, bylo možné koupit si 1.312,7 kilogramů chleba a 1.465,94 litrů mléka.
* Za poslední srovnatelné období, rok 2013, bylo možné koupit si 1.147,65 kilogramů chleba a 1.371,82 litrů mléka. */