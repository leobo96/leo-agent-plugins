# Setup, impostazioni e prerequisiti

Un unico strumento di setup prepara un repo per i plugin. Compila il vocabolario, installa le utility condivise che le regole presuppongono, installa e abilita i plugin, segnala lo stato della mappa delle funzionalità e controlla il collegamento degli hook.

## Cosa fa

Un nuovo repo ha bisogno di alcune cose prima che gli agenti ci lavorino bene: i dati del repo, le piccole utility condivise che le regole presuppongono (un tipo per gli importi, una porta per il logger, provider per i test), i plugin stessi e degli hook funzionanti. Il setup fa tutto in un’unica esecuzione. Si rifiuta di scrivere finché una chiave del vocabolario è vuota, e si può rieseguire senza rischi.

## Come è fatto

Il setup svolge cinque compiti:

| Compito | Cosa scrive |
|---|---|
| Vocabolario | Le chiavi frequenti nel file di istruzioni, le altre in `.claude/repo-values.json` |
| Prerequisiti | Utility, test delle guardie, test double e configurazioni da modelli, più `.claude/prereqs.json` |
| Plugin | Un’installazione a livello utente di ogni plugin, abilitato in `.claude/settings.local.json` |
| Mappa delle funzionalità | Niente; segnala se la mappa esiste, e la costruisce un agente |
| Controllo degli hook | Niente; verifica che ogni guardia sia registrata e che nessuna lo sia due volte |

Le persone eseguono `python3 scripts/setup/leo-setup.py` e ottengono una schermata interattiva. Gli agenti usano i sottocomandi `scan` e `apply` con i flag; `scan` non scrive nulla.

I plugin non possono distribuire permessi, un modello predefinito o un tema, quindi un installatore separato delle impostazioni unisce un modello al file `~/.claude/settings.json` dell’utente. Rende il tech lead l’agente predefinito, fa prima una copia di backup del file e scrive in modo atomico. Con `--hooks` registra anche gli hook di guardia, ed è così che vengono collegati. Cancella i vecchi backup, perché possono contenere secret.

All’avvio di una sessione il plugin segnala cosa manca al repo. Quando una modifica si appoggia a un’utility mancante, un hook dopo la modifica dice all’agente di crearla prima. Il plugin superpowers è consigliato ma non obbligatorio; senza di esso subentrano i sostituti.

## Flussi

### Un nuovo repo
1. Aggiungi il marketplace con `claude plugin marketplace add <path-to-this-repo>`.
2. Esegui il setup, rispondi a ogni chiave e approva l’installazione dei prerequisiti.
3. Esegui `apply --install-plugin all`.
4. Costruisci la mappa delle funzionalità con la skill apposita.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `scripts/setup/leo-setup.py` e `scripts/setup/README.md`: il setup e la sua guida
- `scripts/setup/leo-install-settings.py` e `scripts/setup/settings/leo-settings.template.json`: l’installatore delle impostazioni
- `scripts/setup/prereqs/` e `scripts/setup/leo-prereqs.py`: i modelli dei prerequisiti e il controllo
- `tests/cases/16-settings-installer.sh` e `scripts/setup/tests/`: i controlli
