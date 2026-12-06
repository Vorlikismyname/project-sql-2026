/* 1. Zjisteni nejnizsiho a nejvyssiho roku z obou tabulek (czechia_payroll, czechia_price) a tim zjisteni srovnatelneho obdobi - roky 2006-2013. */

SELECT MIN(payroll_year), MAX(payroll_year)
FROM czechia_payroll;

SELECT
	MIN(date_part('YEAR', date_from)) AS min_year,
	MAX(date_part('year', date_from)) AS max_year
FROM czechia_price;

/* 2. Agregace cen z tabulky czechia_price. */

SELECT
    date_part('year', cp.date_from) AS year_of_entry,
    category_code,
    AVG(value) AS average_price
FROM czechia_price cp
WHERE
	date_part('year', cp.date_from) between 2006 AND 2013
	AND region_code IS NULL
GROUP BY
    date_part('year', cp.date_from),
    category_code;

/* 3. Vytvoření view z agregace cen. */

CREATE OR REPLACE VIEW v_price AS
SELECT
    date_part('year', cp.date_from) AS year_of_entry,
    category_code,
    AVG(value) AS average_price,
    cpc.name AS category_name
FROM czechia_price cp
JOIN czechia_price_category cpc
	ON cp.category_code = cpc.code
WHERE
	date_part('year', cp.date_from) between 2006 AND 2013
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
WHERE payroll_year BETWEEN 2006 AND 2013 -- dat Between 2006 and 2013 pro cely range
GROUP BY
    payroll_year,
    industry_branch_code;

/* 5. Vytvoření view z agregace mezd. */

CREATE OR replace VIEW v_salary AS
SELECT
    payroll_year AS year,
    industry_branch_code AS branch,
    AVG(value) AS average_salary
FROM czechia_payroll cpay
WHERE
	value_type_code = 5958
	AND payroll_year BETWEEN 2006 AND 2013
	AND calculation_code = 200
	AND industry_branch_code IS NOT NULL
GROUP BY
    payroll_year,
    industry_branch_code;

/* 6. Zobrazení HDP pro Českou republiku z tabulky economies. */

SELECT
    year,
    country,
    GDP
FROM economies
WHERE country = 'Czech Republic';

/* 7. Vytvoření view z HDP tabulky. */

CREATE OR REPLACE VIEW v_hdp AS
SELECT
    year,
    GDP
FROM economies e
WHERE
	country = 'Czech Republic'
	AND YEAR BETWEEN 2006 AND 2013;

/* 8. Vytvoření view výsledné tabulky. */

CREATE OR REPLACE VIEW v_nikola_vorlova_project_sql_primary_final AS
SELECT
	s.YEAR,
	s.branch,
	s.average_salary,
	p.category_code,
	p.average_price,
	h.gdp,
	p.category_name
FROM v_salary s
JOIN v_price p
	ON s.YEAR = p.year_of_entry
JOIN v_hdp h
	ON s.YEAR = h.YEAR;

/* 9. Vytvoření výsledné tabulky z view. */

CREATE TABLE t_nikola_vorlova_project_sql_primary_final AS
SELECT * FROM v_nikola_vorlova_project_sql_primary_final;
