/* Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají? */

WITH wages AS (
	SELECT DISTINCT
		year,
		branch,
		branch_name,
		average_salary
	FROM t_nikola_vorlova_project_sql_primary_final
),
salary_trend AS (
	SELECT
		year,
		branch,
		branch_name,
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

/* Z analýzy meziročních změn průměrných mezd vyplývá, že mzdy v průběhu sledovaného období nerostly ve všech odvětvích nepřetržitě. V některých letech docházelo také k jejich poklesu.

Meziroční pokles průměrných mezd byl zaznamenán celkem v 8 různých odvětvích:

- Informační a komunikační činnosti: 2013
- Peněžnictví a pojišťovnictví: 2013
- Činnosti v oblasti nemovitostí: 2009 a 2013
- Profesní, vědecké a technické činnosti: 2010 a 2013
- Administrativní a podpůrné činnosti: 2013
- Veřejná správa a obrana; povinné sociální zabezpečení: 2010 a 2011
- Vzdělávání: 2010
- Kulturní, zábavní a rekreační činnosti: 2013

Nejvýraznější výskyt meziročních poklesů byl zaznamenán v roce 2013, kdy mzdy klesly v 6 odvětvích. Dalším rokem s častějším výskytem poklesů byl rok 2010, kdy se mzdy snížily ve 3 odvětvích.

V některých odvětvích se pokles objevil opakovaně. Jednalo se například o činnosti v oblasti nemovitostí nebo profesní, vědecké a technické činnosti.
V odvětví veřejné správy a obrany došlo dokonce k poklesu ve dvou po sobě jdoucích letech, konkrétně v letech 2010 a 2011.

Závěr:

Výsledky ukazují, že vývoj průměrných mezd nebyl ve všech odvětvích rovnoměrný. Přestože se v některých letech mzdy zvyšovaly, v řadě odvětví docházelo také k meziročním poklesům.
Zvláště rok 2013 se vyznačoval vyšším počtem odvětví s poklesem průměrné mzdy. To naznačuje, že vývoj mezd mohl být ovlivněn také jinými ekonomickými podmínkami,
nejen pouze situací v jednotlivých odvětvích.

Na základě analýzy tedy nelze tvrdit, že mzdy rostly nepřetržitě ve všech odvětvích. Jejich vývoj se mezi jednotlivými odvětvími i roky lišil. */