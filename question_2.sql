/* Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období v dostupných datech cen a mezd? */

SELECT
	year,
	category_code,
	category_name,
	AVG(average_salary) AS avg_salary_all_branches,
	AVG(average_price) AS avg_price,
	ROUND(AVG(average_salary) / (average_price)::numeric, 2) AS amount_can_buy
FROM t_nikola_vorlova_project_sql_primary_final tnvpspf
WHERE
	year IN (2006, 2018)
	AND category_code IN (111301, 114201)
GROUP BY
	tnvpspf.year,
	tnvpspf.category_code,
	tnvpspf.category_name,
	tnvpspf.average_price
ORDER BY
	tnvpspf.year,
	tnvpspf.category_code;

/* Pro porovnání kupní síly průměrné mzdy byly vybrány roky 2006 a 2018, které představují první a poslední srovnatelné období v dostupných datech.
Výpočet vychází z průměrné mzdy napříč sledovanými odvětvími a průměrných cen chleba a mléka. Vydělením průměrné mzdy cenou příslušné potraviny bylo zjištěno,
jaké množství dané potraviny by bylo možné za jednu průměrnou měsíční mzdu zakoupit.

Výsledky analýzy:

V roce 2006 bylo možné za průměrnou mzdu zakoupit:
- 1 312,70 kg chleba
- 1 465,94 litrů mléka

V roce 2018 bylo možné za průměrnou mzdu zakoupit:
- 1 365,25 kg chleba
- 1 669,67 litrů mléka

Porovnání obou období:

Mezi lety 2006 a 2018 se množství chleba, které bylo možné zakoupit za průměrnou mzdu, zvýšilo o 52,55 kg, což představuje nárůst přibližně o 4 %.
U mléka byl nárůst výraznější. Za průměrnou mzdu bylo v roce 2018 možné zakoupit o 203,73 litrů více než v roce 2006, tedy přibližně o 13,90 %.

Závěr:

Z výsledků vyplývá, že kupní síla průměrné mzdy se ve vztahu k oběma sledovaným potravinám mezi lety 2006 a 2018 zvýšila.
Výraznější zlepšení cenové dostupnosti bylo zaznamenáno u mléka, zatímco u chleba byl nárůst kupní síly mírnější.
Je však důležité zdůraznit, že analýza porovnává pouze dvě vybraná období a dvě konkrétní potraviny.
Výsledky proto nelze automaticky vztahovat na celkovou kupní sílu obyvatelstva ani na vývoj cen všech potravin. */