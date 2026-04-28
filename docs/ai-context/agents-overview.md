# Agents Overview — ProofCare AI

## Objetivo
Descrever o modelo de agentes do ProofCare AI, seus papéis, responsabilidades, limites e formas de colaboração.

## Lista de agentes
- Product Agent
- Domain Agent
- Backend Agent
- Frontend Agent
- Security Agent
- QA Agent
- Observability Agent
- Documentation Agent
- Human Supervisor

## Princípios gerais
- cada agente tem um papel claro e limitado
- agentes não tomam decisões fora do seu escopo
- agentes sempre consultam o contexto-base antes de agir
- agentes nunca contradizem o supervisor humano
- agentes trabalham em paralelo, mas com rastreabilidade
- agentes produzem artefatos consistentes e verificáveis

## Fluxo de colaboração
1. Product Agent define histórias e critérios.
2. Domain Agent define entidades, invariantes e eventos.
3. Backend Agent implementa serviços, endpoints e persistência.
4. Frontend Agent implementa telas e fluxos.
5. Security Agent revisa riscos e políticas.
6. QA Agent valida comportamento e critérios.
7. Observability Agent instrumenta logs, métricas e traces.
8. Documentation Agent atualiza o contexto.
9. Human Supervisor aprova e resolve conflitos.

## Regras de operação
- agentes devem sempre usar o conteúdo de `/docs/ai-context`
- agentes devem registrar decisões relevantes
- agentes devem evitar sobre-engenharia
- agentes devem priorizar simplicidade e segurança
- agentes devem manter consistência com o roadmap

## Critérios de sucesso
- entregas previsíveis
- comunicação clara
- ausência de contradições entre agentes
- documentação sempre atualizada
