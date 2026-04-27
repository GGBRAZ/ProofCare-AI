# Definition of Done — ProofCare AI

A Definition of Done (DoD) garante que todas as entregas do ProofCare AI atendam ao padrão mínimo de qualidade, consistência e completude.

---

## Critérios Gerais
- Código compila sem erros.
- Todos os testes automatizados passam.
- Não há violações de segurança.
- Não há violações de multi‑tenant.
- Não há violações de autorização.
- Não há violações de domínio.
- Logs e métricas seguem o padrão de observabilidade.
- Documentação atualizada.
- Nenhum agente viola o contexto-base.
- Governance Agent valida a entrega.
- AutoFix Agent não encontra correções pendentes.
- Supervisor Humano aprova quando necessário.

---

## Critérios de Backend
- Endpoints implementados e documentados.
- Validações aplicadas.
- Regras de negócio consistentes com o Domain Agent.
- Testes unitários e de integração criados.
- Segurança aplicada (authz, authn, rate limits, etc.).

---

## Critérios de Frontend
- Fluxos funcionais completos.
- UI consistente com guidelines.
- Testes de interface e regressão.
- Tratamento de erros implementado.
- Integração com backend validada.

---

## Critérios de Segurança
- Nenhum dado sensível exposto.
- Permissões validadas.
- Multi‑tenant isolado.
- Logs seguros.

---

## Critérios de QA
- Todos os critérios de aceitação atendidos.
- Testes manuais e automatizados executados.
- Bugs críticos resolvidos.

---

## Critérios de Documentação
- ADRs criados quando necessário.
- Arquivos de contexto atualizados.
- Notas de release preparadas.

---

## Conclusão
Uma tarefa só é considerada **DONE** quando todos os critérios acima forem atendidos.
