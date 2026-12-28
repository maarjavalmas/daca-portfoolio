# Week 6 - Andmelooga visualiseerimine

## Roll D - E-poe analüüs

**Projekt:** UrbanStyle - müügi, turunduse ja operatsioonide ülevaade  
**Minu roll:** Roll D - E-poe (Online) dashboard ja narratiiv  
**Tööriistad:** Power BI Desktop, Supabase / PostgreSQL, DAX

## Eesmärk

Minu ülesanne oli koostada UrbanStyle'i e-poe müügiandmete põhjal dashboard, mis annaks ülevaate e-poe käibest, tellimustest, kasvutempost ja toodete müügitulemustest.

Analüüsi eesmärk oli hinnata e-poe rolli ettevõtte müügikanalina, tuvastada olulisemad müügisuundumused ning tuua välja e-poe kasvupotentsiaal.

## Kasutatud andmed

Analüüsis kasutasin järgmisi andmetabeleid:

- `public sales` - müügiandmed, müügikanal, kuupäevad ja müügitulu
- `public products` - toodete nimed ja kategooriad

Analüüsis filtreerisin müügiandmed müügikanali järgi (`channel = 'online'`)

## Teostatud analüüs

Koostasin Power BI's e-poe dashboard'i, mis sisaldas järgmisi visualiseeringuid:

1. **E-poe kuukäive** - analüüsisin e-poe müügitulu muutumist kuude lõikes.
2. **TOP 5 toodet käibe järgi** - tuvastasin viis suurima müügituluga e-poe toodet.
3. **E-poe osakaal kogukäibest** - võrdlesin e-poe müügi osakaalu ettevõtte kogukäibega ning lisasin 40% eesmärgijoone.
4. **KPI-näitajad** - tõin välja e-poe kogukäibe, tellimuste arvu, keskmise tellimuse väärtuse ja käibe kasvumäära.

Lisaks koostasin juhtide kokkuvõtte ning andmeloo mille eesmärk oli esitada analüüsi tulemused arusaadavalt ja tuua välja nende äriline tähendus.

## Tulemused ja peamised tähelepanekud

**E-poe müügitulemused**

- E-poe kogukäive oli 2024. aastal 536210 eurot
- E-poe osakaal kogu müügikäibest oli 36,47%
- Tellimusi tehti kokku ligikaudu 1860
- Keskmine tellimuse väärtus oli 288,28 eurot
- Võrreldes 2023. aastaga kasvas e-poe käive 37,85%

**E-poe müügi trend**

- E-poe käive oli aasta jooksul erinevates kuudes üsna kõikuv
- Kõige suurem käive oli detsembris, ligikaudu 64700 eurot
- Üldiselt oli e-poe müük aasta jooksul kasvutrendis

**TOP 5 toodet**

- Suurima müügituluga toote käive oli ligikaudu 6700 eurot
- TOP 5 hulka kuulusid erinevad tooted, mille müügitulu oli üsna sarnane
- Kõige paremini müünud toodete põhjal saab näha millistele toodetele võiks e-poes rohkem tähelepanu pöörata

**E-poe osakaal kogukäibest**

- E-poe osakaal kogu müügikäibest oli 36,47%, mis jäi alla seatud 40% eesmärgi
- Oktoobris ületas e-poe osakaal 40% piiri
- See näitab, et e-poe osakaal võib teatud kuudel olla ka suurem kui seatud eesmärk

## Äriline järeldus ja soovitus

UrbanStyle'i e-pood on oluline ja kasvav müügikanal. Võrreldes eelmise aastaga suurenes e-poe käive 37,85% mis näitab digitaalse müügikanali tugevat kasvupotentsiaali.

Soovitan ettevõttel pöörata rohkem tähelepanu populaarsematele toodetele ja nende kättesaadavusele ning e-poe müügikogemuse arendamisele. Samuti võiks analüüsida kuidas suurendada keskmist tellimuse väärtust.

## Visualiseeringud

**Roll D - E-poe dashboard**

![Roll D – E-poe dashboard](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-6/week-6-group-work/DASHBOARD.png)

**E-poe ärilugu ja juhtide kokkuvõte**

![E-poe ärilugu](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-6/week-6-group-work/%C3%84RILUGU.png)

## Kasutatud tööriistad ja meetodid

- Power BI Desktop - e-poe andmete visualiseerimine ja dashboard'i koostamine.
- Supabase / PostgreSQL - müügi- ja tooteandmete allikas.
- DAX - mõõdikute ja arvutuste koostamine.
- Andmete filtreerimine - e-poe müügi eraldamine teistest müügikanalitest.
- Andmete visualiseerimine ja storytelling - tulemuste esitamine.
