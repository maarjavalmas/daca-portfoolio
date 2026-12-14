# Week 5 – Visualiseerimise disain

## Roll C – Operatsioonide analüüs

**Projekt:** UrbanStyle - müügi, turunduse ja operatsioonide ülevaade  
**Minu roll:** Roll C - Operations Dashboard  
**Tööriistad:** Power BI Desktop, Supabase / PostgreSQL, DAX

## Eesmärk

Minu ülesanne oli koostada operatsioonide dashboard mis annaks ülevaate UrbanStyle'i müügitulust kaupluste ja müügikanalite lõikes ning ettevõtte laoseisude olukorrast.

Dashboard'i eesmärk oli aidata operatsioonide eest vastutaval töötajal märgata müügi ja laovarudega seotud olulisemaid suundumusi ning võimalikke probleeme.

## Kasutatud andmed

Analüüsis kasutasin järgmisi andmetabeleid:

- `sales` – müügiandmed ja müügitulu
- `products` – toodete ja tootekategooriate info
- `inventory` – toodete laoseisud ja tellimispunktid

## Teostatud analüüs

Koostasin Power BI-s kolm diagrammi:

1. **Müük kaupluste lõikes** – võrdlesin müügitulu Tallinna, Tartu, Pärnu ja Online-müügikanali vahel.
2. **Laoseisude jaotus kategooriate järgi** – võrdlesin laokoguseid erinevates tootekategooriates.
3. **Laoseisu olukord** – võrdlesin olemasolevaid laokoguseid toodete tellimispunktidega ning eristasin madala laoseisuga kirjed.

Müügiandmetes kasutasin DAX-i abil arvutatud müügikoha kategooriat, et liigitada tühja asukohaväljaga müügikirjed Online-müügi alla. Laoseisu staatuse määramiseks kasutasin DAX-i arvutatud veergu, mis eristas madala ja piisava laoseisuga kirjeid.

## Tulemused ja peamised tähelepanekud

**Müük kaupluste ja müügikanalite lõikes**

- Tallinn moodustas ligikaudu 37,5% kogumüügist ehk 1,09 miljonit eurot
- Online-müügi osakaal oli 34,8% ehk ligikaudu 1,01 miljonit eurot
- Tallinna ja Online-müügi tulemused olid väga lähedased

**Laoseisude jaotus kategooriate järgi**

- Suurim laokogus oli meeste riiete kategoorias - 101 277 ühikut
- Väikseim laokogus oli aksessuaaride kategoorias - 50 125 ühikut
- Kategooriate võrdlus aitab hinnata varude jaotumist

**Laoseisu olukord**

- 1174 laokirjet olid piisava laoseisuga
- 216 laokirjet olid madala laoseisuga ehk nende kogus jäi alla tellimispunkti
- Madala laoseisuga kirjed tõin diagrammil eraldi oransi värviga esile, et võimalikud probleemkohad oleksid kiiresti märgatavad

## Äriline järeldus ja soovitus

Tallinn ja Online on ettevõtte kaks kõige olulisemat müügikanalit kuna nende müügitulemused on väga lähedased, tuleks jälgida mõlema kanali müüki ja tagada piisav kaubavaru.

Laoseisu analüüs näitas, et 216 laokirjet vajavad täiendavat kontrolli. Soovitan kontrollida nende toodete laoseisu ning hinnata kas on vaja kaupa juurde tellida ning samuti tasub jälgida varude jaotumist tootekategooriate vahel.

## Visualiseering

![Roll C – Operations Dashboard](https://github.com/maarjavalmas/daca-portfoolio/blob/main/week-5/week-5-group-work/DASHBOARD_GROUP_WoRK.png)

## Kasutatud tööriistad ja meetodid

- Power BI Desktop – andmete visualiseerimine ja dashboard'i koostamine.
- Supabase / PostgreSQL – andmete allikas.
- DAX – arvutatud veergude loomine ja andmete kategoriseerimine.
- Andmete võrdlemine ja äritõlgenduste koostamine.
