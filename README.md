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

### Week 4: Tulemas

## Oskused

- **SQL:** PostgreSQL, Supabase
- **Python:** pandas, plotly (tulemas...)
- **Visualiseerimine:** Power BI / Streamlit (tulemas...)
- **Tööriistad:** Git, GitHub, VS Code

## Kontakt

- **GitHub:** https://github.com/maarjavalmas
