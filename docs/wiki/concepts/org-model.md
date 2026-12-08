# Modello organizzativo

I plugin riproducono una piccola software house. Un tech lead dimensiona e smista ogni modifica, l’head of product è l’unico canale dentro il team di prodotto, e QA, sicurezza, piattaforma e product ops stanno al suo fianco come verificatori indipendenti.

## Cosa fa

Quando chiedi una modifica a un agente, non fa tutto da solo. Si comporta come un’azienda con dei ruoli. Un tech lead decide quanto è grande la modifica e chi deve farla. Un team di prodotto trasforma le idee in specifiche, design e codice. Verificatori indipendenti approvano prima di qualsiasi rilascio. Ogni ruolo ha un solo compito e un insieme fisso di skill, così un revisore non valuta mai il proprio lavoro e un designer non scrive mai codice di produzione.

Una regola dà forma a tutto il resto: **i ruoli di prodotto non si passano mai il lavoro direttamente.** Il PM non manda lavoro al designer, e un revisore non manda correzioni al programmatore. Tutto passa dall’head of product, che decide chi agisce dopo.

## Come è fatto

```mermaid
flowchart TD
  ctpo["Tech lead (leo-ctpo)"]
  ctpo -->|dirige| hop["Head of product (hub)"]
  ctpo -->|dirige| pillars["QA, sicurezza, piattaforma, product ops"]
  hop <-->|"dirige, riceve i report"| product["PM, design, revisore design,<br/>eng, revisore eng"]
```

L’organizzazione ha tre livelli. Il livello base è condiviso da tutti: leo-constitution contiene le regole sempre attive e il vocabolario del repo, leo-guardians contiene gli hook e le regole lint, e leo-librarian cura la documentazione e questo wiki. Niente dipende dagli ultimi due.

Il secondo livello è il tech lead, leo-ctpo, che dimensiona ogni modifica come tier S, M o L e la smista. Il terzo livello è l’hub di prodotto più quattro pilastri indipendenti. QA e sicurezza restano fuori dal team di prodotto, così il team che costruisce una modifica non la approva mai.

Tre revisori lavorano in parallelo, non come un passaggio dopo il lavoro: il revisore design, il revisore eng e la revisione PM. Riportano i verdetti all’hub, mai al ruolo di cui hanno giudicato il lavoro. Tre plugin stanno fuori dai livelli: leo-dev-ex si occupa della salute degli agenti e del codice, leo-soft-skills contiene strumenti usati da ogni ruolo, e leo-admin-commands contiene comandi slash che esegue solo una persona.

La regola dell’hub non ha eccezioni. Anche il tech lead raggiunge un ruolo di prodotto solo attraverso l’hub. Per una modifica al codice e la sua revisione, il tech lead invia l’head of product che agisce come ingegnere, poi come revisore eng. L’hub impersona il ruolo e carica prima le skill di quel ruolo.

## Flussi

### Una funzionalità dall’idea al rilascio
1. Chiedi una funzionalità. Il tech lead la dimensiona e la smista all’head of product (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. L’hub dirige il PM, che trasforma l’idea in un PRD e il PRD in issue del tracker, poi riporta.
3. Quando una issue richiede design, l’hub dirige il designer, poi il revisore design verifica il risultato.
4. L’hub dirige l’ingegnere, poi il revisore eng rivede il diff. Le correzioni ripassano dall’hub.
5. QA approva, e anche la sicurezza per modifiche ad autenticazione, dati personali o dipendenze. La piattaforma rilascia.

### Assegnazione delle issue
Il tech lead indica esattamente un ruolo per issue, carica le skill di quel ruolo e verifica che il lavoro sia completo prima di riportare. I passaggi sono nella skill leo-ctpo-assign-issue.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: la tabella di smistamento e le regole dei tier
- `plugins/leo-product/agents/leo-head-of-product.md`: l’hub
- `plugins/leo-product/agents/`: i cinque ruoli di prodotto
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/references/role-assignment.md`: quali skill carica ogni ruolo
- `ARCHITECTURE.md`, sezione “Org model”, e la fonte grezza `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md`
