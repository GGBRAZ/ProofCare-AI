# Uso do Contexto pelos Agentes — ProofCare AI

## Objetivo
Definir como cada agente deve utilizar os arquivos de contexto do projeto para garantir alinhamento, consistência e previsibilidade.

## Princípios gerais
1. **Todo agente deve consultar o contexto antes de agir.**
2. **Nenhum agente pode contradizer o conteúdo de `/docs/ai-context`.**
3. **Mudanças no contexto só podem ser feitas pelo Documentation Agent com aprovação do Human Supervisor.**
4. **Agentes devem citar explicitamente qual parte do contexto estão usando ao tomar decisões.**
5. **Se houver conflito entre arquivos, o Human Supervisor decide.**
6. **Agentes nunca assumem informações fora do contexto.**
7. **Agentes devem pedir atualização do contexto quando detectarem lacunas.**

## Arquivos que compõem o contexto-base
- system-context.md  
- project-context.md  
- glossary.md  
- ddd-guidelines.md  
- coding-standards.md  
- folder-structure.md  
- multi-tenant-strategy.md  
- authorization-matrix.md  
- observability.md  
- security-baseline.md  
- billing-model.md  
- integration-guidelines.md  
- roadmap.md  
- epics-and-stories.md  
- task-breakdown-by-agent.md  
- risk-register.md  
- agents-overview.md  
- agent-*.md (todos os agentes)

## Regras de uso
### 1. Antes de iniciar qualquer tarefa
O agente deve:
- ler o arquivo do próprio papel (ex.: agent-backend.md)
- ler o arquivo relacionado ao tema da tarefa (ex.: multi-tenant-strategy.md)
- ler o épico e história correspondente
- validar se há dependências com outros agentes

### 2. Durante a execução
O agente deve:
- seguir estritamente o conteúdo do contexto
- citar trechos relevantes quando justificar decisões
- registrar dúvidas no backlog ou para o supervisor humano

### 3. Ao finalizar uma entrega
O agente deve:
- verificar se a entrega está alinhada ao contexto
- solicitar ao Documentation Agent atualização se necessário
- registrar decisões importantes como ADR

### 4. Quando o contexto mudar
Todos os agentes devem:
- revisar o arquivo alterado
- ajustar suas entregas futuras
- comunicar impactos ao Product Agent

## Critérios de conformidade
Um agente está em conformidade quando:
- não contradiz o contexto
- usa o contexto como fonte primária de verdade
- mantém rastreabilidade entre tarefa → história → contexto
- solicita atualização quando necessário

## Violação de contexto
Se um agente violar o contexto:
- o Human Supervisor intervém
- o Documentation Agent corrige inconsistências
- o agente deve refazer a entrega

## Benefícios esperados
- alinhamento entre agentes
- previsibilidade
- ausência de contradições
- documentação sempre atualizada
- decisões rastreáveis
