# Hook di guardia

Script di shell registrati sugli eventi di sessione e degli strumenti bloccano gli errori costosi e chiedono conferma prima delle chiamate rischiose, così una regola che non va mai violata non dipende dalla memoria del modello.

## Cosa fa

La maggior parte delle regole sta nelle skill, e l’agente le segue. Alcuni errori sono così costosi, o così frequenti, che il repo li impedisce nel momento in cui l’agente prova a eseguire un comando. Un hook vede il comando prima che parta e lo consente, lo blocca con una motivazione, oppure chiede a te. Gli hook leggono il vocabolario del repo, quindi “branch protetto” significa i branch base, di integrazione e di rilascio di questo repo. In un repo che non ne definisce nessuno, ripiegano su `main` e `master` oppure restano inattivi.

## Come è fatto

Gli script di guardia stanno nel plugin leo-guardians. Il plugin non li collega da solo: l’installatore delle impostazioni li registra nelle tue impostazioni a partire da `hooks.settings.json`, risolvendo il percorso di ogni script su questa copia del repo. Qui sono raggruppati per momento di esecuzione.

### All’avvio di una sessione
Il controllo dei prerequisiti segnala cosa manca al repo. All’avvio non vengono iniettate regole: le regole stanno nelle skill, e il prompt dell’agente tech lead contiene la mappatura dell’harness.

### Prima di un comando di shell
| Guardia | Decisione |
|---|---|
| Git footguns | Blocca `git add -A`, `git add .` e `git stash` |
| Force push | Blocca force-push o cancellazione dei branch di lunga durata, e `--no-verify` |
| Merge CI gate | Blocca `gh pr merge` finché i controlli sono in corso o falliti |
| Worktree remove | Richiede la forma in background di un `rm -rf` su un worktree |
| Prod curl and pkill | Chiede conferma prima di scritture `curl` in produzione; nega `pkill` e `killall` |
| Test invocation | Blocca esecuzioni di test in modalità watch che non terminano mai |
| AWS and Stripe | Chiede conferma prima di verbi `aws` distruttivi e scritture live su Stripe |

### Intorno alle modifiche ai file
Prima di una modifica, la guardia dei lockfile chiede conferma prima di cambiare un lockfile o una migrazione già nel repo. Dopo una modifica, il controllo dei prerequisiti dice all’agente di creare prima un prerequisito mancante, e la guardia delle soppressioni avvisa quando la modifica aggiunge una soppressione di lint o di tipo.

### Dopo un push, e alla fine di un turno
Dopo un push, un hook stampa il commit e il modo giusto per cercarne la CI. Quando un turno finisce con una domanda, l’hook di stop richiede che la domanda passi dallo strumento per chiedere all’utente.

Ogni guardia legge un payload JSON dallo standard input e risponde con uscita 0 per consentire, uscita 2 e una motivazione per bloccare, oppure una piccola decisione JSON per chiedere, negare o aggiungere contesto ([Portabilità tra harness](../concepts/harness-portability.md)). Una libreria condivisa interpreta l’input e legge i valori del vocabolario, trattando `n/a` come non impostato. Quando un repo contiene una copia del plugin e il plugin è anche installato, la copia si fa da parte così un hook non scatta mai due volte.

## Flussi

### Un comando bloccato
1. L’agente esegue `git add -A`.
2. La guardia esce con 2 e il messaggio “stage explicit paths”.
3. L’agente riprova con percorsi espliciti. Un rifiuto è una correzione, non un motivo per chiedere a te.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-guardians/hooks/hooks.settings.json` e `scripts/setup/leo-install-settings.py`: il collegamento e il suo installatore
- `plugins/leo-guardians/hooks/guards/`: uno script per guardia, ognuno con un `.md` che lo spiega
- `plugins/leo-guardians/hooks/leo-lib.sh` e `leo-guard-contract.md`: la libreria e il contratto
- `tests/cases/11-git-and-workflow-guards.sh` e `12-shared-hook-scripts.sh`: i controlli
