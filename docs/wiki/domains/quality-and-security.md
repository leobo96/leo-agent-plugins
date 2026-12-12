# Qualità e sicurezza

Due verificatori indipendenti, fuori dal team di prodotto, controllano una modifica prima del rilascio. L’approvazione QA blocca il rilascio; quella di sicurezza è consultiva e arriva dopo QA per le modifiche rilevanti per la sicurezza.

## Cosa fa

Il team che costruisce una modifica non può dichiararla sicura da solo. QA verifica che la modifica sia testata, controllata e rilasciabile, e decide anche come si scrivono i test e come si sistema una CI che fallisce. La sicurezza verifica chi possiede ogni record, i dati personali nei log, gli header, le dipendenze e i secret. Sono due moduli ruolo separati che dipendono solo dal registry, quindi nessuno dei due conosce il team di prodotto. I loro gate sono il caso indipendenza dei due trasporti: sessione fresca o spawn, mai impersonati da chi ha prodotto o riparato il lavoro.

## Come è fatto

QA ha sette skill, chiamate `leo-qa-` più il compito, e la sicurezza ne ha due, chiamate `leo-security-` più il compito:

| Compito | Cosa copre |
|---|---|
| QA sign-off | Verifica indipendente prima della produzione; blocca il rilascio finché non è firmata |
| Test architecture rules | Scelta del livello di test, mock e spy, regole per Playwright e vitest |
| Test suite audit | Strategia, velocità della CI, test instabili, valutazione di un ampio insieme di test UI ed end-to-end |
| CI failure fixer | Diagnosi in parallelo di ogni shard che fallisce, correzione dei soli errori nuovi, verifica sulla CI |
| Debug, bug fix, verification | Indagare un bug, dimostrare un’affermazione, verificare prima di dire “fatto” |
| Journey walk | Percorrere ogni persona da ogni punto d’ingresso su uno stage rilasciato |
| Pre-launch sweep | Sweep UX dell’intera app prima del lancio: accessibilità, prestazioni, mobile, form, stati, temi |
| Security sign-off | Un via libera o un blocco consultivo dopo QA |
| Security pre-launch sweep | Proprietà dei dati, header e CORS, dati personali, dipendenze e secret |

Lo sweep pre-lancio vive in QA, che lo esegue come lane dell’agente QA raggiunta con l’alias launch-readiness. Scrivere codice sicuro è compito dell’ingegnere, quindi le regole di sicurezza per il codice stanno nel team di prodotto. Verificarlo è compito della sicurezza.

## Flussi

### Prima di rilasciare una modifica di tier M o L
1. QA approva.
2. Se sono cambiati autenticazione, proprietà dei dati, dati personali, header, integrazioni o dipendenze, approva anche la sicurezza.
3. Il tech lead controlla entrambi i verdetti prima di raggiungere la piattaforma per il rilascio; i gate si risolvono agli agenti QA e sicurezza, non alle loro skill.

### CI rossa
Il CI failure fixer legge i job falliti per il commit esatto tramite uno script, così una query fallita non viene mai scambiata per verde. Corregge solo gli errori nuovi e aspetta la conferma della CI.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-qa/skills/` e `plugins/leo-security/skills/`: le nove skill
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py`: il lettore della CI
- `plugins/leo-qa/evals/` e `plugins/leo-security/evals/`: i casi di attivazione
