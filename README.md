# SQL Projekt - Analýza mezd, cen potravin a HDP v ČR

## Autor
Nikola Vorlová

## Popis projektu
Cílem projektu je analyzovat vývoj mezd, cen potravin a HDP v České republice v letech 2006–2013 a odpovědět na zadané výzkumné otázky.

## Použité tabulky
### Primární zdroje
- czechia_payroll
- czechia_payroll_calculation
- czechia_payroll_industry_branch
- czechia_payroll_unit
- czechia_payroll_value_type
- czechia_price
- czechia_price_category

### Sekundární zdroje
- countries
- economies

## Výstupní tabulky
### t_nikola_vorlova_project_sql_primary_final

Obsahuje:
- rok (year)
- odvětví (branch)
- průměrnou mzdu (average_salary)
- kategorii potraviny (category_code)
- průměrnou cenu (average_price)
- HDP (gdp)
- název kategorie potraviny (category_name)

### t_nikola_vorlova_project_sql_secondary_final

Obsahuje:
- stát (country)
- rok (year)
- HDP (gdp)
- GINI koeficient (gini)
- populaci (population)

## Výzkumné otázky
1. Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?
2. Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období v dostupných datech cen a mezd?
3. Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)?
4. Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)?
5. Má výška HDP vliv na změny ve mzdách a cenách potravin? Neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem?

## Struktura repozitáře

- README.md
- script_primary_table.sql
- script_secondary_table.sql
- question_1.sql
- question_2.sql
- question_3.sql
- question_4.sql
- question_5.sql