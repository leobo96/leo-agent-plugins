# Product ops

Il manutentore tiene in salute il prodotto in esercizio: smista gli errori in produzione e altrove, dà un verdetto alle PR di Dependabot, accelera gli hotfix e scrive articoli per il centro assistenza.

## Cosa fa

Una volta rilasciate le funzionalità, qualcuno deve osservare cosa si rompe. Product ops ordina gli errori di produzione per impatto su utenti e ricavi, e intercetta le regressioni su staging e sugli stage personali prima della promozione. Dà a ogni PR di aggiornamento delle dipendenze un verdetto chiaro, porta le correzioni urgenti direttamente in produzione e scrive articoli di assistenza perché l’agente AI della casella di supporto possa rispondere ai ticket ricorrenti. Agisce anche sui report di salute del codice di DevEx.

## Come è fatto

L’agente è leo-product-maintain, con cinque skill chiamate `leo-prod-ops-` più il compito:

| Compito | Cosa fa |
|---|---|
| Prod error triage | Ordina le issue di produzione aperte; i risultati diventano una PR ombrello con una sotto-PR per correzione |
| Non-prod error triage | Raggruppa le issue aperte per stage; produce solo un report |
| Triage Dependabot | Dà a ogni PR un verdetto (pronta, da sistemare o bloccata) a partire dal diff del manifest e dalla sua CI |
| Hotfix | Crea un branch dalla base, apre una PR in bozza verso di essa, poi fa il back-port |
| Write support articles | Ricava articoli basati su evidenze dalle conversazioni risolte |

Il monitor degli errori, la casella di supporto e lo strumento di analytics arrivano da chiavi del vocabolario, quindi le skill non nominano alcun fornitore.

## Flussi

### Un incidente in produzione
1. Smistamento, poi ricerca della causa.
2. Apertura di una PR ombrello con una sotto-PR per correzione.
3. QA approva, poi la correzione viene rilasciata.

Se non può aspettare la promozione successiva, esce come hotfix nel branch base e viene riportata con un back-port dopo.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-prod-ops/agents/leo-product-maintain.md` e `plugins/leo-prod-ops/skills/`: l’agente e le sue skill
- `plugins/leo-admin-commands/commands/`: i comandi slash per hotfix, smistamento e Dependabot
