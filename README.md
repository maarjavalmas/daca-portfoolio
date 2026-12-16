# DACA Portfoolio

**Programm:** Data Analyst Career Accelerator (DACA)

**Osaleja:** Maarja Valmas

**Algus:** November 2026

## Kirjeldus

See repositoorium sisaldab minu DACA õppeprojekte ja portfooliot.


## Projektid

### Week 0: Onboarding

**Teemad ja tegevused:**
- GitHubi repository loomine ja seadistamine.
- Supabase'i andmebaasi loomine ja tabelitega tutvumine.
- Meeskonna SalesAnalytics moodustamine.
- Team Charteri ja meeskonna kokkulepete koostamine.
- Ühiste tööriistade seadistamine.

**Tulemused:**
- Seadistasin õppetööks vajalikud töövahendid ja tutvusin UrbanStyle'i andmetega.
- Koostasin koos meeskonnaga töökorralduse ja ühised kokkulepped.

**Failid ja materjalid:**

*Iseseisev töö*
- [Individuaalse seadistuse ekraanipilt](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-0/individual/setup_screenshot.png).
  
*Grupitöö*
- [Supabase'i tabelite ekraanipilt](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-0/Supabase_tabel_n%C3%A4dal1.png).
- [SQL-i tööfail](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-0/UrbanStyle%20DACA.session.sql).
- [Meeskonnatöö kokkuvõte](https://github.com/15sigrid/urbanstyle-sales-analytics/blob/main/week0-synthesis.md).

### Week 1: SQL - Põhitõed

**Teemad ja tegevused:**
- `SELECT` ja `FROM` – andmete valimine tabelitest.
- `WHERE` – andmete filtreerimine.
- `ORDER BY` ja `LIMIT` – tulemuste sorteerimine ja piiramine.
- `DISTINCT` ja `COUNT` – erinevate väärtuste ja ridade loendamine.
- Duplikaatide ja puuduvate väärtuste uurimine.
- UrbanStyle'i müügiandmete analüüsimine SQL-päringutega.

**Tulemused:**
- Harjutasin SQL päringute koostamist ja tulemuste kontrollimist.
- Uurisin UrbanStyle'i andmetes duplikaate ja puuduvaid väärtusi.

**Failid ja materjalid:**

*Iseseisev töö*
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-1/week1_urbanstyle_exploration.sql).
- [README](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-1/README.md).
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-1/screenshots).

*Grupitöö – Roll C: Products*
- [Roll C: Products](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-1/week-1-group-work/role-c-products).
- [Märkmed](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-1/week-1-group-work/role-c-products/products_analysis_notes.md).
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-1/week-1-group-work/role-c-products/screenshots).

### Week 2: SQL – Andmete puhastamine

**Teemad ja tegevused:**
- Müügi-, kliendi- ja tooteandmete duplikaatide tuvastamine.
- `GROUP BY`, `HAVING` ja `ROW_NUMBER()` kasutamine korduvate kirjete leidmiseks.
- NULL-väärtuste kontrollimine ja `COALESCE()` kasutamine asendusväärtuste kuvamiseks.
- Kuupäevade vormindamine ja kuupäevafunktsioonide kasutamine.
- Linnanimede kirjapildi kontrollimine ja ühtlustamine funktsioonidega `TRIM()` ja `INITCAP()`.
- Toodete hindade kontrollimine `CASE WHEN` abil.

**Tulemused:**
- Tuvastasin korduvaid kirjeid müügi-, kliendi- ja tootetabelites.
- Kontrollisin puuduvaid väärtusi ning kuupäeva- ja tekstiformaate.
- Algseid tabeleid ei muudetud ega kustutatud.

**Failid ja materjalid:**

*Iseseisev töö*
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-2/week-2-independent-work/week2_independent_work.sql).
- [Töö aruanne](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-2/week-2-independent-work/week2_independent_work_report.md).
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-2/week-2-independent-work/screenshots).

*Grupitöö – Roll D: Cross-validation*
- [Grupitöö kaust](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-2/week-2-group-work/role-d-cross-validation).
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-2/week-2-group-work/role-d-cross-validation/week2_cross_validation.sql).
- [Grupitöö aruanne](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-2/week-2-group-work/role-d-cross-validation/week2_cross_validation_report.md).
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-2/week-2-group-work/role-d-cross-validation/screenshots).

### Week 3: SQL – JOIN-id ja andmete analüüs

**Teemad ja tegevused:**

- `INNER JOIN` ja `LEFT JOIN` kasutamine tabelite ühendamiseks
- Kahe ja kolme tabeli ühendamine ühiste võtmete abil
- `GROUP BY` ja koondfunktsioonide kasutamine andmete grupeerimiseks
- `ORDER BY` ja `LIMIT` kasutamine tulemuste järjestamiseks ja piiramiseks
- Klientide ostukäitumise, ostuta klientide ja müümata toodete analüüsimine
- Müügitulemuste võrdlemine klientide, linnade ja tootekategooriate lõikes

**Tulemused:**

- Koostasin SQL-päringuid müügi-, kliendi- ja tooteandmete ühendamiseks
- Tuvastasin 599 klienti kellel puudus müügikirje, ning 12 toodet mida polnud kunagi müüdud
- Leidsin suurima müügituluga kliendi ja tema eelistatud tootekategooriad
- Koostasin analüüsi põhjal turundussoovitused UrbanStyle'i ettevõttele

**Failid ja materjalid:**

*Iseseisev töö*

- [Iseseisva töö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-3/individual)
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-3/individual/n3_joinid.sql)
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-3/individual/screenshots)

*Grupitöö - Roll A: Müükide ja klientide ühendamine*

- [Grupitöö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-3/week3_roll_a_myyk_kliendid)
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-3/week3_roll_a_myyk_kliendid/week3_roll_a_myyk_kliendid.sql)
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-3/week3_roll_a_myyk_kliendid/screenshots)

### Week 4: SQL - Agregatsioon ja analüüs

**Teemad ja tegevused:**

- `GROUP BY`, `HAVING` ja agregaatfunktsioonide kasutamine andmete grupeerimiseks ja filtreerimiseks
- `WHERE` ja `HAVING` kasutamine koos
- CTE-de (`WITH`) ja Window Functions funktsioonide (`LAG()`, `ROW_NUMBER()`) kasutamine
- Müügitulemuste, kliendisegmentide ja tootekategooriate analüüsimine

**Tulemused:**

- Analüüsisin müügitulemusi kuude, linnade ja nädalapäevade lõikes
- Segmenteerisin 2551 klienti kolme gruppi: VIP (936), aktiivne (786) ja tavaline (829)
- Leidsin iga tootekategooria kolm kõige rohkem müüdud toodet
- Koostasin Kristile sünteesipäringu viie suurima müügikäibega linna võrdlemiseks

**Failid ja materjalid:**

*Iseseisev töö*
- [Iseseisva töö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-4/individual)
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-4/individual/n4_koondamine.sql)
- [Kristi raport](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-4/individual/n4_kristi_raport.md)
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-4/individual/screenshots)
  
*Grupitöö - Roll B: Kliendigruppide analüüs

- [Grupitöö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-4/week-4-group-work)
- [SQL-päringud](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-4/week-4-group-work/week4_group_work.sql)
- [Ekraanipildid](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-4/week-4-group-work/screenshots)

### Week 5: Visualiseerimise disain

**Teemad ja tegevused:**

- Power BI kasutamine andmete visualiseerimiseks.
- KPI kaartide ja erinevate diagrammide loomine.
- Müügitulemuste võrdlemine ja analüüsimine.
- Filtrite lisamine ja kasutamine dashboard'il.
- Individuaalse ja grupi dashboard'i koostamine.

**Tulemused:**

- Koostasin individuaalse UrbanStyle'i investori dashboard'i kus näitasin müügitulu, käibe kasvu ja enim müüdud tooteid.
- Käibe analüüsimisel selgus, et 2024. aastal kasvas müügitulu võrreldes 2023. aastaga 19,1%.
- Grupitöös osalesin operatsioonide analüüsis (Roll C) kus uurisin müüki ja laoseise.
- Leidsin, et 216 laokirjet olid madala laoseisuga.

**Failid ja materjalid:**

*Individuaalne töö – Investori müügiülevaade*

- [Individuaalse töö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-5/individual)
- [Dashboard](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-5/individual/individual_dashboard.png)

*Grupitöö – Roll C: Operatsioonide analüüs*

- [Grupitöö kaust ja README](https://github.com/maarjavalmas/daca-portfoolio/tree/main/week-5/week-5-group-work)
- [Operations Dashboard](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-5/week-5-group-work/DASHBOARD_GROUP_WoRK.png)
## Oskused

- **SQL:** PostgreSQL, Supabase
- **Python:** pandas, plotly (õppimisel)
- **Visualiseerimine:** Power BI
- **Tööriistad:** Git, GitHub, VS Code

## Kontakt

- **GitHub:** https://github.com/maarjavalmas
