# DDD Guidelines — ProofCare AI

## Objetivo
Guiar modelagem de domínio com clareza e consistência.

## Princípios
- linguagem ubíqua
- entidades com identidade clara
- value objects imutáveis
- agregados pequenos
- invariantes explícitas
- eventos de domínio para mudanças relevantes

## Regras
- domínio não depende de infraestrutura
- regras de negócio ficam no domínio
- application services orquestram
- adapters isolam integrações externas

## Eventos de domínio sugeridos
- OrganizationCreated
- UserInvited
- CareSubjectCreated
- ResponsiblePartyLinked
- ConsentGranted
- ConsentRevoked
- EncounterCreated
- EncounterCompleted
- EvidenceItemAdded
- ShareUpdateSent
