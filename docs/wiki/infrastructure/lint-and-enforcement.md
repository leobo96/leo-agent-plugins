# Lint e applicazione delle regole

Le regole verificabili da una macchina diventano regole lint con fixture che devono e non devono corrispondere, e una mappa generata collega ogni regola lint e ogni hook alla skill che enuncia la stessa regola a parole.

## Cosa fa

Una regola che esiste solo a parole viene seguita quasi sempre. Una regola controllata da un linter viene seguita sempre, in ogni repo, da persone e agenti. Il repo trasforma le regole meccaniche, come niente cast `as`, niente scan su DynamoDB, niente spaziature Tailwind grezze e niente attese fisse nelle specifiche Playwright, in regole lint distribuite con i plugin. La mappa dell’applicazione tiene onesti testo e lint: mostra quali regole sono enunciate in una skill, quali esistono solo come lint e quali solo come hook.

## Come è fatto

```mermaid
flowchart TD
  skill["Regola enunciata in una skill"] -->|la skill di applicazione propone| grit["Regola Grit e fixture"]
  grit --> map["Mappa dell’applicazione"]
  hooks["Collegamento degli hook"] --> map
  map -->|verificata| test["Suite di test"]
```

Ci sono circa 60 regole, scritte in GritQL per il linter Biome, un file ciascuna. Nel repo di destinazione sono limitate per percorso negli override di Biome, così test UI, file che non sono test e file di token possono esserne esclusi.

La mappa marca ogni regola come enunciata in una skill, solo-lint o solo-hook. Solo-lint va bene per una forma di codice ristretta; una regola ampia va enunciata anche in una skill, così chi programma sa perché esiste. La mappa è generata da `scripts/leo-enforcement-map.py` e non va mai modificata a mano. La sua modalità `--check` fallisce quando una regola non ha una voce, quando una skill non contiene più la frase chiave di una regola, o quando il file non è aggiornato.

Le regole vengono dagli audit di copertura delle regole backend e frontend di Plannix, che le hanno marcate come coperte, parziali o mancanti, e hanno segnalato quelle meccaniche che nulla applicava. Ogni candidata meccanica è diventata una regola Grit, oppure è stata marcata solo-hook quando richiede un ambito di percorso o di contenuto.

## Flussi

### Aggiungere una regola lint
1. La skill leo-dev-ex-find-enforcement-opportunities misura le occorrenze e propone il modo più economico di applicarla.
2. Scrivi il file `.grit` e le sue fixture, ed enuncia la regola nella skill a cui appartiene.
3. Rigenera la mappa, poi esegui `bash tests/run.sh <biome-binary>`, che esegue anche i controlli Grit.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-guardians/biome-plugins/`: le regole, le loro fixture e un README
- `scripts/leo-enforcement-map.py` e `docs/raw_sources/enforcement.md`: il generatore e la mappa
- `tests/cases/17-rule-to-enforcer-map.sh` e `18-grit-rules.sh`: i controlli
- `docs/raw_sources/coverage/`: gli audit da cui vengono le regole
