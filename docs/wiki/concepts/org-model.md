# Modello organizzativo

I quattordici plugin riproducono una piccola software house a stella. Un tech lead dimensiona e smista ogni modifica ed è l’unico a conoscere tutti i collaboratori, l’head of product è l’unico canale dentro il team di prodotto, e QA, sicurezza, piattaforma e product ops stanno al suo fianco come verificatori indipendenti.

## Cosa fa

Quando chiedi una modifica a un agente, non fa tutto da solo. Si comporta come un’azienda con dei ruoli. Un tech lead decide quanto è grande la modifica e chi deve farla. Un team di prodotto trasforma le idee in specifiche, design e codice. Verificatori indipendenti approvano prima di qualsiasi rilascio. Ogni ruolo ha un solo compito e un insieme fisso di skill, così un revisore non valuta mai il proprio lavoro e un designer non scrive mai codice di produzione.

Una regola dà forma a tutto il resto: **i collaboratori non si conoscono tra loro.** Il PM non manda lavoro al designer, un revisore non manda correzioni al programmatore, e il plugin della piattaforma non sa che esiste una skill di QA. Ognuno conosce solo il proprio plugin, le regole condivise e il proprio manager, a cui riporta. Tutto passa dal manager, che decide chi agisce dopo.

## Come è fatto

```mermaid
flowchart TD
  ctpo["Tech lead (leo-ctpo)"]
  ctpo -->|dirige| hop["Head of product (hub)"]
  ctpo -->|dirige| pillars["QA, sicurezza, piattaforma, product ops"]
  hop <-->|"dirige, riceve i report"| product["PM, design, revisore design,<br/>eng, revisore eng"]
  const["leo-constitution"] -.->|regole condivise| hop
  const -.-> pillars
```

L’organizzazione ha tre livelli. Il livello base è condiviso da tutti: leo-constitution contiene le regole sempre attive e il vocabolario del repo e non dipende da nessuno, leo-soft-skills contiene gli strumenti usati da ogni ruolo, leo-guardians contiene gli hook e le regole lint, leo-personal le preferenze di una persona e leo-composition-root l’elenco di quale plugin offre cosa. Niente dipende da guardians e personal.

Il secondo livello è il tech lead, leo-ctpo, che dimensiona ogni modifica come tier S, M o L e la smista. Il terzo livello è l’hub di prodotto più i collaboratori indipendenti: QA, sicurezza, piattaforma, product ops, DevEx e librarian. QA e sicurezza restano fuori dal team di prodotto, così il team che costruisce una modifica non la approva mai.

Tre revisori lavorano in parallelo, non come un passaggio dopo il lavoro: il revisore design, il revisore eng e la revisione PM. Riportano i verdetti all’hub, mai al ruolo di cui hanno giudicato il lavoro. Fuori dai livelli sta leo-admin-commands, che contiene comandi slash eseguiti solo da una persona.

Come fa un collaboratore a usare la regola di un altro ruolo senza conoscerlo? La nomina a parole, per esempio “il quality gate”, e la skill esatta arriva nell’istruzione del manager. Il tech lead traduce ogni parola in una skill con la tabella `role-words.md`. Se l’istruzione non la nomina, il collaboratore salta quel passaggio e lo dice nel report. Un test impedisce che un plugin collaboratore dichiari una dipendenza da un altro collaboratore.

La regola dell’hub non ha eccezioni. Anche il tech lead raggiunge un ruolo di prodotto solo attraverso l’hub. Per una modifica al codice e la sua revisione, il tech lead invia l’head of product che agisce come ingegnere, poi come revisore eng. L’hub impersona il ruolo e carica prima le skill di quel ruolo.

## Flussi

### Una funzionalità dall’idea al rilascio
1. Chiedi una funzionalità. Il tech lead la dimensiona e la smista all’head of product (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. L’hub dirige il PM, che trasforma l’idea in un PRD e il PRD in issue del tracker, poi riporta.
3. Quando una issue richiede design, l’hub dirige il designer, poi il revisore design verifica il risultato.
4. L’hub dirige l’ingegnere, poi il revisore eng rivede il diff. Le correzioni ripassano dall’hub.
5. QA approva, e anche la sicurezza per modifiche ad autenticazione, dati personali o dipendenze. La piattaforma rilascia.

### Quando una skill nomina un altro ruolo
1. Il tech lead deve rilasciare una PR. Cerca “quality gate” in `role-words.md` e trova la skill di sign-off di QA.
2. Invia la piattaforma con l’istruzione: “il quality gate è la skill di sign-off di QA”.
3. La skill di rilascio della piattaforma dice solo “controlla il verdetto del quality gate”, legge l’istruzione e trova il nome.
4. La piattaforma riporta al tech lead. Senza il nome nell’istruzione, salta il controllo e lo segnala.

### Assegnazione delle issue
Il tech lead indica esattamente un ruolo per issue, carica le skill di quel ruolo e verifica che il lavoro sia completo prima di riportare. I passaggi sono nella skill leo-ctpo-assign-issue.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: la tabella di smistamento e le regole dei tier
- `plugins/leo-product/agents/leo-head-of-product.md`: l’hub
- `plugins/leo-product/agents/`: i cinque ruoli di prodotto
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/references/role-assignment.md`: quali skill carica ogni ruolo
- `plugins/leo-ctpo/skills/leo-ctpo-manager-playbook/references/role-words.md`: la tabella parola-ruolo → skill
- `plugins/leo-composition-root/`: l’elenco dei moduli e delle dipendenze di ogni plugin
- `ARCHITECTURE.md`, sezioni “Org model” e “Dependency layers” e le fonti grezze `docs/raw_sources/communication.md` e `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md`
