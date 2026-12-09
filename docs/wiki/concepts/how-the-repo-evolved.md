# Come si è evoluto il repo

Un plugin personale di programmazione, con il primo commit il 3 novembre 2026, è diventato quattordici plugin basati sui ruoli entro il 9 dicembre. Ecco la breve storia, perché nomi e cartelle abbiano senso.

## Cosa fa

Chi arriva trova nomi, cartelle e ruoli che si capiscono solo sapendo come ci si è arrivati. Ogni passaggio qui sotto ha una fonte grezza con tutti i dettagli. Quei documenti restano come sono stati scritti e non vengono aggiornati; i report di importazione e di copertura non hanno date proprie, quindi compaiono come non datati.

## Come è fatto

| Quando | Passaggio |
|---|---|
| 3 nov | Primo commit |
| Non datato | Importazione delle regole personali, poi audit di copertura |
| 30 nov | Stress test delle skill |
| 1 dic | Pulizia della navigazione |
| 7 dic | Plugin basati sui ruoli e stato obiettivo dell’organigramma |
| 8 dic | Portabilità tra harness e wiki |

Tutto è partito da un’importazione. Le istruzioni personali di Leo, un file di regole di Plannix e 171 memorie di feedback sono state smistate in skill: 91 regole solo dalla prima importazione, portate togliendo i dettagli legati a una macchina. Le regole legate a una sola app sono rimaste nel repo di quell’app.

Poi sono arrivati gli audit di copertura. Ogni regola backend e frontend di Plannix è stata confrontata con le skill e marcata come mancante, parziale o coperta. Le regole verificabili da una macchina sono diventate regole lint Grit con fixture, oppure sono state marcate solo-hook quando servono un ambito di percorso o di contenuto.

Il 30 novembre uno stress test ha letto 48 skill e ha trovato contraddizioni, e divergenze tra il plugin e vecchie copie nella cartella home dell’utente. Da qui è nato il test “una sola sede per regola” descritto in [Policy e meccanismo](policy-and-mechanism.md).

Il 7 dicembre le skill sono state raggruppate in sette gruppi, poi divise in plugin che rispecchiano i ruoli aziendali: prodotto, QA, sicurezza, piattaforma, product ops, DevEx, il bibliotecario e le soft skill. Ogni nome di skill ora porta il suo plugin. Lo stesso giorno l’organigramma ha fissato lo stato obiettivo: il tech lead al livello 2 e l’head of product come unico canale dentro il team di prodotto ([Modello organizzativo](org-model.md)). Un’analisi delle lacune ha associato ogni passaggio del diagramma dei casi d’uso a una skill come coperto, parziale o mancante, e ha portato a nuove skill come la revisione PM e il merge gate.

Il 9 dicembre i plugin sono stati resi indipendenti. Un plugin è un modulo e cita solo se stesso; ciò che gli serve da un altro lo dichiara in una skill delle dipendenze, con alias generici. leo-constitution non dipende da nessuno, i collaboratori dipendono solo da lei e da leo-soft-skills, e solo il tech lead li conosce tutti. leo-composition-root elenca quale plugin offre cosa, i cicli sono stati eliminati con un test, e leo-prodops è diventato leo-prod-ops.

## Flussi

### Rinominare qualsiasi cosa
Skill, plugin, comandi e marketplace si rinominano tutti allo stesso modo. Aggiungi una riga a `scripts/leo-renames.tsv`, poi esegui `python3 scripts/leo-apply-renames.py <paths>` qui e in ogni repo che include una copia dei plugin. Un test fallisce per ogni rinomina non applicata.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `CHANGELOG.md`: ogni modifica dalla divisione in poi
- `scripts/leo-renames.tsv` e `scripts/leo-apply-renames.py`: il dizionario delle rinomine e il suo strumento
- `docs/raw_sources/personal-import/` e `docs/raw_sources/coverage/`: l’importazione e gli audit
- `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`: lo stress test
- `docs/raw_sources/REORGANIZATION_PROPOSAL.md`, `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md` e `docs/raw_sources/skill-use-case-gap-analysis.md`: la riorganizzazione
