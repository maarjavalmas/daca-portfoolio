
--Week 4 - Iseseisev töö: SQL agregatsioon ja analüüs
--Autor: Maarja Valmas
--Andmebaas: UrbanStyle


-------------------------------------------
--OSA 1: GROUP BY - ANDMETE GRUPEERIMINE
-------------------------------------------

--HARJUTUS 1A: MÜÜK KUUDE KAUPA
--Küsimus: Kuidas muutuvad müükide arv, käive ja keskmine tellimus kuude lõikes alates 2024. aastast?

SELECT
    TO_CHAR(sale_date, 'YYYY-MM') AS kuu,
    COUNT(*) AS tellimusi,
    SUM(total_price) AS käive,
    ROUND(AVG(total_price), 2) AS keskmine_tellimus
FROM sales
WHERE sale_date >= '2024-01-01'
GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
ORDER BY kuu;

--Järeldus:
--Kõige suurema käibega kuu oli detsember 2024 (170623,28 eur)
--Kõige väiksem käive oli 2026. aasta mais (77,60 eur) kuid selles kuus oli ainult üks müük
--Kui vaadata ainult 2024. aastat siis oli madalaima käibega kuu jaanuar (85618,65 eur)

-------------------------------------------

--HARJUTUS 1B: MÜÜK LINNADE KAUPA
--Küsimus: Millises linnas on kõige suurem kogukäive ja kas seal on ka kõige rohkem tellimusi?

SELECT
    c.city AS linn,
    COUNT(s.sale_id) AS tellimuste_arv,
    SUM(s.total_price) AS kogukaive,
    ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.city
ORDER BY kogukaive DESC;

--Järeldus:
--Kõige suurem kogukäive oli Tallinnas (1006252,88 eur), kus oli ka kõige rohkem tellimusi (3601)
--Kõige suurem keskmine tellimus oli aga Paides (314,49 eur)
--See näitab, et suurim tellimuste arv ei tähenda alati suurimat keskmist ostusummat

-------------------------------------------

--HARJUTUS 1C: MINU ENDA ANALÜÜS - MÜÜK NÄDALAPÄEVADE KAUPA
--Küsimus: Millisel nädalapäeval toimub kõige rohkem oste ja millisel päeval on suurim kogukäive?

SELECT
    TO_CHAR(sale_date, 'Day') AS nädalapäev,
    COUNT(*) AS müükide_arv,
    SUM(total_price) AS kogukäive,
    ROUND(AVG(total_price), 2) AS keskmine_müük
FROM sales
GROUP BY
    TO_CHAR(sale_date, 'Day'),
    EXTRACT(ISODOW FROM sale_date)
ORDER BY EXTRACT(ISODOW FROM sale_date);

--Järeldus:
--Kõige rohkem oste toimus teisipäeval (1481) kuid suurim kogukäive oli pühapäeval (437716,54 eur)
--Pühapäeval oli ka kõige suurem keskmine müügisumma (303,13 eur)
--Suurem ostude arv ei tähenda alati suuremat kogukäivet

-------------------------------------------
--OSA 2: HAVING JA AGREGAATFUNKTSIOONID
-------------------------------------------

--HARJUTUS 2A: KLIENDID, KES ON OSTNUD ÜLE 500 EURO
--Küsimus: Millised kliendid on kulutanud oma ostudele kokku üle 500 euro?

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS nimi,
    COUNT(s.sale_id) AS tellimuste_arv,
    SUM(s.total_price) AS kogukäive
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_price) > 500
ORDER BY kogukäive DESC;

--Järeldus:
--Üle 500 euro kulutanud kliente oli 1722
--Kõige suurema kogukulutusega TOP 3 klienti olid Tiina Pärn, Priit Rand ja Kevin Org

---------------

--HARJUTUS 2A: ÜLE 500 EURO KULUTANUD KLIENTIDE ARV
--Küsimus: Mitu klienti kulutas oma ostudele kokku üle 500 euro?

SELECT
    COUNT(*) AS klientide_arv
FROM (
    SELECT
        c.customer_id
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id
    HAVING SUM(s.total_price) > 500
) AS kliendid;

--Järeldus:
--Üle 500 euro kulutas kokku 1722 klienti

---------------

--HARJUTUS 2A: ÜLE 1000 EURO KULUTANUD KLIENTIDE ARV
--Küsimus: Mitu klienti kulutas oma ostudele kokku üle 1000 euro?

SELECT
    COUNT(*) AS klientide_arv
FROM (
    SELECT
        c.customer_id
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id
    HAVING SUM(s.total_price) > 1000
) AS kliendid;

--Järeldus:
--Üle 1000 euro kulutas kokku 936 klienti

-------------------------------------------

--HARJUTUS 2B: LIISI VARUDE AUDIT
--Küsimus: Millistes tootekategooriates müüdi üle 300 ühiku ja milline on nende kategooriate toodete keskmine hind?

SELECT
    p.category AS kategooria,
    SUM(s.quantity) AS muugitud_yhikud,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind,
    COUNT(DISTINCT p.product_id) AS toodete_arv
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
HAVING SUM(s.quantity) > 300
ORDER BY muugitud_yhikud DESC;

--Järeldus:
--Kõige rohkem tooteid müüdi meeste riiete kategoorias (4121).
--Kõige kõrgema keskmise hinnaga oli jalanõude kategooria (213,26 eur).
--Kõrgem keskmine hind ei tähenda automaatselt suuremat müügikogust.


-------------------------------------------

--HARJUTUS 2C: WHERE JA HAVING KASUTAMINE KOOS
--Küsimus: Milline oli 2024. aasta esimese kvartali kuude käive, kui arvestada ainult kuid, mille käive ületas 5000 eurot?

SELECT
    TO_CHAR(sale_date, 'YYYY-MM') AS kuu,
    COUNT(*) AS muukide_arv,
    SUM(total_price) AS kogukaive,
    ROUND(AVG(total_price), 2) AS keskmine_muuk
FROM sales
WHERE sale_date >= '2024-01-01'
  AND sale_date < '2024-04-01'
GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
HAVING SUM(total_price) > 5000
ORDER BY kuu;

--Järeldus:
--Kõigi kolme kuu käive ületas 5000 eurot
--Suurim käive oli märtsis (109559,98 eur) ja kõige rohkem müügikirjeid oli samuti märtsis (412)
--WHERE filtreeris välja esimese kvartali müügid ning HAVING kontrollis kuude kogukäivet

-------------------------------------------
--OSA 3: CTE JA WINDOW FUNCTIONS
--Keerukamate päringute struktuur
-------------------------------------------

--HARJUTUS 3A: CTE JA LAG() - KUUDE MÜÜGIKÄIBE VÕRDLUS
--Küsimus: Kuidas muutus ettevõtte müügikäive kuude lõikes? Milline kuu näitas suurimat kasvu ja milline langust?

WITH kuu_myyk AS (
    SELECT
        DATE_TRUNC('month', sale_date) AS kuu,
        SUM(total_price) AS käive
    FROM sales
    WHERE sale_date >= '2024-01-01'
    GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
    kuu,
    käive,
    LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu,
    käive - LAG(käive) OVER (ORDER BY kuu) AS kasv,
    ROUND(
        100.0 * (käive - LAG(käive) OVER (ORDER BY kuu))
        / LAG(käive) OVER (ORDER BY kuu), 1
    ) AS kasv_protsent
FROM kuu_myyk
ORDER BY kuu;

--Järeldus:
--Suurim kasv toimus 2026. aasta juunis (1715,4%)
--2024. aasta suurim kasv toimus detsembris (54,3%)
--Langus toimus 2024. aasta septembris (24,6%) ja 2025. aasta jaanuaris (41,7%)
--Suurim langus toimus 2025. aasta detsembris (95%)
--Esimese kuu kasv on NULL sest eelneva kuu käive puudub

-------------------------------------------

--HARJUTUS 3B: KLIENDIANALÜÜS CTE-GA
--Küsimus: Kuidas jagunevad kliendid kogukulutuste põhjal VIP, aktiivne ja tavaline segmentidesse?

WITH kliendi_kokkuvote AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS nimi,
        c.city,
        COUNT(s.sale_id) AS tellimuste_arv,
        SUM(s.total_price) AS kogukaive
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city
)
SELECT
    nimi,
    city,
    tellimuste_arv,
    kogukaive,
    CASE
        WHEN kogukaive > 1000 THEN 'VIP'
        WHEN kogukaive > 500 THEN 'Aktiivne'
        ELSE 'Tavaline'
    END AS segment
FROM kliendi_kokkuvote
ORDER BY kogukaive DESC;

--Järeldus:
--Päring tagastas 2551 klienti
--Kliendid jaotati kolme segmenti nende kogukulutuste põhjal
--VIP segmendi piiriks oli üle 1000 euro, aktiivse segmendi piiriks üle 500 euro ning ülejäänud kliendid kuulusid tavalisse segmenti

---------

--LISAÜLESANNE 3B: TEINE CTE - KLIENTIDE ARV SEGMENTIDE KAUPA
--Küsimus: Mitu klienti kuulub igasse kliendisegmenti?

WITH kliendi_kokkuvote AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS nimi,
        c.city,
        COUNT(s.sale_id) AS tellimuste_arv,
        SUM(s.total_price) AS kogukaive
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city
),
kliendi_segment AS (
    SELECT
        CASE
            WHEN kogukaive > 1000 THEN 'VIP'
            WHEN kogukaive > 500 THEN 'Aktiivne'
            ELSE 'Tavaline'
        END AS segment
    FROM kliendi_kokkuvote
)
SELECT
    segment,
    COUNT(*) AS klientide_arv
FROM kliendi_segment
GROUP BY segment
ORDER BY klientide_arv DESC;

--Järeldus:
--Kokku kolme segmendi peale 2551 klienti.
--Kõige rohkem VIP kliente: 936.
--Tavalisi kliente: 829.
--Aktiivseid kliente: 786.

-------------------------------------------

--HARJUTUS 3C: WINDOW FUNCTION - KATEGOORIATE TOP 3 TOODET
--Küsimus: Millised on iga tootekategooria kolm kõige rohkem müüdud toodet müüdud koguse järgi?

WITH toodete_myyk AS (
    SELECT
        p.category,
        p.product_name,
        SUM(s.quantity) AS muugitud_yhikud
    FROM products p
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY
        p.category,
        p.product_name
),
toodete_jarjestus AS (
    SELECT
        category,
        product_name,
        muugitud_yhikud,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY muugitud_yhikud DESC
        ) AS koht
    FROM toodete_myyk
)
SELECT
    category,
    product_name,
    muugitud_yhikud,
    koht
FROM toodete_jarjestus
WHERE koht <= 3
ORDER BY category, koht;

--Järeldus:
--Tulemuseks saadi 15 toodet ehk igast viiest kategooriast kolm parimat
--Kõige suurema müügikogusega üksiktoode oli jalanõude kategoorias (83)
--Meeste riiete kategoorias oli esimese ja teise koha toodete müügikogus võrdne (73)
--ROW_NUMBER() andis võrdse müügikogusega toodetele erinevad kohad

-------------------------------------------
--SÜNTEES: KRISTI TAHAB JUHATUSELE NÄIDATA KVARTALI TULEMUSI
-------------------------------------------

--Küsimus:
--Millised viis linna olid 2024. aastal suurima kogukäibega?
--Kui suur on erinevus esimese ja viienda linna kogukäibe vahel?
--Millist numbrit näitaksid Kristile esimesena ja miks?

WITH linna_myyk AS (
    SELECT
        c.city AS linn,
        COUNT(DISTINCT s.sale_id) AS tellimusi,
        SUM(s.total_price) AS kogukaive,
        ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    WHERE s.sale_date >= '2024-01-01'
      AND s.sale_date < '2025-01-01'
    GROUP BY c.city
    HAVING COUNT(DISTINCT s.sale_id) > 5
),
linna_jarjestus AS (
    SELECT
        linn,
        tellimusi,
        kogukaive,
        keskmine_tellimus,
        ROW_NUMBER() OVER (ORDER BY kogukaive DESC) AS koht
    FROM linna_myyk
)
SELECT
    *
FROM linna_jarjestus
WHERE koht <= 5
ORDER BY koht;

--Järeldus:
--Kristile saab esitleda viie suurima müügikäibega linna tulemusi
--Esikohal on Tallinn kogukäibega 499652,62 eurot ja viiendal kohal Viljandi kogukäibega 51761,90 eurot
--Tallinna ja Viljandi müügikäibe erinevus on 447890,72 eurot
--Esimesena näitaksin kogukäivet, sest see annab juhatusele kiire ülevaate millistes linnades ettevõte kõige rohkem müügitulu teenib
