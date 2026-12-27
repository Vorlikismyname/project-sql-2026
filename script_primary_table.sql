/* 1. Zjištění nejnižšího a nejvyššího roku z obou tabulek (czechia_payroll, czechia_price) a tím zjištění srovnatelného období - roky 2006-2018. */

SELECT MIN(payroll_year), MAX(payroll_year)
FROM czechia_payroll;

SELECT
	MIN(date_part('year', date_from)) AS min_year,
	MAX(date_part('year', date_from)) AS max_year
FROM czechia_price;

/* 2. Agregace cen z tabulky czechia_price. */

SELECT
    date_part('year', cp.date_from) AS year_of_entry,
    category_code,
    AVG(value) AS average_price
FROM czechia_price cp
WHERE
	date_part('year', cp.date_from) BETWEEN 2006 AND 2018
	AND region_code IS NULL
GROUP BY
    date_part('year', cp.date_from),
    category_code;

/* 3. Vytvoření view z agregace cen. */

CREATE OR REPLACE VIEW v_nikola_vorlova_price AS
SELECT
    date_part('year', cp.date_from) AS year_of_entry,
    category_code,
    AVG(value) AS average_price,
    cpc.name AS category_name
FROM czechia_price cp
JOIN czechia_price_category cpc
	ON cp.category_code = cpc.code
WHERE
	date_part('year', cp.date_from) BETWEEN 2006 AND 2018
	AND region_code IS NULL
GROUP BY
    date_part('year', cp.date_from),
    category_code,
	cpc.name;

/* 4. Agregace mezd z tabulky czechia_payroll. */

SELECT
    payroll_year AS year,
    industry_branch_code,
    AVG(value) AS average_salary
FROM czechia_payroll cp
WHERE payroll_year BETWEEN 2006 AND 2018
GROUP BY
    payroll_year,
    industry_branch_code;

/* 5. Vytvoření view z agregace mezd. */

CREATE OR REPLACE VIEW v_nikola_vorlova_salary AS
SELECT
    payroll_year AS year,
    industry_branch_code AS branch,
    AVG(value) AS average_salary,
    cpib.name AS branch_name
FROM czechia_payroll cpay
JOIN czechia_payroll_industry_branch cpib
	ON cpay.industry_branch_code = cpib.code
WHERE
	value_type_code = 5958
	AND payroll_year BETWEEN 2006 AND 2018
	AND calculation_code = 200
	AND industry_branch_code IS NOT NULL
GROUP BY
    payroll_year,
    industry_branch_code,
	cpib.name;

/* 6. Zobrazení HDP pro Českou republiku z tabulky economies. */

SELECT
    year,
    country,
    gdp
FROM economies
WHERE country = 'Czech Republic';

/* 7. Vytvoření view z HDP tabulky. */

CREATE OR REPLACE VIEW v_nikola_vorlova_hdp AS
SELECT
    year,
    gdp
FROM economies e
WHERE
	country = 'Czech Republic'
	AND year BETWEEN 2006 AND 2018;

/* 8. Vytvoření view výsledné tabulky. */

CREATE OR REPLACE VIEW v_nikola_vorlova_project_sql_primary_final AS
SELECT
	s.year,
	s.branch,
	s.average_salary,
	p.category_code,
	p.average_price,
	h.gdp,
	p.category_name,
	s.branch_name
FROM v_nikola_vorlova_salary s
JOIN v_nikola_vorlova_price p
	ON s.year = p.year_of_entry
JOIN v_nikola_vorlova_hdp h
	ON s.year = h.year;

/* 9. Vytvoření výsledné tabulky z view. */

CREATE TABLE t_nikola_vorlova_project_sql_primary_final AS
SELECT * FROM v_nikola_vorlova_project_sql_primary_final;
