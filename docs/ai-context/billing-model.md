# Billing Model — ProofCare AI

## Estratégia
Cobrança mensal por organização, variando por volume e recursos.

## Dimensões
- usuários ativos
- pessoas atendidas ativas
- atendimentos por mês
- recursos premium
- storage adicional

## Planos
- Base
- Pro
- Scale

## Regras
- evitar complexidade
- deixar claro o que conta
- eventos auditáveis
- suspensão reversível
- acesso histórico sempre permitido

## Eventos
- SubscriptionCreated
- SubscriptionChanged
- PaymentSucceeded
- PaymentFailed
- SubscriptionSuspended
- SubscriptionCanceled
