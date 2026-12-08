# Portabilità tra harness

Il testo di skill e agenti nomina capacità, non strumenti; una tabella le traduce per ogni harness di agenti, e gli script di guardia seguono un contratto neutrale rispetto all’harness. Oggi è collegato solo Claude Code.

## Cosa fa

I plugin sono nati per Claude Code. Il proprietario vuole tutelarsi dal lock-in senza scegliere ancora un secondo harness. L’obiettivo è che aggiungerne uno costi una colonna di mappatura e un po’ di collegamento degli hook, non una riscrittura. Claude Code si comporta esattamente come prima.

## Come è fatto

Il testo dice “chiedi all’utente” o “un modello forte”, mai il nome di uno strumento o di un modello. La tabella in `docs/raw_sources/harness-mapping.md` traduce ogni parola di capacità nel nome proprio di un harness: per Claude Code, “chiedi all’utente” diventa `AskUserQuestion` e i modelli economico, standard e forte diventano haiku, sonnet e opus. Un repo può sovrascrivere un nome con una chiave di vocabolario opzionale.

I valori del repo si leggono prima da `AGENTS.md`, poi da `CLAUDE.md`, `.claude/CLAUDE.md` e `.claude/repo-values.json`, così un harness che legge `AGENTS.md` vede gli stessi dati. Ogni script di guardia legge un oggetto JSON dallo standard input e risponde con un codice di uscita o una piccola decisione JSON: consenti, blocca, chiedi o aggiungi contesto. Il parsing è isolato in una sola libreria, quindi a un altro harness basta chiamare gli stessi script.

Ogni plugin ha due manifest: `.claude-plugin/plugin.json` per Claude Code e un `plugin.json` Agent Plugins v1 nella radice per Hermes. Un test tiene allineati nome e versione. Il frontmatter resta YAML semplice, con descrizione senza virgolette ed elenchi di strumenti separati da virgole, così entrambi i parser lo accettano.

Il plugin superpowers è opzionale. Quando manca, la skill leo-constitution-superpowers-stand-ins associa ciascuna delle sue skill a un sostituto leo. Alcuni file devono nominare termini di Claude, come la mappatura stessa, la guardia per le domande all’utente valida solo per Claude e il modello delle impostazioni; sono elencati in `tests/allowlist-claude-terms.txt`.

## Flussi

### Aggiungere un harness
1. Aggiungi una colonna alla tabella di mappatura, scrivendo `unmapped` dove non c’è un equivalente.
2. Fornisci la mappatura all’agente nel modo in cui quell’harness carica le istruzioni permanenti, per esempio il suo file di istruzioni o un hook di sessione.
3. Collega gli script di guardia ai suoi eventi secondo il contratto delle guardie.

### A che punto è
Tra tre approcci, il proprietario ha scelto un nucleo neutrale con adattatori in seguito, invece di una modifica solo ai dati o di costruire due harness insieme. Nessun secondo harness è stato installato o testato.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `docs/raw_sources/harness-mapping.md`: la mappatura e i percorsi di installazione
- `plugins/leo-guardians/hooks/leo-guard-contract.md` e `plugins/leo-guardians/hooks/leo-lib.sh`: il contratto delle guardie e il suo parser
- `plugins/*/plugin.json` e `tests/cases/07-marketplace-manifest.sh`: il secondo manifest e il suo controllo
- `docs/raw_sources/superpowers/specs/2026-12-08-harness-portability-design.md`: il progetto, con il piano accanto in `plans/`
