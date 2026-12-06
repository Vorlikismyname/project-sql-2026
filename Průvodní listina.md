# Průvodní listina ke skriptům

# script_primary_table.sql

### 1. Zjisteni nejnizsiho a nejvyssiho roku z obou tabulek (czechia_payroll, czechia_price) a tim zjisteni srovnatelneho obdobi - roky 2006-2013.

### 2. Agregace cen z tabulky czechia_price.
- region_code je NULL, protoze bereme v potaz průměr za dané období ze vsech regionů
- srovnatelné období je 2006-2013

### 3. Vytvoření view z agregace cen.
- bude sloužit k vytvoření view výsledné tabulky

### 4. Agregace mezd z tabulky czechia_payroll.
- srovnatelné období je 2006-2013

### 5. Vytvoření view z agregace mezd.
- value_type_code je 5958, jelikož se jedná o data pro mzdu
- calculation_code je 200 (přepočtený), protože počítám na osoby s 100% úvazkem
- industry_branch_code je NULL, protoze nemohu přiřadit žádné odvětví
- bude sloužit k vytvoření view výsledné tabulky

### 6. Zobrazení HDP pro Českou republiku z tabulky economies.

### 7. Vytvoření view z HDP tabulky.
- srovnatelné období je 2006-2013
- bude sloužit k vytvoření view výsledné tabulky

### 8. Vytvoření view výsledné tabulky.
- view se bude aktualizovat, kdyz aktualizuji jednotlivé views

### 9. Vytvoření výsledné tabulky z view.

# script_secondary_table.sql

### 1. Vytvoření sekundární tabulky spojením tabulek countries a economies přes ukazatel 'country'.
- zobrazení pouze pro kontinent 'Europe' a srovnatelné období 2006-2013.

# question_1.sql
*Otázka: Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?*

### 1. Zobrazení odvětví, ve kterých mzdy někdy klesaly.

### 2. Příprava datasetu, který zobrazuje pouze jeden záznam průměrné mzdy pro každý rok.

### 3. Seřazení podle let, odvětví, zobrazení meziroční změny, ale stále chybí filtr u sloupečku 'trend' na Decrease.

### 4. Výsledný filtr sloupečku 'trend' na Decrease.


*Výsledek: Průměrné mzdy nerostly ve všech odvětvích v průběhu let. K meziročnímu poklesu došlo v odvětvích J (pro rok 2013), K (pro rok 2013), L (pro roky 2009 a 2013), M (pro roky 2010 a 2013), N (pro rok 2013), O (pro roky 2010 a 2011), P (pro rok 2010) a R (pro rok 2013).*

# question_2.sql
*Otázka: Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období?*

### 1. Vytvoření dotazu pomocí primary table s podmínkami.
- první srovnatelné období je ork 2006, poslední srovnatelné období je rok 2013
- category_code pro chléb je 111301 a pro mléko 114201 (z tabulky czechia_price_category)


*Výsledek: Za první srovnatelné období, rok 2006, bylo možné koupit si 1.312,7 kilogramů chleba a 1.465,94 litrů mléka.Za poslední srovnatelné období, rok 2013, bylo možné koupit si 1.147,65 kilogramů chleba a 1.371,82 litrů mléka.*

# question_3.sql
*Otázka: Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)?*

### 1. Vytvoření výběru, ze kterého budu získávat data.

### 2. Zjištění absolutního rozdílu mezi jednotlivými roky.

### 3. Získání meziročního nárůstu pro každý rok a kategorii, ale stále chybí informace o tom, která kategorie zdražovala v průměru nejpomaleji za celé období.

### 4. Finální zobrazení kategorie, která zdražovala meziročně nejpomaleji (= nejnižší průměr meziročního nárůstu).


*Výsledek: Rajská jablka červená kulatá zdražovala meziročně nejpomaleji.*

# question_4.sql
*Otázka: Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)?*

### 1. Spočítání průměrné mzdy za každý rok.

### 2. Spočítání průměrné ceny potravin za každý rok.

### 3. Vypočítání meziročního růstu pomocí funkce LAG().

### 4. Přídání podmínky k zobrazení, kde byl růst cen potravin vyšší než růst mezd.


*Výsledek: V žádném roce nebyl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %).*

# question_5.sql
*Otázka: Má výška HDP vliv na změny ve mzdách a cenách potravin? Neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem?*

### 1. Agregace ukazatelů po letech.

### 2. Spočítání meziročních nárůstů.
- zde ale není zobrazeno, jaký růst je v následujícím roce, proto to musíme ještě přídat

### 3. Přidání růstu následujícího roku.


*Výsledek: V datech lze pozorovat částečnou souvislost mezi růstem HDP a růstem mezd, avšak vztah není jednoznačný. V některých letech vyššího nárůstu HDP rostly výrazněji i mzdy a ceny potravin, nicméně v jiných letech mzdy a ceny rostly/snižovaly se v rozporu s trendem změny HDP. Lze pozorovat mírně více souvislosti růstu mezi HDP a růstem mezd.*
