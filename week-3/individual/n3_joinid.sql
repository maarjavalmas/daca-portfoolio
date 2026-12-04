--WEEK 3: SQL JOIN-id ja andmete analüüs
--Autor: Maarja
--Projekt: UrbanStyle


--SÜNTEES: ANNA TÄIELIK KLIENDIRAPORT

-------------------------------------------------------
--PÄRING 1: TOP 20 KLIENTI KOOS TOOTEKATEGOORIATEGA
-------------------------------------------------------

--Küsimus:
--Millised kliendid kulutavad kõige rohkem ja milliseid tootekategooriaid nad eelistavad?
--Ühendan sales, customers ja products tabelid.
--Grupeerin kliendi ja kategooria kaupa ning näitan kogumüüki.
SELECT
    c.customer_id,                          --kliendi ID
    c.first_name || ' ' || c.last_name AS klient, --nimi
    c.city AS linn,                         --linn
    p.category AS kategooria,               --kategooria
    SUM(s.total_price) AS kogumüük          --avutan kliendi kategooria kogumüügi
FROM sales s                                --alustan müügitabelist
INNER JOIN customers c                      --ühendan kliendiandmed
    ON s.customer_id = c.customer_id        --ühendan kliendi ID alusel
INNER JOIN products p                       --ühendan tooteandmed
    ON s.product_id = p.product_id          --ühendan toote ID alusel
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    p.category                              --grupeerin kliendi ja kategooria järgi
ORDER BY kogumüük DESC                      --suurim kogumüük esimesena
LIMIT 20;      

--TULEMUS:
--Suurima müügituluga kombinatsioon oli Tiina Pärn Tartust, kelle jalanõude ostude kogumüük oli 10940,40 eur
--TOP 20 hulgas esinesid mitu korda Tiina Pärn, Erkki Ilves ja Laura Tammik
--Jalanõude kategooria esines tulemustes kõige sagedamini

--JÄRELDUS:
--Ettevõttel tasub pöörata tähelepanu suurema ostumahuga klientidele ning nende kategooriaeelistustele.
--Neile võiks pakkuda personaalseid pakkumisi ja soovitada tooteid ka teistest kategooriatest


-------------------------------------------------------
--PÄRING 2: KADUNUD KLIENDID LINNADE KAUPA
-------------------------------------------------------

--Küsimus:
--Millistes linnades on kõige rohkem kliente kes pole kunagi ostnud?
--Kasutan LEFT JOIN-i, et leida kadunud kliendid ja grupeerin tulemused linnade kaupa
SELECT
    c.city AS linn,                         --linn
    COUNT(c.customer_id) AS kadunud_kliendid --loendan ostmata kliendid
FROM customers c                            --alustan klientide tabelist
LEFT JOIN sales s                           --lisan müügiandmed
    ON c.customer_id = s.customer_id        --ühendan kliendi ID alusel
WHERE s.sale_id IS NULL                     --jätan alles kliendid kellel pole müüke
GROUP BY c.city                             --grupeerin kliendid linna järgi
ORDER BY kadunud_kliendid DESC;             --suurim arv esimesena

--TULEMUS:
--Päring leidis kokku 599 klienti kellel puudus müügikirje
-- Kõige rohkem ostmata kliente oli Tallinnas (231) seejärel Tartu (133) ja Pärnu (70)
--Tallinnas ja Tartus oli kokku 364 ostmata klienti ehk 60,8% kõigist kadunud klientidest

--JÄRELDUS:
--Turundustegevustes võiks keskenduda Tallinnale ja Tartule kus on kõige rohkem kliente kes pole ostnud
--Esimese ostu soodustamiseks võiks kasutada personaalseid pakkumisi ja uutele klientidele mõeldud kampaaniaid



-------------------------------------------------------
--PÄRING 3: MÜÜMATA TOOTED KATEGOORIATE KAUPA
-------------------------------------------------------

--Küsimus:
--Millised tooted on kataloogis olemas kuid mida pole kunagi müüdud?
--Kasutan LEFT JOIN-i, et leida müümata tooted ning järjestan tulemused kategooria ja toote nime järgi

SELECT
    p.product_id,                          --ID
    p.product_name AS toode,               --nimi
    p.category AS kategooria,              --kategooria
    p.retail_price AS müügihind            --müügihind
FROM products p                            --alustan toodete tabelist
LEFT JOIN sales s                          --lisan müügiandmed
    ON p.product_id = s.product_id         --ühendan toote ID alusel
WHERE s.sale_id IS NULL                    --jätan alles müümata tooted
ORDER BY p.category, p.product_name;       --järjestan kategooria ja nime järgi

--TULEMUS:
--Päring leidis 12 toodet millel puudus müügikirje
--Kõige rohkem müümata tooteid oli aksessuaaride kategoorias (5 toodet)
--Jalanõude kategoorias oli 2 müümata toodet
--Laste riiete kategoorias oli 2 müümata toodet
--Meeste riiete kategoorias oli 1 müümata toode
--Naiste riiete kategoorias oli 2 müümata toodet

--JÄRELDUS:
--Aksessuaaride kategooria vajab rohkem tähelepanu
--Müümata toodete müügi suurendamiseks võiks kasutada sooduskampaaniaid ja pakkuda neid koos populaarsemate toodetega


-------------------------------------------------------

--OSA 2: MINU ENDA PÄRINGUD ("PROOVI ISE")


-------------------------------------------------------
--PÄRING 4: INNER JOIN – KLIENDID, KES OSTSID VIIMASE KUU JOOKSUL
-------------------------------------------------------

--Küsimus:
--Millised kliendid tegid oste andmestiku viimase kuu jooksul?
--Kasutan INNER JOIN-i, et ühendada kliendiandmed müügiandmetega

SELECT
  c.first_name,
  c.last_name,
  c.city,
  s.sale_date,
  s.total_price
FROM sales s
INNER JOIN customers c
  ON s.customer_id = c.customer_id  --Ühendan müügid klientidega kliendi ID alusel
WHERE s.sale_date >= (
    SELECT MAX(sale_date) - INTERVAL '1 month'
    FROM sales) --Jätan alles tabeli viimase kuu müügid
ORDER BY s.sale_date DESC; 

--TULEMUS:
--Esialgne päring tagastas 0 rida, sest kasutasin CURRENT_DATE tingimust, kuid UrbanStyle'i andmed on vanemad
--Muutsin päringut ja kasutasin võrdlusena andmestiku kõige hilisemat müügikuupäeva
--Parandatud päring tagastas 4 müügitehingut ja 4 erinevat klienti
--Kolm klienti olid Pärnust ja üks Tallinnast
--Kõige uuem müük toimus 28.06.2026.
--Suurim müügisumma oli Marika Mustal (420.36 eur)
--On ka üks negatiivse summaga müügitehing (-128.44 eur) mis võib viidata tagastusele

--JÄRELDUS:
--INNER JOIN näitab ainult neid kliente, kellel on müügitabelis vastav müügikirje
--Andmestiku viimase kuu jooksul tegi oste 4 erinevat klienti
--Tulemuste põhjal saab uurida klientide hiljutist ostuaktiivsust

-------------------------------------------------------
--PÄRING 5: LEFT JOIN – KADUNUD KLIENDID LINNADE KAUPA
-------------------------------------------------------

--Küsimus:
--Millises linnas on kõige rohkem kliente, kes pole kunagi ostnud?
--Kasutan LEFT JOIN-i, et leida ostuta kliendid, ja grupeerin tulemused linnade kaupa

SELECT
  c.city,
  COUNT(*) AS kadunud_klientide_arv    --loendan kadunud kliendid igas linnas
FROM customers c                       --alustan customers tabelist
LEFT JOIN sales s                      --ühendan juurde müügiandmed
  ON c.customer_id = s.customer_id     --ühendan tabelid kliendi ID järgi
WHERE s.sale_id IS NULL                --Jätan alles kliendid kellel pole ühtegi müüki
GROUP BY c.city                        --grupeerin linnade kaupa
ORDER BY kadunud_klientide_arv DESC;   --Järjestan linnad klientide arvu järgi kahanevalt

--TULEMUS:
--Päring leidis 599 klienti kellel puudus müügikirje
--Kõige rohkem kadunud kliente Tallinnas (231) seejärel Tartu (133) ja Pärnu (70)
--Kõige vähem kadunud kliente oli Paides (11)

--JÄRELDUS:
--Kõige rohkem ostuta kliente on Tallinnas, Tartus ja Pärnus
--Turunduses võiks keskenduda nende linnade klientidele ja pakkuda neile personaalseid sooduspakkumisi, et teha esimene ost

-------------------------------------------------------
--PÄRING 6: KOLME TABELI JOIN – KÕIGE KALLIMAD TOOTED
-------------------------------------------------------

--Küsimus:
--Millised kliendid ostavad kõige kõrgema ühikuhinnaga tooteid?
--Ühendan sales, customers ja products tabelid

SELECT
    c.first_name || ' ' || c.last_name AS klient, --Nimi
    c.city AS linn,                               --linn
    p.product_name AS toode,                      --toote nimi
    p.category AS kategooria,                     --kategooria
    s.unit_price AS ühikuhind,                    --ühikuhind müügihetkel
    s.quantity AS kogus                           --kkogus
FROM sales s                                      --alustan müügitabelist
INNER JOIN customers c                            --õhendan kliendiandmed
    ON s.customer_id = c.customer_id              --ühendan kliendi ID alusel
INNER JOIN products p                             --ühendan tooteandmed
    ON s.product_id = p.product_id                --ühendan toote ID alusel
ORDER BY s.unit_price DESC                        --kõige kallim ühikuhind esimesena
LIMIT 20;      

--TULEMUS:
--Päring tagastas 20 kõige kõrgema ühikuhinnaga müügirida
--Kõige kõrgema ühikuhinnaga toode oli Soe sünteetiline loaferid (478,93 eur)
--Toote ostis Urmas Valk Tallinnast
--TOP 20 tulemuses esines kõige rohkem jalanõude kategooria tooteid (18 rida)
--Meeste riiete kategoorias oli 2 rida
--Tallinnast pärit kliente oli 11

--JÄRELDUS:
--Kõige kõrgema ühikuhinnaga müügitoodete all oli kõige rohkem jalanõude kategooria tooted
--Ettevõte saab selle info põhjal uurida millised kliendid ostavad kõrgema hinnaga tooteid ning pakkuda neile sobivaid tooteid ja personaalseid pakkumisi.






