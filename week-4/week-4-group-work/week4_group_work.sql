--WEEK 4. GRUPITÖÖ, OSA B
--SAMM 1: Kliendigruppide analüüs CTE-ga, arvutan iga kliendi kogukulutuse
WITH kliendi_kokkuvote AS (                              --Loon CTE kliendiandmete koondamiseks
    SELECT
        c.customer_id,                                   --Kliendi unikaalne ID
        c.first_name || ' ' || c.last_name AS nimi,      --Ühendan nime järgi
        c.city,                                          --Kliendi linn
        COUNT(s.sale_id) AS tellimuste_arv,              --Kliendi tellimuste arv
        SUM(s.total_price) AS kogukaive                  --Kliendi kogukulutus
    FROM customers c                                     --Võtan aluseks klientide tabeli
    JOIN sales s                                         --Ühendan klientide tabeliga müügitabeli
        ON c.customer_id = s.customer_id                 --Ühendan tabelid kliendi ID alusel
    GROUP BY                                             --Grupeerin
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
    CASE                                                  --Määran kliendile segmendi kogukulutuse põhjal
        WHEN kogukaive > 2500 THEN 'VIP'                  --Suurema kogukulutusega klient
        WHEN kogukaive > 500 THEN 'Regular'               --Keskmise kogukulutusega klient
        ELSE 'Uus'                                        --Ülejäänud uued kliendid
    END AS segment                                        --Loon veeru nimega segment
FROM kliendi_kokkuvote                                    --Võtan andmed CTE-st
ORDER BY kogukaive DESC;                                  --Järjestan kliendid suurima kogukulutuse järgi

--TULEMUS:
--2551 rida

-------------

--SAMM 2. TOP 10 KLIENTI
SELECT
    c.customer_id,                                        
    c.first_name || ' ' || c.last_name AS nimi, 
    c.city, 
    COUNT(s.sale_id) AS tellimuste_arv, 
    SUM(s.total_price) AS kogukaive 
FROM customers c                                          --Võtan aluseks klientide tabeli
JOIN sales s                                              --Ühendan klientide tabeliga müügitabeli
    ON c.customer_id = s.customer_id                      --Ühendan tabelid kliendi ID alusel
GROUP BY
    c.customer_id, 
    c.first_name, 
    c.last_name, 
    c.city 
HAVING COUNT(s.sale_id) >= 2                              --Jätan alles vähemalt 2 tellimust teinud kliendid
ORDER BY kogukaive DESC                                   --Järjestan suurima kogukäibega kliendid esimeseks
LIMIT 10;                                                 

--TULEMUSED:
--Kõige suurema kogukäibega klient on Tiina Pärn Tartust: 27668,02 eur
--TOP 10 klientide seas on kõige rohkem Pärnu kliente (4)
--Tallinnast on 3, Tartust 2 ja Viljandist 1 klient
--Kõige rohkem tellimusi on Kevin Orgil (78)
--TOP 10 klientide kogukäive jääb vahemikku 20124,61–27 668,02 eur.

--ANALÜÜS:
--TOP 10 analüüsi tulemusena selgus, et suurima kogukäibega klient on Tiina Pärn Tartust, kelle ostude kogusumma on 27668,02 eur. TOP 10 klientide hulgas on kõige rohkem Pärnu elanikke (4 klienti), järgnevad Tallinn (3) ja Tartu (2). Kõik kümme klienti on teinud vähemalt 2 tellimust ning nende tellimuste arv jääb vahemikku 64–78. See näitab, et ettevõtte suurima kogukäibega kliendid on korduvalt ostnud kliendid

-----------------

--SAMM 3: Segmentide koondstatistika
--1. Päring: segmentide jaotus ja keskmine käive
WITH kliendi_kokkuvote AS (                              --Arvutan iga kliendi ostude kokkuvõtte
    SELECT
        c.customer_id, 
        c.first_name || ' ' || c.last_name AS nimi, 
        c.city, 
        COUNT(s.sale_id) AS tellimuste_arv, 
        SUM(s.total_price) AS kogukaive
    FROM customers c                                     --Võtan aluseks klientide tabeli
    JOIN sales s                                         --Ühendan müügitabeliga
        ON c.customer_id = s.customer_id                 --Ühendan kliendi ID alusel
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city 
),
segmendid AS (                                            --Määran igale kliendile segmendi
    SELECT
        customer_id,
        nimi,
        city,
        tellimuste_arv,
        kogukaive,
        CASE
            WHEN kogukaive > 2500 THEN 'VIP'             --Kogukäive üle 2500 eur
            WHEN kogukaive > 500 THEN 'Regular'          --Kogukäive üle 500 eur
            ELSE 'Uus'                                   --Kogukäive kuni 500 eur
        END AS segment
    FROM kliendi_kokkuvote
)
SELECT
    segment,                                             --Kliendigrupp
    COUNT(*) AS klientide_arv,                           --Mitu klienti kuulub segmenti
    ROUND(AVG(kogukaive), 2) AS keskmine_kaive           --Segmendi klientide keskmine kogukäive
FROM segmendid                                           --Kasutan segmenteeritud klientide andmeid
GROUP BY segment                                         --Koondan tulemused segmentide kaupa
ORDER BY keskmine_kaive DESC;                            --Suurima keskmise käibega segment esimeseks

--TULEMUSED:
--VIP: 93 klienti kelle keskmine kogukäive on 6114,88 eur (Kõige suurema kulutusega)
--Regular: 1629 klienti ehk suurim kliendigrupp (63,9%) (keskmine kogukäive on 1129,68 eur)
--Uus: 829 klienti (32,5%) (keskmine kogukäive on 257,90 eur)

--ANALÜÜS:
--Segmentide koondstatistika näitab, et suurima kliendigrupi moodustavad Regular kliendid keda on 1629 ehk 63,9% kõigist ostnud klientidest
--VIP kliente on 93 (3,6%) ning nende keskmine kogukäive on 6114,88 eur
--Uusi kliente on 829 (32,5%) ja nende keskmine kogukäive on 257,90 eur
--VIP kliendid annavad ühe kliendi kohta kõige suurema käibe, mst on oluline hoida neid kliente.

-----------------

--SAMM 3. PÄRING 2
--2. Päring: VIP klientide arv linnade kaupa
WITH kliendi_kokkuvote AS (                              --Arvutan iga kliendi kogukäibe
    SELECT
        c.customer_id, 
        c.city, 
        SUM(s.total_price) AS kogukaive 
    FROM customers c 
    JOIN sales s 
        ON c.customer_id = s.customer_id                 --Ühendan kliendi ID alusel
    GROUP BY
        c.customer_id,
        c.city                                           --Üks rida iga kliendi kohta
)
SELECT
    city,
    COUNT(*) AS vip_klientide_arv                        --Loendan VIP kliendid linnas
FROM kliendi_kokkuvote                                   --Kasutan kliendipõhist kokkuvõtet
WHERE kogukaive > 2500                                   --Jätan alles ainult VIP kliendid
GROUP BY city                                            --Koondan VIPkliendid linnade kaupa
ORDER BY vip_klientide_arv DESC;                         --Kõige rohkem VIP kliente omav linn esimeseks

--TULEMUSED:
--Kõige rohkem VIP kliente on Tallinnas (29)
--Teisel kohal on Tartu (21)
--Kolmandal kohal on Pärnu (17)
--Tallinnas, Tartus ja Pärnus kokku on 67 VIP klienti ehk ligikaudu 72% kõigist VIP klientidest

--------------

--SAMM 4. KOKKUVÕTE
--Kliendid jagunesid kolme gruppi: 93 VIP klienti (3,6%), 1629 Regular-klienti (63,9%) ja 829 Uut klienti (32,5%). Kõige rohkem on Regular kliente ja VIP kliente on kõige rohkem Tallinnas (29), Tartus (21) ja Pärnus (17). TOP 10 klientide seas oli suurima kogukäibega Tiina Pärn Tartust, kelle ostude kogusumma oli 27668,02 eur. 
Minu arvates tasuks ettevõttel rohkem tähelepanu pöörata VIP klientidele, et nad jääksid ka edaspidi ettevõtte klientideks.

-----------------

--SAMM 5: EDASIJÕUDNUD: klientide järjestamine linnade kaupa
--Tuleb kasutada SQL-i window function'it ehk aknafunktsiooni RANK().
--Selle abil saab leida mitmendal kohal on klient oma linna teiste klientidega võrreldes, arvestades kogukäivet.
--Esimese päringu CTE-s on juba vajalikud andmed olemas. Muudan ainult lõplikku SELECT-osa.

WITH kliendi_kokkuvote AS (                              --Loon CTE kliendiandmete koondamiseks
    SELECT
        c.customer_id,                                   --Kliendi unikaalne ID
        c.first_name || ' ' || c.last_name AS nimi,      --Ühendan nime järgi
        c.city,                                          --Kliendi linn
        COUNT(s.sale_id) AS tellimuste_arv,              --Kliendi tellimuste arv
        SUM(s.total_price) AS kogukaive                  --Kliendi kogukulutus
    FROM customers c                                     --Võtan aluseks klientide tabeli
    JOIN sales s                                         --Ühendan klientide tabeliga müügitabeli
        ON c.customer_id = s.customer_id                 --Ühendan tabelid kliendi ID alusel
    GROUP BY                                             --Grupeerin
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
    CASE                                                  --Määran kliendile segmendi kogukulutuse põhjal
        WHEN kogukaive > 2500 THEN 'VIP'                  --Suurema kogukulutusega klient
        WHEN kogukaive > 500 THEN 'Regular'               --Keskmise kogukulutusega klient
        ELSE 'Uus'                                        --Ülejäänud uued kliendid
    END AS segment,                                       --Loon veeru nimega segment
    RANK() OVER (
        PARTITION BY city                                 --Alustan järjestamist igas linnas uuesti
        ORDER BY kogukaive DESC                           --Suurem kogukäive saab parema koha
    ) AS koht_linnas                                      --Kliendi järjestus oma linnas
FROM kliendi_kokkuvote                                    --Võtan andmed CTE'st
ORDER BY city, koht_linnas;                               --Järjestan tulemused linna ja koha järgi
--TULEMUSED:
--Lisaks kasutasin RANK() aknafunktsiooni, et järjestada kliente nende kogukäibe järgi oma linna sees. Tulemuseks sain iga kliendi kohta ka tema koha oma linna teiste klientide seas.
--Selleks kasutasin PARTITION BY city mis alustab järjestamist igas linnas uuesti, ning ORDER BY kogukaive DESC mis seab suurema kogukäibega kliendid ettepoole. 

