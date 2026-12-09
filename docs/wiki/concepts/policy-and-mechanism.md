# Policy e meccanismo

Ogni skill tiene le regole in un file e comandi, flag e script in altri, così una modifica allo standard e una modifica agli strumenti non finiscono mai nello stesso diff.

## Cosa fa

Una skill è un insieme di istruzioni che un agente carica quando una situazione corrisponde alla sua descrizione. Col tempo due tipi di modifica colpivano lo stesso file: cambiava la regola (un nuovo standard) o cambiava il comando (un nuovo flag, uno strumento rinominato). Mescolarli rendeva le skill lunghe, difficili da rivedere e facili da rompere senza accorgersene. Il repo risponde con una regola: **una regola e il comando che la applica non stanno mai nello stesso file.**

Esistono tre tipi di skill, ognuno con uno scheletro fisso:

| Tipo | Scopo | Forma |
|---|---|---|
| Regole | Convenzioni sempre valide, come TypeScript o React | Argomento, ambito in una riga, poi regola, motivo e come verificarla |
| Procedura | Fare qualcosa in ordine, come rilasciare o sistemare la CI | Precondizioni, protezioni, passaggi numerati, formato del report |
| Audit | Un report in sola lettura, come un audit di convenzioni o della suite di test | Ambito, controlli numerati con evidenze, formato del report; non modifica mai |

## Come è fatto

```mermaid
flowchart TD
  skill["SKILL.md: regole, consenso, contratto di output"]
  skill -->|rimanda a| refs["references/: comandi in ordine"]
  skill -->|rimanda a| scripts["scripts/: codice testabile"]
  scripts --> evals["eval/: controlli di sintassi e comportamento"]
```

La divisione esiste perché una modifica alla policy non possa rompere gli strumenti, e una modifica agli strumenti non possa cambiare di nascosto ciò che l’agente può fare. Riduce anche la parte sempre caricata: il CI failure fixer è sceso da 9,6 KB a 5,5 KB quando i suoi comandi sono stati spostati fuori. E uno script fallisce in modo evidente con un codice di uscita, mentre un comando incollato nel testo fallisce in silenzio.

La regola pratica è semplice. Se puoi scriverlo come regola, va in `SKILL.md`. Se è un comando, un flag, una query o un id, va in `references/` o `scripts/`. Gli script stanno nella cartella `scripts/` della skill, non in un `bin/` condiviso, così i loro percorsi sono relativi alla skill e funzionano allo stesso modo in ogni harness.

Alcuni vincoli tengono le skill oneste. Quando due file sembrano aver bisogno della stessa regola, uno dei due deve essere un rimando, e un test lo verifica per le regole principali. Il frontmatter è rigido: `name` coincide con la cartella, e `description` inizia con “Use when” e non è mai tra virgolette, quindi un due punti al suo interno va riformulato. Un `SKILL.md` resta intorno alle 100 righe e sotto i 9,5 KB, un limite verificato da un test; il materiale lungo o condizionale passa in `references/`, a un solo livello di profondità. Lo stesso principio vale tra plugin: una skill non nomina mai la skill di un altro plugin, ma usa parole semplici, e ogni plugin elenca ciò che gli serve in una skill delle dipendenze generata.

## Flussi

### Aggiungere una skill
1. Scegli il tipo e copia il suo scheletro da `docs/raw_sources/contributing/skill-skeletons.md`.
2. Scrivi `SKILL.md` e sposta i comandi in `references/` o `scripts/`.
3. Elenca la skill in `docs/raw_sources/skills.md`, e aggiungi uno script in `eval/` e i casi di attivazione in `evals/`.
4. Esegui `bash tests/run.sh`.

### Rifattorizzare una vecchia skill
La skill leo-dev-ex-skill-policy-exec-refactor sposta i meccanismi fuori da una skill senza cambiarne le regole.

### Cosa ha trovato uno stress test
L’audit del 30 novembre 2026 ha letto le skill principali e ha trovato regole scritte due volte e in disaccordo: regole sui commenti, soglie di astrazione e la formulazione “piano prima del codice”. Quei conflitti sono il motivo per cui “una sola sede per regola” è diventato un test.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `ARCHITECTURE.md`, decisioni 1 e 2: il ragionamento completo
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/`: l’esempio di riferimento, con un file di policy, tre reference e uno script
- `tests/cases/21-one-home-per-core-rule.sh` e `tests/cases/22-size-budgets.sh`: i controlli citati sopra
- `docs/raw_sources/contributing/skill-skeletons.md` e `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`: le fonti grezze
