# Vocabolario del repo

Le skill non nominano mai il branch, il tracker o i comandi di un repo. Nominano un concetto, come il branch base o il comando di typecheck, e ogni repo ne indica il valore una volta sola.

## Cosa fa

Gli stessi plugin servono più repo: un’app con un branch di staging, un piccolo sito con solo `master` e questo stesso repo di plugin. Una skill che dicesse “fai il merge in staging” sarebbe sbagliata ovunque altrove. Così le skill parlano per concetti, e ogni repo li riempie. Quando una skill ha bisogno di un concetto che il repo non ha definito, si ferma, chiede una volta e salva la risposta, così la domanda non viene mai ripetuta.

Il valore `n/a - <reason>` significa che il concetto qui non si applica; questo repo di plugin, per esempio, non ha un tracker né il monitoraggio degli errori. Gli hook trattano `n/a` come non impostato e ripiegano su impostazioni sicure, come proteggere `main` e `master` dal force-push.

## Come è fatto

```mermaid
flowchart TD
  table["Tabella dei concetti (leo-constitution)"] -->|definisce le chiavi| repo
  subgraph repo["Un repo"]
    hot["File di istruzioni, sezione Orchestrator"]
    cold[".claude/repo-values.json"]
  end
  setup["Script di setup"] -->|compila e verifica| repo
  repo --> hooks["Hook"]
  repo --> skills["Skill e agenti"]
```

I valori stanno in due posti. Le poche chiavi che servono a ogni sessione sono righe `- **Key:** value` sotto `## Orchestrator` nel file di istruzioni del repo. Il resto va in `.claude/repo-values.json`, che non viene caricato nel contesto. Quando entrambi definiscono una chiave vince il file di istruzioni, e i file si leggono nell’ordine `AGENTS.md`, `CLAUDE.md`, `.claude/CLAUDE.md`.

La tabella dei concetti in leo-constitution elenca ogni chiave con un esempio e le skill che la leggono. Aggiungere una chiave significa aggiungere la sua riga nella stessa modifica; un test fallisce se una chiave citata non ha la riga. I valori personali, come un profilo AWS, i nomi degli stage personali o lo schema dell’host di produzione, stanno nelle impostazioni personali e mai in un repo. Alcune chiavi opzionali rinominano le parole di capacità dell’harness per un singolo repo, come descritto in [Portabilità tra harness](harness-portability.md).

## Flussi

### Preparare un nuovo repo
1. Esegui `python3 scripts/setup/leo-setup.py` per la versione interattiva, oppure i suoi sottocomandi `scan` e `apply` da un agente.
2. Il setup si rifiuta di scrivere finché una chiave è vuota. Un concetto che non si applica riceve `n/a - <reason>`.
3. Le chiavi frequenti restano nel file di istruzioni; le nuove chiavi vanno nel file JSON.

### Una skill trova una chiave non definita
Si ferma, chiede una volta all’utente, salva la risposta nei valori del repo e continua.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-constitution/skills/leo-constitution-repo-concepts/references/concepts.md`: la tabella dei concetti
- `plugins/leo-guardians/hooks/leo-lib.sh`: le funzioni con cui gli hook leggono i valori
- `scripts/setup/leo-setup.py` e `scripts/setup/README.md`: il setup
- `tests/cases/19-repo-values-orchestrator-keys.sh` e `tests/cases/26-vocabulary.sh`: i controlli
- `docs/raw_sources/repo-values.md`: la fonte grezza
