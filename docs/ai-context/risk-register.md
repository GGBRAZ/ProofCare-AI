# Risk Register — ProofCare AI

## Objetivo
Registrar os riscos principais do projeto ProofCare AI, sua classificação,
responsabilidade e plano de mitigação, para que o squad agêntico e supervisor humano possam gerenciá-los de forma proativa.

## Estrutura de risco
Cada risco deve conter:
- Descrição
- Probabilidade (baixa, média, alta)
- Impacto (baixo, médio, alto)
- Severidade global
- Responsável
- Mitigação
- Status

## Riscos

### Risco 1: Escopo excedendo o MVP
- Descrição: Tendência de adicionar features complicadas antes do piloto.
- Probabilidade: alta
- Impacto: alto
- Severidade global: alta
- Responsável: Product Agent e Human Supervisor
- Mitigação: Revisão rigorosa de backlog antes de cada sprint; priorizar piloto.
- Status: ativo

### Risco 2: Dependência de agentes humanos
- Descrição: Falta de resposta humana rápida para revisão de decisões sensíveis.
- Probabilidade: média
- Impacto: médio
- Severidade global: média
- Responsável: Human Supervisor
- Mitigação: Estabelecer janela diária fixa de revisão; priorizar decisões críticas.
- Status: ativo

### Risco 3: Falha de segregação de tenants
- Descrição: Acesso cruzado entre organizações.
- Probabilidade: baixa, mas impacto crítico
- Impacto: crítico
- Severidade global: crítica
- Responsável: Security Agent, Backend Agent, QA Agent
- Mitigação: Testes de integração específicos para cross-tenant; revisão de código frequente.
- Status: ativo

### Risco 4: Falta de observabilidade
- Descrição: Falta de logs e métricas suficientes para diagnosticar incidentes.
- Probabilidade: média
- Impacto: alto
- Severidade global: alta
- Responsável: Observability Agent, Backend Agent
- Mitigação: Implementar instrumentação mínima antes do piloto.
- Status: ativo

### Risco 5: Atraso de ambientes externos
- Descrição: Dependências de serviços externos atrasadas.
- Probabilidade: média
- Impacto: médio
- Severidade global: média
- Responsável: Backend Agent, Observability Agent
- Mitigação: Mockar dependências iniciais; testes separados.
- Status: ativo

## Metodologia de avaliação
- Probabilidade: baixa (0-30%), média (30-70%), alta (70-100%)
- Impacto: baixo (1), médio (2), alto (3)
- Severidade = Probabilidade * Impacto

## Revisões
- Revisar o risco register a cada sprint.
- Atualizar status e mitigação quando relevante.
