# Modello organizzativo

I sedici plugin riproducono una piccola software house a stella. Un tech lead dimensiona e smista ogni modifica, raggiunge ogni ruolo direttamente impersonandolo di default, e QA, sicurezza, piattaforma e product ops stanno al fianco del team di prodotto come verificatori e operatori indipendenti.

## Cosa fa

Quando chiedi una modifica a un agente, non fa tutto da solo. Si comporta come un’azienda con dei ruoli. Un tech lead decide quanto è grande la modifica e chi deve farla. Un team di prodotto trasforma le idee in specifiche, design e codice. Verificatori indipendenti approvano prima di qualsiasi rilascio. Ogni ruolo ha un solo compito e un insieme fisso di skill, così un revisore non valuta mai il proprio lavoro e un designer non scrive mai codice di produzione.

Una regola dà forma a tutto il resto: **i collaboratori non si conoscono tra loro.** Il PM non manda lavoro al designer, un revisore non manda correzioni al programmatore, e il plugin della piattaforma non sa che esiste una skill di QA. Ognuno conosce solo il proprio plugin e le regole condivise, e riporta al tech lead, che decide chi agisce dopo.

## Come è fatto

Ogni plugin è un modulo di uno di tre tipi. Nei moduli ruolo (tech lead, prodotto, QA, sicurezza, piattaforma, product ops e DevEx) l’agente è l’interfaccia: chi chiama dichiara un intento, per esempio “quality gate”, e l’alias nel registry lo risolve all’agente del ruolo, mai a una sua skill. Le skill sono l’implementazione privata del ruolo, raggiunte attraverso le lane che il suo agent file dichiara. Nei moduli libreria (shared, adapters, registry, comms, admin, librarian, copywriter e visual) non c’è nessuna facciata agente: l’interfaccia è la skill, la porta o il comando che l’alias nomina. leo-guardians è il caso enforced: hook e regole lint che agiscono da soli e non espongono niente da chiamare.

La stessa interfaccia di ruolo ha due trasporti. Impersonare è il default: il tech lead risolve l’intento nel registry, carica solo la skill della lane più quelle sempre attive del ruolo, adotta il suo contratto e chiude con il suo report. Spawnare un subagent è l’eccezione motivata, solo per indipendenza, parallelismo reale, protezione del contesto o restrizioni di tool che l’harness deve imporre. Un revisore o un gate non è mai impersonato dalla sessione che ha prodotto il lavoro che giudica.

```mermaid
flowchart TD
  router["Tech lead (leo-ctpo)"]
  router -->|impersona o spawna| product["Team di prodotto<br/>PM, design, eng e revisori"]
  router -->|impersona o spawna| pillars["QA, sicurezza, piattaforma, product ops"]
  registry["Registry: alias, intento → agente o skill"] -.-> router
  guardians["leo-guardians (enforced)"] -.->|hook e lint| router
```

L’organizzazione ha tre livelli. Al primo stanno le librerie e gli enforced: leo-comms e leo-librarian per comunicazione e documentazione, leo-guardians per hook e lint. Il secondo livello è il tech lead, leo-ctpo, che dimensiona ogni modifica come tier S, M o L e la smista. Il terzo livello sono i ruoli di prodotto più i collaboratori indipendenti: QA, sicurezza, piattaforma e product ops. QA e sicurezza restano fuori dal team di prodotto, così il team che costruisce una modifica non la approva mai. Fuori dai livelli stanno DevEx, che è un ruolo, e le librerie shared, admin, registry, adapters, copywriter e visual. Quest’ultima è la libreria della comunicazione visiva: fondamenta condivise da ogni superficie, web design, slide design, il revisore visivo parallelo e l’inizializzazione del contesto di design, mentre il design di prodotto e di interfaccia resta nel team di prodotto.

Il team di prodotto non ha un’unica facciata: l’interfaccia è l’agente del sotto-ruolo, PM, designer, ingegnere e i loro revisori, inclusi builder e revisore dei prototipi. Il tech lead raggiunge ciascuno direttamente, uno alla volta, e ognuno riporta a lui. Tra ruoli di prodotto non esistono passaggi diretti: il PM non incarica il designer e l’ingegnere non incarica il revisore design.

I revisori lavorano come sidecar, non come un passaggio dopo il lavoro: revisione PM, critica design, critica prototipo e audit delle convenzioni eng. Sono il caso indipendenza dei due trasporti, quindi girano spawnati o in sessione fresca e riportano i verdetti al tech lead, mai al ruolo di cui hanno giudicato il lavoro.

## Flussi

### Una funzionalità dall’idea al rilascio
1. Chiedi una funzionalità. Il tech lead la dimensiona e raggiunge il PM (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. Il PM trasforma l’idea in un PRD e il PRD in issue del tracker, poi riporta.
3. Quando una issue richiede design, il tech lead impersona il designer; il revisore design verifica il risultato in sessione fresca.
4. Il tech lead impersona l’ingegnere per l’implementazione; il revisore eng rivede il diff spawnato. Le correzioni ripassano dal tech lead.
5. QA approva, e anche la sicurezza per modifiche ad autenticazione, dati personali o dipendenze. La piattaforma rilascia.

### Quando una skill nomina un altro ruolo
1. Una skill di rilascio dice solo “controlla il verdetto del quality gate”.
2. L’alias quality gate si risolve nel registry all’agente QA, non alla sua skill di sign-off.
3. Il gate gira in sessione fresca, perché chi ha prodotto o riparato il lavoro non può firmarlo.
4. Il verdetto torna al tech lead, che decide se rilasciare.

### Assegnazione delle issue
Il tech lead indica esattamente un ruolo per issue, lo impersona caricando solo la lane necessaria oppure lo spawna con una motivazione dichiarata, e verifica che il lavoro sia completo prima di riportare. I passaggi sono nella skill leo-ctpo-assign-issue.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: smistamento, tier e budget degli agenti
- `plugins/leo-product/agents/`: gli otto agenti di prodotto
- `plugins/leo-registry/skills/leo-registry/references/registry.md`: la tabella alias, intento → agente o skill
- `plugins/leo-registry/skills/leo-registry/references/modules.md`: tipo e contenuto di ogni modulo
- `ARCHITECTURE.md`, sezioni “Module kinds and transports”, “Org model” e “Dependency layers”
