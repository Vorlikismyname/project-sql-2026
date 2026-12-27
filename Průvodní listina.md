# Průvodní listina ke skriptům

# script_primary_table.sql
### Postup:
1. Zjištění nejnižsího a nejvyššího roku z obou tabulek (czechia_payroll, czechia_price) a tím zjištění srovnatelného období - roky 2006-2018.

2. Agregace cen z tabulky czechia_price.
    - region_code je NULL, protože bereme v potaz průměr za dané období ze všech regionů
    - srovnatelné období je 2006-2018

3. Vytvoření view z agregace cen.
    - bude sloužit k vytvoření view výsledné tabulky

4. Agregace mezd z tabulky czechia_payroll.
    - srovnatelné období je 2006-2018

5. Vytvoření view z agregace mezd.
    - value_type_code je 5958, jelikož se jedná o data pro mzdu
    - calculation_code je 200 (přepočtený), protože počítáme na osoby s 100% úvazkem
    - industry_branch_code je NULL, protože není možno přiřadit žádné odvětví
    - bude sloužit k vytvoření view výsledné tabulky

6. Zobrazení HDP pro Českou republiku z tabulky economies.

7. Vytvoření view z HDP tabulky.
    - srovnatelné období je 2006-2018
    - bude sloužit k vytvoření view výsledné tabulky

8. Vytvoření view výsledné tabulky.
    - view se bude aktualizovat, když se aktualizují jednotlivé views

9. Vytvoření výsledné tabulky z view.

# script_secondary_table.sql
### Postup:
1. Vytvoření sekundární tabulky spojením tabulek countries a economies přes ukazatel 'country'.
    - zobrazení pouze pro kontinent 'Europe' a srovnatelné období 2006-2018.

# question_1.sql
### Otázka:
Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?

### Postup:
- Pomocí CTE wages výběr údajů o jednotlivých letech, odvětvích a průměrných mzdách. 

- Příprava datasetu, který zobrazuje pouze jeden záznam průměrné mzdy pro každý rok pomocí DISTINCT.

- Pomocí CTE salary_trend získání hodnoty průměrné mzdy z předchozího dostupného roku pro každé odvětví zvlášť.

- Podmínka CASE pro zobrazení růstu, poklesu nebo žádné změny.

- Závěrečná podmínka ve sloupečku 'trend' filtruje pouze záznamy s poklesem.

### Výsledek:
Z analýzy meziročních změn průměrných mezd vyplývá, že mzdy v průběhu sledovaného období nerostly ve všech odvětvích nepřetržitě. V některých letech docházelo také k jejich poklesu.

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

Na základě analýzy tedy nelze tvrdit, že mzdy rostly nepřetržitě ve všech odvětvích. Jejich vývoj se mezi jednotlivými odvětvími i roky lišil.

# question_2.sql
### Otázka:
Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období?

### Postup:
- Vytvoření dotazu pomocí primary table s podmínkami.
    - první srovnatelné období je rok 2006, poslední srovnatelné období je rok 2018
    - category_code pro chléb je 111301 a pro mléko 114201 (z tabulky czechia_price_category)

### Výsledek:
Pro porovnání kupní síly průměrné mzdy byly vybrány roky 2006 a 2018, které představují první a poslední srovnatelné období v dostupných datech.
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
Výsledky proto nelze automaticky vztahovat na celkovou kupní sílu obyvatelstva ani na vývoj cen všech potravin.

# question_3.sql
### Otázka:
Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)?

### Postup:
- Pomocí CTE prices výběr údajů o jednotlivých letech, kategoriích potravin a jejich průměrných cenách. Pomocí DISTINCT odstranění duplicitních záznamů.

- Pomocí CTE price_growth získání ceny potravin z předchozího roku, porovnání cen pouze v rámci stejné kategorie potravin a seřazení podle roků.

- Výpočet procentuální změny ceny oproti předchozímu období a výpočet průměru procentuálních změn pro každou kategorii potravin.

- Vyloučení záznamů, u kterých nebyla dostupná cena z předchozího období.

- Seřazení podle průměrné procentuální změny ceny a omezení výběru na kategorii s nejnižší hodnotou.

### Výsledek:
Výsledek analýzy:
Nejnižší průměrná meziroční procentuální změna ceny ve srovnání s ostatními sledovanými kategoriemi potravin, byla zaznamenána u cukru krystalového (-1.92 %).

Závěr:
Na základě provedené analýzy lze konstatovat, že cukr krystalový byl z hlediska průměrné meziroční procentuální změny cen nejpomaleji zdražující potravinou ve sledovaném období.
Tento výsledek však neznamená, že jeho cena rostla každoročně. V jednotlivých letech mohlo docházet také k poklesům cen, které ovlivnily výslednou průměrnou hodnotu.
Analýza tedy hodnotí průměrný cenový vývoj za celé sledované období, nikoliv nepřetržitý růst cen v každém jednotlivém roce.

# question_4.sql
### Otázka:
Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)?

### Postup:
- Pomocí CTE salary_data a price_data příprava údajů o průměrných mzdách v jednotlivých odvětvích a průměrných cenách kategorií potravin. Pomocí DISTINCT odstranění případných duplicit.

- Pomocí CTE yearly_salaries a yearly_prices výpočet průměrné mzdy a průměrné ceny potravin za každý rok zvlášť.

- Pomocí CTE yearly_comparison propojení na základě shodného roku.

- Vypočítání meziročního růstu pomocí funkce LAG(). Pomocí funkce NULLIF() odstranění dělení nulou.

- Výpočet rozdílu mezi procentuálním růstem cen potravin a mezd.

- Přídání podmínky k zobrazení, kde byl růst cen potravin vyšší než růst mezd o více než 10 procentních bodů.

### Výsledek:
Výsledek analýzy:
Na základě provedeného výpočtu nebyl ve sledovaném období nalezen žádný rok, ve kterém by meziroční růst průměrných cen potravin převýšil růst průměrných mezd o více než 10 procentních bodů.

Závěr:
Výsledky ukazují, že ve sledovaném období nedošlo k překročení stanovené hranice výrazně vyššího růstu cen potravin oproti mzdám.
To však neznamená, že ceny potravin rostly ve všech letech pomaleji než mzdy. V některých letech mohl být růst cen potravin vyšší, ale rozdíl nedosáhl stanovené hranice 10 procentních bodů.
Výsledek se zároveň vztahuje k průměrným hodnotám sledovaných potravin a odvětví. Vývoj cen jednotlivých potravin se mohl od celkového průměru lišit.

# question_5.sql
### Otázka:
Má výška HDP vliv na změny ve mzdách a cenách potravin? Neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem?

### Postup:
- Pomocí CTE salary_data, price_data a gdp_data příprava údajů o průměrných mzdách, cenách potravin a HDP. Pomocí DISTINCT odstranění případných duplicit.

- Pomocí CTE yearly_salaries, yearly_prices a yearly_gdp výpočet průměrných hodnot ukazatelů pro každý rok.

- Pomocí CTE growth propojení agregací na základě shodného roku.

- Vypočítání meziročních procentuálních změn pomocí funkce LAG(). Pomocí funkce NULLIF() odstranění dělení nulou.

- Vytvoření CTE growth_comparison a získání procentuálních změn mezd a cen potravin z následujícího roku.

- Pomocí CTE correlations přidání korelačního koeficientu pro vztahy mezi růstem HDP a mezd/cen potravin ve stejném a následujícím roce.

### Výsledek:
Z výsledků vyplývá:
- Mezi růstem HDP a růstem mezd ve stejném roce byla zjištěna středně silná pozitivní korelace (0,443).
- Mezi růstem HDP a růstem cen potravin ve stejném roce byla zjištěna středně silná pozitivní korelace (0,487).
- Nejsilnější pozitivní korelace byla zjištěna mezi růstem HDP a růstem mezd v následujícím roce (0,678).
- Mezi růstem HDP a růstem cen potravin v následujícím roce nebyla zjištěna významnější lineární korelace (-0,030).

Závěr:
Výsledky naznačují, že růst HDP souvisí především s růstem mezd, přičemž silnější vztah se projevuje s ročním zpožděním.
U cen potravin byla pozorována pozitivní souvislost s růstem HDP ve stejném roce, avšak v následujícím roce se tato souvislost prakticky neprojevila.
Je však nutné zdůraznit, že korelace neprokazuje příčinnou souvislost. Z výsledků proto nelze jednoznačně tvrdit, že růst HDP přímo způsobuje růst mezd nebo cen potravin.

# Závěr projektu

Cílem projektu bylo analyzovat vývoj průměrných mezd a cen vybraných potravin v České republice a prozkoumat jejich vzájemné souvislosti i vztah k vývoji HDP.
Analýza byla provedena pomocí SQL nad dostupnými historickými daty. Zaměřovala se na meziroční změny mezd v jednotlivých odvětvích, cenovou dostupnost základních potravin, tempo růstu jejich cen a souvislost mezi ekonomickým růstem, mzdami a cenami potravin.

Hlavní zjištění:
1. Vývoj mezd nebyl ve všech odvětvích rovnoměrný.
Přestože mzdy v průběhu sledovaného období obecně vykazovaly rostoucí tendenci, v některých odvětvích docházelo také k meziročním poklesům.
Pokles průměrných mezd byl zaznamenán celkem v 8 odvětvích. Nejvíce případů se vyskytlo v roce 2013, kdy mzdy poklesly v 6 odvětvích.
Výsledky ukazují, že vývoj mezd se mezi jednotlivými odvětvími lišil a růst nebyl nepřetržitý.

2. Kupní síla průměrné mzdy se u chleba a mléka zvýšila.
Porovnání prvního a posledního srovnatelného období, tedy let 2006 a 2018, ukázalo, že za průměrnou mzdu bylo možné v roce 2018 zakoupit větší množství obou sledovaných potravin.
    - U chleba se dostupné množství zvýšilo z 1 312,70 kg na 1 365,25 kg, což představuje nárůst o přibližně 4 %.
    - U mléka se dostupné množství zvýšilo z 1 465,94 litrů na 1 669,67 litrů, tedy přibližně o 13,90 %.
Výraznější zlepšení cenové dostupnosti bylo zaznamenáno u mléka.

3. Nejnižší průměrnou meziroční změnu ceny vykazoval cukr krystalový (−1,92 %).
To však neznamená, že jeho cena v každém roce rostla. Výsledná hodnota zahrnuje jak případná zdražení, tak zlevnění v jednotlivých letech.

4. Růst cen potravin nepřekročil růst mezd o více než 10 procentních bodů.
V žádném ze sledovaných let nebyl zaznamenán meziroční nárůst průměrných cen potravin, který by převýšil růst průměrných mezd o více než 10 procentních bodů.
To však nevylučuje, že v některých letech rostly ceny potravin rychleji než mzdy. Rozdíl pouze nepřekročil stanovenou hranici.

5. Mezi růstem HDP a růstem mezd byla zjištěna pozitivní korelace.
Korelační analýza ukázala, že mezi meziročním růstem HDP a růstem mezd existovala pozitivní lineární souvislost.
    - Korelace mezi růstem HDP a růstem mezd ve stejném roce dosáhla hodnoty 0,443.
    - Korelace mezi růstem HDP a růstem cen potravin ve stejném roce činila 0,487.
    - Nejsilnější pozitivní korelace byla zaznamenána mezi růstem HDP a růstem mezd v následujícím roce, a to 0,678.
    - Korelace mezi růstem HDP a růstem cen potravin v následujícím roce byla prakticky nulová (-0,030).
Výsledky naznačují, že růst HDP souvisel výrazněji s růstem mezd v následujícím roce než s růstem cen potravin.
Je však důležité zdůraznit, že korelace neprokazuje příčinnou souvislost.

Celkové zhodnocení:

Provedená analýza ukázala, že vývoj mezd, cen potravin a HDP je vzájemně provázaný, avšak jednotlivé ukazatele se nevyvíjejí vždy stejným tempem.
Z pohledu spotřebitele je důležitým zjištěním především zvýšení cenové dostupnosti chleba a mléka mezi lety 2006 a 2018. Vývoj kupní síly však nelze hodnotit pouze na základě dvou potravin, protože ceny ostatního zboží a služeb se mohly vyvíjet odlišně.
Analýza také poukázala na rozdíly ve vývoji mezd mezi jednotlivými odvětvími a na možnou souvislost mezi ekonomickým růstem a následným růstem mezd.
Výsledky je nutné interpretovat s ohledem na rozsah dostupných dat a použité metody výpočtu. Především korelační analýza umožňuje identifikovat statistické vztahy, nikoliv prokázat jejich příčiny.

Projekt poskytl přehled o vybraných ekonomických ukazatelích České republiky a ukázal možnosti využití SQL při analýze historických dat, výpočtu meziročních změn a hledání souvislostí mezi ekonomickými veličinami.
