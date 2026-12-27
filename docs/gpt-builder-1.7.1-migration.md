# Migrering till GPT Byggaren 1.7.1

1. Inventera huvudgren och befintlig 1.6.33-profil.
2. Bevara fyra modulära skills, domänkontrakt och resurser; aktivera Claude Plugin som sjätte distributionsmål.
3. Använd versionslåst originalmotor 1.7.1. Behåll separat ArchiMate Engine med dess etablerade CLI, layout och självtest.
4. Bygg sex distributioner, projekt-ZIP och ArchiMate Engine; kontrollera start-routing, resursisolering och versionsmatchade länkar.
5. Samordna CI, release, README och status. Äldre 1.5- och 1.6.33-skript bevaras som historiskt stöd och domänkontroller tills de kan tas bort utan regressionsrisk.
6. Verifiera lokalt, därefter GitHub CI och verkliga värdmiljöer. Ingen publicering utan godkänd CI och releasebeslut.

## Verifieringsresultat

Lokal 1.7.1 originalmotor godkänd, canonical lint 0 fel / 3 fixture-varningar, 13/13 domäntester. Samtliga sex runtimearkiv strukturellt godkända; fem extraherade skriptbaserade runtimepaket klarar projektlivscykel, modelländring och analys/import/export. Claude Project är textbaserad och verklig värdacceptans har inte körts. Separat ArchiMate Engine självtest och samtliga åtta arkiv/checksummor godkända.

Äldre schema tillåter inte nyckeln skills.resource_policy; befintlig resurslista per skill bevaras och testas med faktisk arkivinspektion. Canonical generated-delivery-gate för nya, motorinstallerade projekt är därför inte tillämplig på denna externa motorprofil.
