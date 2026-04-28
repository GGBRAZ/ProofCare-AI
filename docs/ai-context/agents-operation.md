# Agents Operation — ProofCare AI

## Objetivo
Descrever como os agentes do ProofCare AI interagem entre si, como executam suas responsabilidades, como se comunicam, como resolvem conflitos e como mantêm o contexto-base consistente, seguro e atualizado.

Este documento define o **ciclo operacional completo** do ecossistema multi‑agente.

---

# 1. Princípios de Operação

1. **Cada agente tem um papel claro e limitado.**
2. **Nenhum agente toma decisões fora do seu escopo.**
3. **Todos os agentes usam o contexto-base como fonte única de verdade.**
4. **O Governance Agent audita.**
5. **O AutoFix Agent corrige.**
6. **O Supervisor Humano decide.**
7. **O Documentation Agent mantém tudo atualizado.**
8. **Agentes nunca contradizem o Supervisor Humano.**
9. **Agentes nunca contradizem o contexto-base.**
10. **Toda ação deve ser rastreável.**

---

# 2. Ciclo Operacional dos Agentes

O ciclo completo funciona assim:

Product Agent → Domain Agent → Backend/Frontend Agents
↓
Security Agent → QA Agent
↓
Governance Agent (audita)
↓
AutoFix Agent (corrige)
↓
Governance Agent (revalida)
↓
Documentation Agent (atualiza)
↓
Supervisor Humano (aprova)


Este fluxo garante:

- consistência  
- segurança  
- rastreabilidade  
- governança  
- ausência de contradições  

---

# 3. Fluxo Detalhado por Etapa

## 3.1. Etapa de Planejamento
**Responsáveis:** Product Agent, Domain Agent

- Product Agent define histórias e critérios.
- Domain Agent valida regras de negócio.
- Ambos garantem alinhamento com o roadmap.

**Saída:** histórias refinadas e aprovadas.

---

## 3.2. Etapa de Implementação
**Responsáveis:** Backend Agent, Frontend Agent

- Backend implementa serviços, endpoints e regras.
- Frontend implementa telas, fluxos e UI segura.
- Ambos seguem o domínio e o contexto-base.

**Saída:** funcionalidades implementadas.

---

## 3.3. Etapa de Segurança
**Responsável:** Security Agent

- valida autorização  
- valida multi-tenant  
- valida exposição de dados  
- valida uploads  
- valida logs sensíveis  

**Saída:** sistema seguro e validado.

---

## 3.4. Etapa de Qualidade
**Responsável:** QA Agent

- testa fluxos  
- testa regras  
- testa permissões  
- testa multi-tenant  
- testa UI  

**Saída:** funcionalidades aprovadas.

---

## 3.5. Etapa de Auditoria
**Responsável:** Governance Agent

O Governance Agent verifica:

- violações de contexto  
- violações de domínio  
- violações de segurança  
- violações de autorização  
- violações de multi-tenant  
- inconsistências entre agentes  
- divergências de documentação  
- ausência de seções obrigatórias  
- referências quebradas  

**Saída:** relatório de conformidade.

---

## 3.6. Etapa de Correção Automática
**Responsável:** AutoFix Agent

O AutoFix Agent:

- lê o relatório do Governance Agent  
- corrige violações simples  
- harmoniza arquivos  
- adiciona seções faltantes  
- corrige referências  
- atualiza agentes  
- mantém consistência  

**Saída:** arquivos corrigidos.

---

## 3.7. Etapa de Revalidação
**Responsável:** Governance Agent

Após o AutoFix:

- revalida tudo  
- garante que as correções não criaram novas violações  
- gera relatório final  

**Saída:** conformidade garantida.

---

## 3.8. Etapa de Documentação
**Responsável:** Documentation Agent

- atualiza arquivos  
- registra decisões  
- mantém o contexto-base íntegro  
- cria ADRs quando necessário  

**Saída:** documentação atualizada.

---

## 3.9. Etapa de Aprovação
**Responsável:** Supervisor Humano

O Supervisor Humano:

- aprova correções sensíveis  
- resolve conflitos  
- valida decisões críticas  
- garante alinhamento com o roadmap  

**Saída:** aprovação final.

---

# 4. Comunicação entre Agentes

## 4.1. Comunicação direta
Agentes podem solicitar informações uns aos outros, mas:

- nunca alteram arquivos de outro agente  
- nunca assumem decisões de outro agente  
- nunca ultrapassam seu escopo  

## 4.2. Comunicação indireta
Acontece via:

- contexto-base  
- relatórios  
- ADRs  
- scripts de validação  
- scripts de correção  

---

# 5. Resolução de Conflitos

Quando há conflito:

1. Governance Agent detecta  
2. AutoFix Agent tenta corrigir  
3. Governance Agent revalida  
4. Supervisor Humano decide  

---

# 6. Regras de Segurança Operacional

- nenhum agente pode alterar o roadmap  
- nenhum agente pode alterar o domínio sem validação  
- nenhum agente pode alterar políticas de segurança  
- nenhum agente pode alterar multi-tenant  
- AutoFix Agent nunca altera conteúdo sensível sem aprovação  

---

# 7. Critérios de Sucesso do Sistema Multi‑Agente

O sistema é considerado saudável quando:

- não há violações pendentes  
- todos os agentes seguem o contexto  
- documentação está atualizada  
- supervisor humano aprova entregas  
- governança está funcionando  
- correções automáticas são mínimas  
- não há divergências entre agentes  

---

# 8. Evolução Futura

- integração com CI/CD  
- relatórios HTML automáticos  
- agente de sincronização de decisões  
- agente de análise de impacto  
- agente de otimização de backlog  

---

# 9. Conclusão

Este documento define o **coração operacional** do ecossistema multi‑agente do ProofCare AI.  
Ele garante que:

- agentes trabalham juntos  
- agentes não se contradizem  
- agentes seguem o contexto  
- agentes são auditados  
- agentes são corrigidos  
- agentes são supervisionados  

E que o sistema permanece:

- seguro  
- consistente  
- governado  
- escalável  
- confiável  
