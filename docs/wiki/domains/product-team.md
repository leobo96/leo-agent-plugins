# Team di prodotto

Sei agenti e 35 skill trasformano un’idea in un PRD deciso, issue del tracker, design e codice. Ogni risultato è controllato dal proprio revisore, e l’head of product è l’unico canale tra loro.

## Cosa fa

Il team di prodotto è dove le funzionalità vengono decise e costruite. Il PM trasforma un’idea in una decisione scritta e in lavoro sul tracker. Il designer specifica schermate, flussi e animazioni su un canvas, mai in codice di produzione. L’ingegnere implementa codice backend e frontend secondo le convenzioni del repo. Ognuno ha un revisore che sorveglia il lavoro senza essere un passaggio successivo. L’head of product li dirige tutti ed è l’unico a cui riportano.

## Come è fatto

| Ruolo | Si occupa di | Skill |
|---|---|---|
| PM | Idee, PRD e lavoro sul tracker; mai codice | 5 |
| Revisione PM | Qualità dei PRD, con rilievi classificati da P0 a P3 | 2 |
| Designer | Specifiche canvas, prototipi, percorsi utente, animazioni, regole UX | 9 |
| Revisore design | Critica, punteggi, e se un design è pronto | 1 |
| Ingegnere | Implementazione backend e frontend | 16 |
| Revisore eng | Audit delle convenzioni e velocità di caricamento del frontend | 2 |

L’head of product non ha skill proprie. Agisce come uno qualsiasi dei ruoli sopra e carica le skill di quel ruolo prima di agire. Tutti i nomi delle skill iniziano con `leo-product-` seguito dal ruolo, quindi le skill del PM sono `leo-product-pm-*` e quelle del designer `leo-product-design-*`.

I moduli backend seguono DDD e CQRS con iniezione tramite costruttore: aggregati, serializzatori, repository e handler di comandi e query. Lo strato serverless usa Lambda, SST, Hono e DynamoDB, interrogato con query e mai con scan. Il frontend è React 19, TypeScript e Tailwind, con TanStack Query per lo strato API, storie Storybook e regole di routing per TanStack Router e il Pages Router di Next.js.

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

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-product/agents/`: i sei agenti
- `plugins/leo-product/skills/`: le 35 skill
- `plugins/leo-product/evals/`: i casi di attivazione per ogni skill
- `docs/raw_sources/skills.md`: l’elenco delle skill
