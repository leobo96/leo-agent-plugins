# DevEx

DevEx migliora gli agenti stessi e la salute del codice. Trasforma i commenti di revisione in regole, trova regole che un linter potrebbe applicare, porta raccolte di regole dentro le skill, accorcia i testi e analizza le sessioni per trovare le domande che l’agente dovrebbe smettere di fare.

## Cosa fa

Gli agenti migliorano quando migliorano le loro regole. DevEx è il ruolo che modifica le regole: aggiunge una regola alla skill giusta, colloca una nuova skill nel plugin giusto e verifica che una skill sia abbastanza generica per ogni repo. Guarda anche il codice dall’esterno del lavoro di prodotto: salute del monorepo, disordine e tracciamento analytics. Un revisore separato, in sola lettura, controlla le sue modifiche massive alla ricerca di residui.

## Come è fatto

Il plugin DevEx ha otto skill, chiamate `leo-dev-ex-` più il compito:

| Compito | Cosa fa |
|---|---|
| Add skills to organization | L’unica porta di ingresso della conoscenza, con quattro modi per tipo di input: colloca una skill nel plugin e nel ruolo giusti, piega un corpus di regole nelle reference, estrae conoscenza da un pacchetto esterno riformulandola con attribuzione, aggiunge una regola singola come punto elenco, anche dai commenti di revisione delle PR |
| Find enforcement opportunities | Trova regole che una regola lint o un hook potrebbe applicare; produce solo un report |
| Skill policy and exec refactor | Sposta i meccanismi fuori dal file di regole di una skill ([Policy e meccanismo](../concepts/policy-and-mechanism.md)) |
| Cut text | Accorcia un testo senza perdere fatti |
| Session prompt audit | Trova le domande a cui l’utente risponde sempre allo stesso modo |
| Command to skill alias | Trasforma un comando in una skill più un comando alias |
| Monorepo health check | Typecheck, risoluzione delle dipendenze, lockfile, export dei workspace |
| Repo declutter cleanup | Gli esploratori trovano il disordine, tu scegli, e piccoli lotti verificati arrivano tramite una PR in bozza |
| Analytics tracking audit | Pianifica, implementa o verifica il tracciamento analytics di un flusso |

Il lavoro lo fanno due agenti. L’agente DevEx modifica; il revisore DevEx legge soltanto, cercando istanze rimaste o mascherate dopo una riscrittura massiva.

## Flussi

### Un commento di revisione diventa una regola
1. La skill leo-dev-ex-add-skills-to-organization, nel modo regola singola, sceglie la skill e la sezione di destinazione, e mostra una prova a secco.
2. Modifica il sorgente del plugin e la copia del repo, e non fa mai commit.
3. Se una macchina può verificare la regola, la skill sull’applicazione propone una regola lint ([Lint e applicazione delle regole](../infrastructure/lint-and-enforcement.md)).

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-dev-ex/agents/` e `plugins/leo-dev-ex/skills/`: i due agenti e le loro skill
- `docs/raw_sources/coverage/` e `docs/raw_sources/personal-import/`: le raccolte di regole già incorporate
