# Tech lead e smistamento

Il tech lead è l’agente predefinito di ogni sessione. Dimensiona ogni modifica come tier S, M o L, la pianifica, la smista al ruolo giusto, coordina revisione e QA, e riporta prima di tutto il risultato.

## Cosa fa

Quando chiedi una modifica, il tech lead decide quanta cerimonia merita prima che qualcuno scriva codice. Un refuso richiede un piano di una riga e una modifica diretta. Una modifica circoscritta richiede un piano breve, un’implementazione e una revisione. Una funzionalità richiede un brainstorming, un piano scritto e il tuo via libera esplicito. Il tech lead chiede anche quanti agenti di supporto vuoi pagare prima di avviarne uno, e non dichiara mai conclusa una modifica senza aver eseguito i controlli del repo.

## Come è fatto

```mermaid
flowchart TD
  ask["La tua richiesta"] --> size{"Dimensionala"}
  size -->|S| direct["Piano di una riga, modifica, controlli mirati"]
  size -->|M| m["Piano in cinque punti, ingegnere, revisore eng"]
  size -->|L| l["Brainstorming, piano scritto, tuo via libera, PR ombrello"]
  m --> qa["Approvazione QA, più sicurezza quando serve"]
  l --> qa
  qa --> ship["La piattaforma rilascia"]
```

Il tier S è al massimo tre file in un modulo, senza nuove astrazioni, dipendenze, schemi o modifiche all’infrastruttura, con la modifica esatta già nota. Qualsiasi modifica alla logica backend, a uno schema o a un handler è almeno tier M. Il tier M è un modulo con un approccio noto. Il tier L è una funzionalità o una questione di design aperta, e viene rilasciato come una PR ombrello con una sotto-PR per ogni attività.

I tier M e L iniziano con un piano in cinque punti: ambito, l’architettura più un’alternativa, il cambiamento di comportamento, i test e come il lavoro si divide in PR. Prima del primo agente di supporto di qualsiasi tipo, ricerca compresa, scegli un budget: configurazione migliore, prudente, completo, oppure faccio da solo. Una preferenza salvata risponde alla domanda al posto tuo.

Il tech lead delega solo ai suoi riporti diretti: l’head of product (che agisce come il ruolo di prodotto necessario), la piattaforma per rilascio e infrastruttura, product ops per lo smistamento, QA e sicurezza per le approvazioni, DevEx per la salute degli agenti e il librarian per la documentazione. Non incarica mai direttamente designer, revisore design, programmatore o revisore eng. Poiché i collaboratori non si conoscono, un brief porta anche la skill esatta per ogni parola di ruolo che il loro lavoro nomina, per esempio “il quality gate”. Il tech lead la ricava dalla tabella `registry.md`. Ogni brief indica l’obiettivo, i file esatti, i criteri di accettazione e ciò che non deve cambiare, e chiede i file modificati, i controlli eseguiti e i rischi aperti. Gli hook bloccano gli errori tipici, come un `git add` generico, `pkill` o un merge con la CI in corso, così l’agente impara a fare giusto al primo colpo.

## Flussi

### Assegnazione delle issue
1. Dimensiona ogni issue di competenza.
2. Indica esattamente un ruolo responsabile, e perché.
3. Carica le skill di quel ruolo prima che agisca.
4. Scrivi il brief, poi verifica che il lavoro sia completo prima di riportare.

### Scrivere il brief per un collaboratore
1. Il tech lead deve rilasciare una PR di tier M.
2. Cerca “quality gate” e “security gate” in `registry.md` e trova le skill di sign-off di QA e sicurezza.
3. Invia la piattaforma con l’obiettivo, i file, i criteri e le due skill nominate.
4. Se un nome manca, la piattaforma salta il controllo e lo dice nel report, e il tech lead decide come procedere.

### Integrare l’orchestratore di un repo
Alcuni repo hanno regole di orchestrazione proprie. La skill leo-router-manager-onboard trova i conflitti tra quelle e le regole personali, chiede come risolverli uno per uno e salva le risposte nella skill del repo.

## Dove sta il codice

*Verifica sull’albero attuale; potrebbe non essere aggiornato.*

- `plugins/leo-router/agents/leo-router.md`: tier, smistamento, budget e report
- `plugins/leo-router/skills/leo-router-assign-issue/`: assegnazione delle issue
- `plugins/leo-router/skills/leo-router-manager-playbook/references/`: un file per argomento, dai tier a git, più `registry.md`
- `plugins/leo-composition-root/`: quale plugin offre cosa
- `scripts/setup/settings/leo-settings.template.json`: rende il tech lead l’agente predefinito
