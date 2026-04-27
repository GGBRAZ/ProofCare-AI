# Roadmap de Implementação do ProofCare AI

## Objetivo
Este documento organiza as fases de implementação do ProofCare AI para orientar um squad agêntico na execução do sistema.
O foco é permitir planejamento, paralelismo entre agentes, definição clara de entregáveis e transição segura entre fases.

## Como usar este roadmap
- Use este arquivo como plano-mestre de execução.
- Quebre cada fase em épicos, histórias e tarefas operacionais.
- Só avance de fase quando os critérios de saída forem cumpridos.
- Atualize o roadmap ao final de cada ciclo relevante.

## Escopo do MVP
O MVP deve permitir:
- onboarding de organizações
- onboarding de usuários
- cadastro de pessoas atendidas
- vínculo com responsáveis
- registro de consentimentos
- registro de atendimentos
- inclusão de notas de atendimento
- inclusão de evidências permitidas
- geração de atualizações compartilháveis
- envio controlado para responsáveis
- auditoria básica
- base multi-tenant
- autorização por papel e escopo

## Princípios de execução
- começar simples
- priorizar fluxos centrais
- manter contexto único para todos os agentes
- evitar sobre-engenharia antes do piloto
- garantir segurança e privacidade desde o início
- implementar observabilidade antes do uso real
- validar com piloto controlado antes de escalar

## Trilhas de trabalho
O trabalho deve ser executado em trilhas paralelas, com dependências explícitas.

### Trilha de produto
Responsável por:
- backlog
- critérios de aceitação
- priorização
- refinamento de fluxos

### Trilha de arquitetura e plataforma
Responsável por:
- estrutura inicial do sistema
- padrões técnicos
- repositório
- pipeline
- observabilidade base

### Trilha de backend e domínio
Responsável por:
- modelagem do domínio
- serviços de aplicação
- endpoints
- persistência
- multi-tenancy

### Trilha de frontend
Responsável por:
- telas principais
- formulários
- navegação
- estados de interface
- aplicação da autorização na UI

### Trilha de segurança
Responsável por:
- autenticação
- autorização
- revisão de exposição de dados
- upload seguro
- validação de escopo

### Trilha de qualidade
Responsável por:
- testes unitários
- testes de integração
- testes de interface
- regressão
- validação de critérios de aceitação

### Trilha de documentação
Responsável por:
- contexto do projeto
- documentação técnica
- runbooks
- atualização dos arquivos que orientam agentes

## Fase 0 — Alinhamento e preparação

### Objetivo
Estabelecer o contexto único do projeto, o escopo do MVP e o modo de trabalho do squad agêntico.

### Entregáveis
- contexto-base consolidado
- backlog inicial do MVP
- papéis dos agentes definidos
- estrutura inicial do repositório definida
- padrões de trabalho acordados

### Tarefas
- revisar `README.md`
- revisar `llms.txt`
- revisar `system-context.md`
- revisar `project-context.md`
- revisar `glossary.md`
- consolidar linguagem ubíqua
- validar entidades centrais do domínio
- definir backlog inicial
- definir critérios de pronto
- definir convenções de branch, PR e revisão
- criar estrutura inicial do repositório

### Critérios de saída
- todos os agentes usam o mesmo contexto-base
- backlog inicial está priorizado
- nomes do domínio estão estáveis
- repositório base foi definido

### Dependências
- nenhuma

## Fase 1 — Fundação técnica

### Objetivo
Preparar a base técnica para desenvolvimento paralelo com segurança.

### Entregáveis
- solution .NET criada
- módulos iniciais criados
- API base operacional
- conexão com banco funcionando
- pipeline inicial de build e teste
- autenticação inicial implementada
- resolução de tenant implementada

### Tarefas
- criar solution principal
- criar projetos por módulo
- configurar API principal
- configurar PostgreSQL
- criar migrations iniciais
- configurar autenticação base
- implementar tenant resolution
- implementar middleware de logging
- implementar tratamento global de erro
- configurar testes iniciais
- configurar lint e formatação

### Critérios de saída
- aplicação sobe localmente
- build automatizado funciona
- banco responde corretamente
- autenticação inicial funciona
- tenant atual é resolvido corretamente

### Dependências
- fase 0 concluída

## Fase 2 — Núcleo do domínio

### Objetivo
Implementar os módulos centrais do negócio com regras básicas e persistência.

### Entregáveis
- módulo de organizações
- módulo de usuários
- módulo de pessoas atendidas
- módulo de responsáveis
- módulo de consentimentos
- módulo de atendimentos

### Tarefas
- implementar entidades principais
- implementar value objects necessários
- implementar serviços de aplicação
- implementar repositórios
- implementar endpoints principais
- implementar validações de domínio
- implementar testes unitários centrais
- implementar testes de integração para fluxos básicos

### Critérios de saída
- é possível cadastrar organização
- é possível cadastrar usuário
- é possível cadastrar pessoa atendida
- é possível vincular responsável
- é possível registrar consentimento
- é possível criar e concluir atendimento com nota

### Dependências
- fase 1 concluída

## Fase 3 — Compartilhamento controlado e auditoria

### Objetivo
Permitir geração de atualizações compartilháveis com rastreabilidade e regras de permissão.

### Entregáveis
- módulo de share updates
- módulo de auditoria
- regras de visibilidade
- validação de consentimento para envio

### Tarefas
- criar serviço de geração de resumo compartilhável
- criar modelo de destinatário
- validar permissão antes de envio
- implementar envio controlado
- registrar eventos auditáveis
- implementar consulta de auditoria
- criar testes para bloqueio sem consentimento

### Critérios de saída
- sistema gera resumo revisável
- envio sem permissão válida é bloqueado
- envio permitido gera evento auditável
- histórico de auditoria pode ser consultado

### Dependências
- fase 2 concluída

## Fase 4 — Evidências e mídia permitida

### Objetivo
Implementar evidências operacionais com segurança, segregação e política de visibilidade.

### Entregáveis
- upload de evidências
- associação de evidência ao atendimento
- validação de tipo e permissão
- storage com namespace por tenant

### Tarefas
- integrar storage
- criar namespace por tenant
- validar tipo e tamanho de arquivo
- validar consentimento quando aplicável
- associar evidência ao atendimento
- implementar visibilidade da evidência
- auditar ações relevantes de evidência
- criar testes negativos de upload indevido

### Critérios de saída
- evidência permitida pode ser anexada
- evidência proibida é bloqueada
- arquivos respeitam segregação por tenant
- ações relevantes ficam auditáveis

### Dependências
- fases 1 e 2 concluídas

## Fase 5 — Frontend MVP

### Objetivo
Entregar a interface mínima utilizável para operação real.

### Entregáveis
- login
- dashboard inicial
- lista de pessoas atendidas
- detalhe da pessoa atendida
- tela de consentimentos
- tela de registro de atendimento
- tela de resumo compartilhável
- tela de auditoria básica

### Tarefas
- criar estrutura base de frontend
- implementar autenticação na interface
- implementar navegação principal
- criar formulários do MVP
- criar listagens com filtros básicos
- implementar estados de loading, erro e vazio
- aplicar regras de autorização na interface
- criar smoke tests de interface

### Critérios de saída
- fluxo principal pode ser executado integralmente via interface
- usuários conseguem operar o MVP sem apoio externo
- produto já pode ser demonstrado

### Dependências
- endpoints principais disponíveis

## Fase 6 — Segurança e autorização aprofundadas

### Objetivo
Reforçar o sistema para uso com dados sensíveis e múltiplos perfis de acesso.

### Entregáveis
- RBAC completo no MVP
- validação de escopo por tenant
- proteção de uploads endurecida
- revisão de exposição de dados
- testes de acesso indevido

### Tarefas
- implementar policies por papel
- revisar escopos por recurso
- validar segregação entre tenants
- revisar ações sensíveis
- revisar exportações
- mascarar logs sensíveis
- criar testes de autorização e acesso indevido

### Critérios de saída
- acessos indevidos são bloqueados
- usuário não vê dados fora do próprio escopo
- ações sensíveis exigem permissão explícita
- baseline mínimo de segurança está implementado

### Dependências
- fases 1 a 5 concluídas

## Fase 7 — Observabilidade e readiness operacional

### Objetivo
Preparar o sistema para operação com visibilidade, diagnóstico e resposta rápida.

### Entregáveis
- logs estruturados
- métricas principais
- traces em fluxos críticos
- alertas mínimos
- dashboard operacional
- runbook básico

### Tarefas
- incluir `traceId` e `tenantId` nos logs
- expor métricas por endpoint
- criar métricas dos fluxos principais
- instrumentar traces em autenticação, atendimento, consentimento e envio
- configurar alertas de erro e latência
- criar dashboard operacional
- criar checklist de deploy
- criar runbook de incidentes básicos

### Critérios de saída
- falhas críticas podem ser identificadas rapidamente
- sistema possui monitoramento mínimo viável
- time consegue diagnosticar incidentes iniciais

### Dependências
- fluxos críticos concluídos

## Fase 8 — Piloto controlado

### Objetivo
Validar o produto em ambiente real com poucos clientes e baixo risco.

### Entregáveis
- ambiente de piloto
- tenants piloto criados
- onboarding assistido dos primeiros clientes
- rotina de coleta de feedback
- backlog de ajustes do piloto

### Tarefas
- selecionar clientes piloto
- configurar contas piloto
- acompanhar uso dos fluxos principais
- medir uso e gargalos
- coletar feedback estruturado
- corrigir problemas críticos
- revisar hipóteses do MVP

### Critérios de saída
- uso real validou hipóteses centrais
- gargalos do MVP foram identificados
- backlog pós-piloto foi criado

### Dependências
- fases 1 a 7 concluídas

## Fase 9 — Expansão controlada

### Objetivo
Ampliar a adoção do produto com rollout progressivo e risco reduzido.

### Entregáveis
- plano de rollout
- melhorias pós-piloto implementadas
- critérios de entrada para novos clientes
- acompanhamento operacional contínuo

### Tarefas
- priorizar ajustes pós-piloto
- melhorar UX dos fluxos mais usados
- otimizar queries e performance crítica
- revisar permissões e auditoria com base no uso real
- ampliar onboarding de clientes
- acompanhar incidentes e adoção

### Critérios de saída
- processo de entrada de novos clientes está repetível
- sistema suporta expansão inicial com controle
- indicadores mínimos estão sendo acompanhados

### Dependências
- fase 8 concluída

## Ordem recomendada de execução
1. Fase 0 — Alinhamento e preparação
2. Fase 1 — Fundação técnica
3. Fase 2 — Núcleo do domínio
4. Fase 3 — Compartilhamento controlado e auditoria
5. Fase 4 — Evidências e mídia permitida
6. Fase 5 — Frontend MVP
7. Fase 6 — Segurança e autorização aprofundadas
8. Fase 7 — Observabilidade e readiness operacional
9. Fase 8 — Piloto controlado
10. Fase 9 — Expansão controlada

## Matriz resumida de responsabilidades

| Papel | Responsabilidades principais |
|---|---|
| Product Agent | backlog, refinamento, priorização, critérios de aceitação |
| Domain Agent | entidades, invariantes, eventos, linguagem ubíqua |
| Backend Agent | serviços, endpoints, persistência, integrações |
| Frontend Agent | telas, formulários, estados da UI |
| Security Agent | autenticação, autorização, revisão de acesso |
| QA Agent | testes unitários, integração, e2e, regressão |
| Observability Agent | logs, métricas, traces, alertas |
| Documentation Agent | manutenção do contexto e documentação técnica |
| Human Supervisor | aprovação final, arbitragem, decisões críticas |

## Dependências críticas do projeto
- contexto compartilhado estável
- multi-tenancy resolvida cedo
- autorização implementada antes do piloto
- consentimento implementado antes do compartilhamento externo
- auditoria funcionando antes de uso sensível
- observabilidade mínima antes de rollout real

## Riscos principais
- escopo excessivo antes do piloto
- agentes com contexto divergente
- falhas de segregação entre tenants
- front-end começar sem contratos estáveis
- overengineering antes de validar o uso real
- falta de métricas para orientar decisões

## Checklist de transição entre fases
Antes de iniciar a próxima fase, validar:
- entregáveis da fase atual concluídos
- testes mínimos executados
- documentação atualizada
- dependências liberadas
- aprovação do supervisor humano registrada

## Próximos documentos recomendados
Após este roadmap, gerar:
- `sprint-plan.md`
- `epics-and-stories.md`
- `task-breakdown-by-agent.md`
- `definition-of-done.md`
- `risk-register.md`
