# Test, eval e rilasci

Un solo comando fa da unico controllo: verifica frontmatter, manifest, hook, vocabolario, documentazione, regole lint e l’eval di ogni skill. Un rilascio aggiorna la versione in tre punti e aggiunge una voce al changelog.

## Cosa fa

I plugin sono testo, quindi la maggior parte dei bug sono bug di testo: una descrizione che non si attiva mai, un riferimento che non punta a niente, due file in disaccordo, un manifest non allineato. La suite li trova in pochi secondi, in locale; non c’è CI. Le eval verificano l’altra metà: che una skill si carichi quando deve e resti in silenzio quando non deve.

## Come è fatto

`bash tests/run.sh` esegue un file per sezione da `tests/cases/`, con funzioni condivise in `tests/lib.sh`. Deve passare prima di un push. Passa un binario di Biome come primo argomento per eseguire anche i controlli Grit.

I casi coprono il frontmatter delle skill, le rinomine applicate del tutto, il marketplace ed entrambi i manifest allineati, ogni skill presente nell’indice delle skill, una sola sede per regola principale, i limiti di dimensione, i riferimenti che si risolvono, le skill generiche che non nominano prodotti, le chiavi del vocabolario con la riga del concetto, le parole di capacità al posto dei nomi di strumenti e modelli di Claude, e il contratto delle guardie. Un caso verifica la composizione: ogni plugin ha la sua skill delle dipendenze, ogni alias usato è definito lì, i plugin di base dipendono al massimo dalla costituzione, i collaboratori solo da costituzione e soft skills, e non esistono cicli tra i moduli. Un caso esegue l’eval di ogni skill.

Ogni skill ha il proprio script di eval nella cartella `eval/`. Controlla frontmatter, riferimenti e sintassi degli script, più un test di comportamento rapido quando la skill ha degli script. Ogni plugin ha anche eval di attivazione per `claude plugin eval`: un prompt in `evals/<skill>-fires/` che deve caricare la skill, e uno in `evals/<skill>-skips/` che non deve.

## Flussi

### Rilasciare un plugin
1. Aggiorna la versione in `.claude-plugin/plugin.json` del plugin, nel suo `plugin.json` nella radice e in `.claude-plugin/marketplace.json`; un test verifica che le tre coincidano.
2. Aggiungi una voce a `CHANGELOG.md`. Una riga che nomina un vecchio nome porta `<!-- renames-skip -->`.
3. Esegui la suite, fai il commit e il push.

Le copie installate si aggiornano solo con una nuova versione, perché un plugin con la versione invariata non viene scaricato di nuovo.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `tests/run.sh`, `tests/lib.sh` e `tests/cases/`: la suite
- `plugins/*/skills/*/eval/` e `plugins/*/evals/`: eval delle skill e di attivazione
- `.claude-plugin/marketplace.json`, `CONTRIBUTING.md` e `CHANGELOG.md`: i file del rilascio
