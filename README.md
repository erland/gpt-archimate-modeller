# ArchiMate Modeller

Ett ZIP-baserat verktygs- och GPT-paket för att skapa, underhålla, analysera och exportera Enterprise Architecture-modeller med **ArchiMate 3.2** som semantisk kärna och **YAML som source of truth**.

## GPT Byggaren 1.7.1: separat ArchiMate Engine ZIP

Utöver sex runtimepaket och det genererade projektpaketet byggs nu en **åttonde ZIP-artefakt**: `archimate-modeller-engine-<version>.zip`. Engine är en fristående Python-runtime med kanoniska skript, schemas, metamodell, projektmallar, CLI, `requirements.txt` och `selftest.py`. Den kräver inte ett installerat plugin eller en MCP-server.

```bash
python -m pip install -r requirements.txt
python archimate_engine.py selftest
python archimate_engine.py --help
```

Chat, Plugin och OpenCode kan använda Skill-skript där exekvering stöds; Engine ZIP är det dokumenterade alternativet när skripten inte kan köras direkt i värden. Att bifoga ZIP-filen aktiverar inte automatiskt verktyg. Se `engine/README.md` och `docs/runtime-parity-1.6.33.md`.

Tidigare avsnitt om GPT Byggaren 1.5 nedan är historiska och beskriver inte den aktuella 1.7.1-distributionen.

## För användare

Börja här:

- [Användardokumentation](docs/user/index.md)
- [Snabbstart](docs/user/quickstart.md)
- [Felsökning](docs/user/troubleshooting.md)

Normal arbetsmodell:

```text
projekt-ZIP
→ GPT analyserar/ändrar
→ validering
→ komplett nytt projekt-ZIP
```

Du behöver normalt inte köra Python-skripten själv.

## Viktiga principer

- ArchiMate är semantisk kärna.
- YAML är canonical arbetsformat.
- Stable IDs bevarar objektidentitet över tid.
- Evidence, provenance och confidence hålls explicit.
- Fakta, inferenser och planerad framtid hålls isär.
- Modell, query, report och view är separata.
- Konflikter och dubbletter löses explicit; ingen tyst merge.
- Baseline/target/transition återanvänder samma objekt-ID:n.
- `MODEL-INDEX.json` är endast en deriverad cache.
- Ett ändrat projekt levereras som ett komplett validerat ZIP.

## Funktioner

Paketet stödjer bland annat:

- full grundläggande ArchiMate-modellering,
- organisationsegna extensions och specializations,
- evidence/source/reference,
- safe change sets och versionshistorik,
- queries och rapporter,
- draw.io och Mermaid views,
- ArchiMate Model Exchange export och staging-import,
- issues/observations,
- baseline/target/transition,
- time/lifecycle,
- impact analysis,
- model quality report,
- robust/deterministisk ZIP-hantering,
- derived model index för stora projekt,
- automatiserade tester och LLM-evals.

## För utvecklare

Börja med [utvecklardokumentationen](docs/developer/index.md).

Tekniska contracts finns därefter under `schemas/`, `scripts/`, `tests/`, `package/`, `metamodel/` och `knowledge/`.

Aktuell utvecklingsstatus: [STATUS.md](STATUS.md)

Ändringshistorik: [CHANGELOG.md](CHANGELOG.md)

## Paketversion och release

Nästa distributionsversion: **1.6.0**. EA-projektformatet förblir 0.2.
GitHub Actions bygger sex jämbördiga runtimepaket från samma kanoniska källor:

- Chat ZIP
- Claude Projects (textbaserat; skriptexekvering värdberoende)
- Claude Skills
- Claude Plugin (fyra domänskills och `/archimate-modeller:start`)
- OpenCode
- OpenAI Plugin

Dessutom byggs komplett projekt-ZIP och en separat ArchiMate Engine ZIP.
`gpt-project.yaml` styr aktuella mål; den historiska 1.5-registryfilen används endast av äldre verktyg.
GitHub Release-taggen styr artefakternas version. Bygget verifierar exakt åtta ZIP-filer, leveransmanifest och SHA-256.
Se [migrationsplanen](docs/gpt-builder-1.7.1-migration.md) och [status](STATUS.md).
Custom GPT ingår inte i nuvarande distributioner.

## Historik: GPT Byggaren 1.5 runtime migration

Projektet är migrerat till GPT Byggaren 1.5.0 utan att ändra canonical ArchiMate-beteende, projektformat eller stabil produktversion.

Projektet har fem aktiva peer runtimes: Chat ZIP, Custom GPT, Claude Projects, OpenCode och OpenAI Plugin. Plugin är `equivalent_runtime_dependent`: full canonical mutation, validation och Project ZIP packaging kräver filesystem write, persistent workspace, archive I/O och kompatibel Python code execution.

Se:
- [`docs/gpt-builder-1.5-runtime-migration.md`](docs/gpt-builder-1.5-runtime-migration.md)
- [`docs/openai-plugin-1.5-assessment.md`](docs/openai-plugin-1.5-assessment.md)
- [`migration-status-1.5.yaml`](migration-status-1.5.yaml)

CI och release använder samma 1.5-kontrakt och registry-driven exact asset selection.

## Real EA pilot

Step 45 har genomförts mot en verklig större EA-modell. Pilotresultat och identifierade
format-/rapportproblem finns i [`docs/real-ea-pilot-step45.md`](docs/real-ea-pilot-step45.md).

## Format 0.2

Step 46 har reviderat projektformatet utifrån real-EA-piloten. Nya projekt skapas som
format 0.2; format 0.1 kan fortfarande läsas. Viktiga ändringar är controlled impact themes,
normaliserad quality scoring, aggregerade relationship-coverage warnings, bredare
capability-realization och bounded query tool output.

Se [`docs/format-revision-step46.md`](docs/format-revision-step46.md).

## Bakåtkompatibilitet 0.1 → 0.2

Step 47 har infört explicit migration `MIG-000002`. Format 0.1 kan fortsatt läsas och
migreras deterministiskt till 0.2 via compatibility/plan/preview/apply. Befintliga
impact-theme-register bevaras; projekt utan sådant register får en tom controlled registry.

Se [`docs/project-migration.md`](docs/project-migration.md).

## v1.0.0

Step 48 slutför produktplanen 48/48. v1.0.0 låser format 0.2 som write-target,
behåller läsning av format 0.1 med explicit `MIG-000002`, och publicerar fem
runtime-distributioner från samma canonical contracts.
