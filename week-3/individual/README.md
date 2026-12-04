# Week 3 - Iseseisev töövihik

## Eesmärk

Iseseisva töö eesmärk oli harjutada SQL JOIN'ide kasutamist ning õppida ühendama UrbanStyle'i erinevaid andmetabeleid. Töö käigus uurisin klientide ostuaktiivsust, müümata tooteid ja kõrgema ühikuhinnaga müügitehinguid.

## Teemad ja tegevused

- `INNER JOIN` kasutamine seotud andmete ühendamiseks.
- `LEFT JOIN` kasutamine ostuta klientide ja müümata toodete leidmiseks.
- Kahe ja kolme tabeli ühendamine.
- `GROUP BY` kasutamine tulemuste grupeerimiseks.
- `ORDER BY` ja `LIMIT` kasutamine tulemuste järjestamiseks ja piiramiseks.
- Müügiandmete analüüsimine klientide, linnade ja tootekategooriate lõikes.

## Minu enda päringud -''Proovi ise''

### 1. Kliendid kes ostsid viimase kuu jooksul

Ühendasin `sales`- ja `customers`-tabelid `INNER JOIN`-iga. Kuna andmestiku kuupäevad olid varasemad kui praegune kuupäev siis kasutasin võrdlusena andmestiku kõige hilisemat müügikuupäeva

**Tulemus:** Päring leidis 4 müügitehingut ja 4 erinevat klienti. Kolm klienti olid Pärnust ja üks Tallinnast.

### 2. Kadunud kliendid linnade kaupa

Kasutasin `LEFT JOIN`'i, et leida kliendid, kellel puudus müügikirje ning grupeerisin tulemused linnade kaupa

**Tulemus:** Kokku leidsin 599 ostuta klienti. Kõige rohkem oli neid Tallinnas (231), Tartus (133) ja Pärnus (70) ja kõige vähem oli neid Paides (11)

### 3. Kõige kõrgema ühikuhinnaga tooted

Ühendasin `sales`, `customers` ja `products` tabelid ning järjestasin müügiread ühikuhinna alusel kahanevalt

**Tulemus:** Kõige kõrgema ühikuhinnaga toode oli''Soe sünteetiline loaferi'' hinnaga 478,93 eurot. TOP 20 hulgas oli 18 jalanõude kategooria müügirida.

## Mida ma teada sain?

Õppisin kuidas valida JOIN tüüpi vastavalt analüüsi eesmärgile ning kuidas ühendada mitme tabeli andmeid. Sain paremini aru kuidas SQL'päringute abil leida andmetest konkreetseid kliendi- ja tootemustreid

## Failid

- `n3_joinid.sql` - kuus SQL-päringut: kolm Anna kliendiraporti sünteesipäringut ja kolm minu enda ''Proovi ise'' päringut
