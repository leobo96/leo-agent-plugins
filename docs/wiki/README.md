# leo-agent-plugins

Dodici plugin che fanno lavorare un agente di programmazione come una piccola software house. Un tech lead dimensiona e smista ogni modifica, un team di prodotto la progetta e la costruisce, e verificatori indipendenti la approvano prima del rilascio.

I plugin servono più repo insieme, quindi le skill parlano per concetti e ogni repo fornisce i propri dati. Gli hook bloccano i pochi errori troppo costosi per affidarli alla memoria. Questo wiki è curato a partire da `docs/raw_sources/` e dalle skill e dagli agenti dei plugin.

## Da dove iniziare

Se leggi solo tre pagine, leggi queste. [Modello organizzativo](concepts/org-model.md) spiega chi fa cosa e perché i ruoli di prodotto non si parlano mai direttamente. [Tech lead e smistamento](domains/tech-lead-and-routing.md) mostra cosa succede a una richiesta, dal dimensionamento al rilascio. [Vocabolario del repo](concepts/repo-vocabulary.md) spiega come un unico insieme di skill si adatta a molti repo.

## Concetti
1. [Modello organizzativo](concepts/org-model.md)
2. [Policy e meccanismo](concepts/policy-and-mechanism.md)
3. [Vocabolario del repo](concepts/repo-vocabulary.md)
4. [Portabilità tra harness](concepts/harness-portability.md)
5. [Come si è evoluto il repo](concepts/how-the-repo-evolved.md)

## Domini
1. [Tech lead e smistamento](domains/tech-lead-and-routing.md)
2. [Team di prodotto](domains/product-team.md)
3. [Piattaforma e rilascio](domains/platform-and-release.md)
4. [Qualità e sicurezza](domains/quality-and-security.md)
5. [Product ops](domains/product-ops.md)
6. [DevEx](domains/devex.md)
7. [Documentazione, wiki e skill condivise](domains/docs-and-shared-skills.md)

## Infrastruttura
1. [Hook di guardia](infrastructure/guard-hooks.md)
2. [Lint e applicazione delle regole](infrastructure/lint-and-enforcement.md)
3. [Setup, impostazioni e prerequisiti](infrastructure/setup-and-prerequisites.md)
4. [Test, eval e rilasci](infrastructure/tests-evals-and-releasing.md)
