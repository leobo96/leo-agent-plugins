# Piattaforma e rilascio

Il release manager si occupa di tutto ciò che sta tra “il codice è stato rivisto” e “gira in produzione”: controlli sulle PR, verdetti di merge, rilascio, promozione tra branch di lunga durata, back-port, rebase e operazioni sugli stage.

## Cosa fa

Il rilascio è il punto in cui i piccoli errori costano cari: fare merge con la CI rossa, fare force-push su un branch condiviso, dimenticare un back-port. Il ruolo di piattaforma trasforma questi passaggi in procedure con condizioni di arresto. Legge il modello dei branch del repo dal vocabolario (branch base, di integrazione e di rilascio), così le stesse skill servono un repo con un flusso di staging e uno con solo `master`.

## Come è fatto

```mermaid
flowchart TD
  pr["PR pronta"] --> hygiene["Controllo di igiene"]
  hygiene --> gate{"Merge gate"}
  gate -->|merge automatico| ship["Rilascio: squash-merge, pulizia"]
  gate -->|revisione umana o stop| human["Chiedi alla persona indicata"]
  ship --> backport["Back-port verso integrazione"]
  ship --> promote["PR di promozione in bozza"]
```

Il plugin di piattaforma ha dodici skill, ognuna chiamata `leo-platform-` più il compito:

| Compito | Quando usarla |
|---|---|
| Preflight checks | Iniziare o rilasciare un ticket: lavoro sovrapposto, base non aggiornata, account cloud, proprietà del worktree |
| PR hygiene gate | Prima di aprire o aggiornare una PR; segnala e non corregge nulla |
| Merge gate | Una PR ha bisogno di un verdetto: merge automatico, revisione umana o stop |
| Hotfix | Correggere in produzione fuori dal flusso normale |
| Ship | Fare il merge e pulire; i tier M e L richiedono il verdetto del merge gate e l’approvazione QA |
| Promote | Aprire la PR di promozione in bozza tra branch di lunga durata, con un changelog per issue del tracker |
| Backport | Riportare la base nel branch di integrazione dopo uno squash, un hotfix o un rilascio |
| Retarget branch | Fare il rebase di una PR in conflitto, o spostarla su un’altra base in sicurezza |
| Git flow release | Qualsiasi operazione git: commit, branch, worktree, comandi distruttivi |
| Persisted schema migration | Cambiare una forma salvata, con una migrazione in più PR e controlli sicuri per il deploy |
| SST stage ops | Rimuovere un export CloudFormation o un secret non collegato, o cancellare uno stage temporaneo |
| Satellite app linking | Una nuova web app compagna con indirizzo e accesso propri per ogni stage |

## Flussi

### Rilasciare una PR
1. Controlli preliminari, poi il controllo di igiene.
2. Approvazione QA, e approvazione di sicurezza quando serve. Le skill di sign-off non sono note alla piattaforma: le nomina il manager nell’istruzione.
3. Il merge gate dà il suo verdetto, e la skill di rilascio fa il merge.
4. Back-port, apertura della PR di promozione in bozza, aggiornamento del tracker.

### Hotfix
Gli hotfix sono di product ops ([Product ops](product-ops.md)); ognuno termina con un back-port qui.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-platform/agents/leo-platform.md` e `plugins/leo-platform/skills/`: l’agente e le sue skill
- `plugins/leo-admin/commands/`: i comandi slash per rilascio, promozione, back-port e retarget
- `plugins/leo-guardians/hooks/guards/leo-guard-force-push.sh` e `leo-merge-ci-gate.sh`: le protezioni degli hook
