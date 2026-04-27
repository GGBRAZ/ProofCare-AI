# Integration Guidelines — ProofCare AI

## Objetivo
Guiar integrações externas com segurança.

## Tipos
- autenticação
- mensageria
- storage
- billing
- analytics
- notificações

## Regras
- encapsular em adapters
- não espalhar SDKs
- tratar timeouts e retries
- registrar falhas sem vazar segredos
- contratos internos estáveis

## Estratégia
- começar com poucas integrações
- abstrair apenas o que varia
- evitar vendor lock-in
