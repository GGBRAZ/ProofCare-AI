# Multi-Tenant Strategy — ProofCare AI

## Objetivo
Garantir isolamento forte entre organizações.

## Modelo
- tenant = organização
- cada request carrega tenantId
- tenantId vem do token ou header
- DbContext filtra por tenant automaticamente

## Regras
- nenhum dado pode ser acessado sem tenantId
- logs sempre incluem tenantId
- uploads ficam em namespace por tenant
- auditoria registra tenantId

## Riscos mitigados
- vazamento entre organizações
- consultas sem escopo
