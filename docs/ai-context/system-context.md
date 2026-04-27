# System Context — ProofCare AI

## Objetivo
Descrever o propósito, limites, princípios e responsabilidades do sistema ProofCare AI, garantindo alinhamento entre humanos e agentes.

## Visão geral
O ProofCare AI é um sistema SaaS multi-tenant para registro de atendimentos, consentimentos, evidências e compartilhamento controlado de informações com responsáveis, mantendo segurança, rastreabilidade e privacidade.

## Princípios
- simplicidade antes de complexidade
- privacidade por padrão
- rastreabilidade obrigatória
- segregação forte entre tenants
- clareza de papéis e escopos
- domínio explícito e auditável

## Usuários principais
- OrganizationAdmin
- Manager
- Professional
- ResponsibleViewer
- PlatformAdmin

## Limites do sistema
Inclui:
- cadastro operacional
- atendimentos
- consentimentos
- evidências permitidas
- compartilhamento controlado
- auditoria
- autenticação e autorização
- multi-tenancy

Não inclui:
- prontuário clínico completo
- prescrição médica
- faturamento clínico
- automação de comunicação externa

## Responsabilidades
- armazenar dados sensíveis com segurança
- garantir rastreabilidade
- aplicar regras de consentimento
- controlar acesso por papel e tenant
- permitir compartilhamento seguro

## Restrições
- dados sensíveis devem ser minimizados
- uploads devem ser validados
- logs não podem conter dados pessoais
