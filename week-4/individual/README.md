# Week 4 - Iseseisev töö: SQL agregatsioon ja analüüs

## Eesmärk

Iseseisva töö eesmärk oli õppida SQL abil andmeid grupeerima, koondama ja analüüsima ning kasutada keerukamate päringute koostamiseks CTE ja window functioneid.

## Teemad ja tegevused

- `GROUP BY` kasutamine andmete grupeerimiseks.
- Agregaatfunktsioonid `COUNT()`, `SUM()`, `AVG()`, `MIN()` ja `MAX()`
- `WHERE` ja `HAVING` kasutamine andmete ning gruppide filtreerimiseks
- CTE-de kasutamine keerukamate päringute osadeks jagamiseks
- Window function'ite `LAG()` ja `ROW_NUMBER()` kasutamine
- Müügi-, kliendi- ja tooteandmete analüüsimine

## Minu tehtud analüüsid

Iseseisva töö käigus analüüsisin müügitulemusi kuude, linnade ja nädalapäevade lõikes. Uurisin klientide kogukulutusi, tootekategooriate müügimahtusid ning müügitulu muutumist kuude vahel

Lisaks koostasin CTE abil kliendisegmendid ning kasutasin `ROW_NUMBER()` funktsiooni, et leida iga tootekategooria kolm enim müüdud toodet.

## Peamised tulemused

- Kõige suurema kogukäibega kuu oli detsember 2024
- Kõige suurema müügituluga linn oli Tallinn
- Kõige rohkem müüke toimus teisipäeval, kuid suurim kogukäive oli pühapäeval
- Üle 500 euro kulutanud kliente oli 1722
- Kõige rohkem müüdi meeste riiete kategooria tooteid
- Leidsin iga tootekategooria kolm enim müüdud toodet

## Mida ma õppisin?

Õppisin kasutama `GROUP BY` ja `HAVING` käske ning sain paremini aru CTE ja window functionite tööpõhimõttest. Sain harjutada kuidas SQL päringute tulemusi tõlgendada ja nende põhjal ärianalüüsi järeldusi teha.

## Failid

- `n4_koondamine.sql` - iseseisva töö SQL päringud, sh Kristi raport ja minu enda muudetud analüüsipäringud.
- `n4_kristi_raport.md` - vastused Kristi TOP 5 linnade raporti küsimustele.
