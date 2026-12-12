# Team di prodotto

Otto agenti e 31 skill trasformano un’idea in un PRD deciso, issue del tracker, design e codice. Ogni risultato è controllato dal proprio revisore, e il tech lead raggiunge ogni ruolo direttamente, impersonandolo di default.

## Cosa fa

Il team di prodotto è dove le funzionalità vengono decise e costruite. Il PM trasforma un’idea in una decisione scritta e in lavoro sul tracker. Il designer specifica schermate, flussi e animazioni su un canvas, mai in codice di produzione. L’ingegnere implementa codice backend e frontend secondo le convenzioni del repo. Ognuno ha un revisore che sorveglia il lavoro senza essere un passaggio successivo. Non c’è un’unica facciata: l’interfaccia è l’agente del sotto-ruolo, e tutti riportano al tech lead.

## Come è fatto

| Ruolo | Si occupa di | Skill |
|---|---|---|
| PM | Idee, PRD, contesto di prodotto e lavoro sul tracker; mai codice | 6 |
| Revisione PM | Qualità dei PRD, con rilievi classificati da P0 a P3 | 1 |
| Designer | Specifiche canvas, prototipi, percorsi utente, animazioni, regole UX | 6 |
| Revisore design | Critica, punteggi, e se un design è pronto | 1 |
| Prototipi | Builder e revisore di prototipi interattivi, con ledger della meccanica | condivise |
| Ingegnere | Implementazione backend e frontend | 15 |
| Revisore eng | Audit delle convenzioni e velocità di caricamento del frontend | 2 |

Chi chiama un ruolo dichiara un intento, per esempio convention audit o design critique, e l’alias nel registry lo risolve all’agente di quel ruolo. Le skill sono la sua implementazione privata: impersonandolo si carica solo la lane necessaria, spawnandolo il suo preload. Tutti i nomi delle skill iniziano con `leo-product-` seguito dal ruolo, quindi le skill del PM sono `leo-product-pm-*` e quelle del designer `leo-product-design-*`.

I moduli backend seguono DDD e CQRS con iniezione tramite costruttore: aggregati, serializzatori, repository e handler di comandi e query. Lo strato serverless usa Lambda, SST, Hono e DynamoDB, interrogato con query e mai con scan. Il frontend è React 19, TypeScript e Tailwind, con TanStack Query per lo strato API, storie Storybook e regole di routing per TanStack Router e il Pages Router di Next.js.

I ruoli non si conoscono: si citano solo con alias di intento (“il programmatore”, “il revisore eng”) e riportano soltanto al tech lead, senza passaggi diretti tra loro. Il plugin dipende solo dal registry; le regole di altri collaboratori, come i livelli di test di QA, si raggiungono con alias knowledge, mentre le capability di altri ruoli risolvono ai loro agenti.

Il design di interfaccia resta qui, vicino a ingegneria e PM, mentre fondamenta visive, web design e slide design vivono nella libreria visual e si consumano tramite alias. La revisione di prodotto è la revisione visiva potenziata dalla lente Operate, e quando esiste un prototipo il suo revisore esercita quella stessa revisione sugli stati reali, possedendo l’intero punteggio di usabilità e visivo. Il contesto si inizializza in due strati: il PM possiede PRODUCT.md, la libreria visual possiede DESIGN.md.

Le regole presuppongono alcune piccole utility condivise, come una primitiva per gli importi, una porta per il logger e provider per i test. Il setup le installa da modelli.

## Flussi

### Dall’idea al tracker
1. Il PM scrive, a partire dall’idea, una pagina PRD con una scheda delle decisioni.
2. Facoltativamente, i prototipi vanno al voto.
3. Il PM trasforma il PRD in milestone e issue.
4. La revisione PM valuta il risultato.

### Dal design al codice
1. Il designer scrive una specifica canvas o un percorso utente.
2. Il revisore design la verifica.
3. L’ingegnere la implementa, partendo dalla specifica ed eseguendo i controlli mirati.
4. Il revisore eng verifica il diff rispetto alle convenzioni, e QA approva.

### Un ruolo ha bisogno di un’altra regola
1. L’ingegnere deve scrivere un test e la sua skill dice solo “segui la strategia di test”.
2. L’alias knowledge test strategy si risolve nel registry alla skill QA che la definisce, e le sue sezioni sono citabili.
3. Se l’alias non è installato, il test viene scritto con le regole locali e il report segnala il passaggio saltato.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-product/agents/`: gli otto agenti
- `plugins/leo-product/skills/`: le 31 skill; lo sweep pre-lancio vive in QA come `leo-qa-pre-launch-sweep`
- `plugins/leo-product/evals/`: i casi di attivazione per ogni skill
- `docs/raw_sources/skills.md`: l’elenco delle skill
