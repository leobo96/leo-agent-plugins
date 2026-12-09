# Documentazione, wiki e skill condivise

Tre plugin su cui si appoggia ogni ruolo: la costituzione contiene le regole di comportamento sempre attive e il vocabolario del repo, le soft skill contengono strumenti di tutti i giorni, e il bibliotecario cura la documentazione e questo wiki.

## Cosa fa

Alcune conoscenze non sono un ruolo. Come deve comportarsi un agente (chiedere prima di un lavoro costoso, rispondere in breve, riflettere alla fine) vale per tutti. Lo stesso vale per il vocabolario del repo, per la mappa delle funzionalità che dice a un agente dove stanno le cose, e per la documentazione che spiega il repo alle persone. Questi plugin contengono quello strato condiviso. Niente dipende dal bibliotecario; si limita a leggere.

## Come è fatto

La costituzione, leo-constitution, ha quattro skill. Le regole di comportamento dell’agente coprono ambiguità, risposte in chat, agenti di supporto, costi, lavoro pianificato e quando aggiungere una regola. Repo concepts è il vocabolario descritto in [Vocabolario del repo](../concepts/repo-vocabulary.md). Engineer roles spiega gli ingegneri di prodotto e di piattaforma, e i sostituti di superpowers prendono il posto di quel plugin quando manca.

Le soft skill, leo-soft-skills, sono sette. Ogni plugin porta inoltre una skill generata che elenca le sue dipendenze, che questi conteggi non includono. La skill della mappa delle funzionalità mantiene `FEATURE_MAP.md` nella radice del repo, con route, moduli, dati, specifiche e termini di ogni funzionalità. Le altre sono passaggio di consegne, prossimi passi, presentazioni, server di sviluppo, messaggi al team e come impersonare un ruolo invece di avviarlo come sotto-agente. Il manager playbook e il manager onboarding, con le procedure più lunghe del tech lead, ora stanno in leo-router.

Il bibliotecario, leo-librarian, ha due skill, e decidono dove sta ogni documento:

```mermaid
flowchart TD
  produced["Qualsiasi documento"] --> raw["docs/raw_sources: nel repo, solo aggiunte"]
  produced -.->|in lavorazione| work[".docs: bozze ignorate da git"]
  raw -->|curato, con approvazione| wiki["docs/wiki: pagine curate"]
  wiki --> viewer["docs/wiki/index.html"]
```

La governance della documentazione mette ogni documento in `docs/raw_sources/`, che sta nel repo, oppure in `.docs/`, che contiene il lavoro in corso ed è ignorata da git. Verifica anche, in base all’ordine dei commit, se una fonte grezza è cambiata dopo la pagina wiki costruita a partire da essa. Curate wiki legge le fonti grezze e le skill, propone modifiche alle pagine, scrive solo dopo l’approvazione e ricostruisce il visualizzatore con tutte le pagine incluse, così si apre direttamente dal disco.

## Flussi

### Curare il wiki
1. Scegli una pagina, poi raccogli le sue fonti grezze e le skill.
2. Confrontale con la pagina e proponi le modifiche.
3. Dopo l’approvazione, scrivi la pagina e ricostruisci `index.html`.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-constitution/skills/`, `plugins/leo-soft-skills/skills/` e `plugins/leo-librarian/skills/`: i tre plugin
- `plugins/leo-librarian/skills/leo-librarian-curate-wiki/scripts/leo-build-wiki-viewer.py`: la build del visualizzatore
- `FEATURE_MAP.md`, `docs/raw_sources/` e `docs/wiki/`: ciò che mantengono
