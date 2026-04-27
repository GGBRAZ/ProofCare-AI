# Task Breakdown by Agent — ProofCare AI

## Objetivo
Organizar o trabalho por papel de agente, permitindo execução paralela, previsível e coordenada.

## Agentes envolvidos
- Product Agent  
- Domain Agent  
- Backend Agent  
- Frontend Agent  
- Security Agent  
- QA Agent  
- Observability Agent  
- Documentation Agent  
- Human Supervisor  

---

# Épico 1: Onboarding

### Product Agent
- Refinar e priorizar histórias de onboarding  
- Definir critérios de aceitação  
- Revisar fluxo de criação de organização e convite de usuários  

### Domain Agent
- Definir entidades Organization e User  
- Definir invariantes (ex.: organização precisa de admin inicial)  
- Propor eventos: `OrganizationCreated`, `UserInvited`, `UserActivated`  

### Backend Agent
- Implementar endpoints de criação de organização  
- Implementar convite e ativação de usuários  
- Implementar persistência inicial  
- Implementar autenticação base (JWT ou equivalente)  

### Frontend Agent
- Implementar tela de login  
- Implementar formulário de criação de organização  
- Implementar fluxo de convite de usuários  

### Security Agent
- Validar regras de senha  
- Implementar autorização inicial por papel  
- Revisar exposição de dados no onboarding  

### QA Agent
- Criar testes de integração para cadastro e login  
- Criar testes de validação de dados  

### Documentation Agent
- Atualizar documentação de onboarding  
- Atualizar contexto de organização e usuário  

### Observability Agent
- Instrumentar logs de onboarding  
- Criar métricas de criação de usuário e organização  

### Human Supervisor
- Revisar fluxo de onboarding  
- Aprovar critérios de aceitação  

---

# Épico 2: Cadastro Operacional

### Product Agent
- Refinar histórias de cadastro de pessoa atendida e vínculo com responsável  
- Definir critérios de aceitação para cada fluxo  
- Validar regras de visibilidade e escopo  

### Domain Agent
- Definir entidades: `CareSubject`, `ResponsibleParty`  
- Definir invariantes (ex.: responsável deve ter vínculo válido)  
- Propor eventos: `CareSubjectCreated`, `ResponsiblePartyLinked`  

### Backend Agent
- Implementar endpoints de cadastro de pessoa atendida  
- Implementar vínculo com responsável  
- Implementar buscas e filtros básicos  
- Validar tenant e escopo em todas as consultas  

### Frontend Agent
- Criar formulários de cadastro  
- Criar listagem de pessoas atendidas  
- Criar tela de vínculo com responsável  

### Security Agent
- Validar regras de permissão por papel  
- Garantir que ResponsibleViewer não veja dados indevidos  
- Revisar payloads e dados sensíveis  

### QA Agent
- Criar testes de cadastro e vínculo  
- Criar testes de busca e listagem  
- Criar testes de permissão negativa  

### Documentation Agent
- Atualizar documentação de entidades e fluxos  
- Documentar regras de vínculo e visibilidade  

### Observability Agent
- Instrumentar logs de cadastro  
- Criar métricas de volume por tenant  

### Human Supervisor
- Aprovar fluxos e critérios de aceitação  

---

# Épico 3: Registro de Atendimento

### Product Agent
- Refinar histórias de criação e conclusão de atendimento  
- Definir critérios de aceitação para notas e timeline  

### Domain Agent
- Definir entidade `Encounter`  
- Definir invariantes (ex.: atendimento só pode ser concluído uma vez)  
- Propor eventos: `EncounterCreated`, `EncounterCompleted`, `EncounterNoteAdded`  

### Backend Agent
- Implementar criação de atendimento  
- Implementar adição de notas  
- Implementar conclusão de atendimento  
- Atualizar timeline automaticamente  

### Frontend Agent
- Criar tela de registro de atendimento  
- Criar interface para adicionar notas  
- Exibir timeline da pessoa atendida  

### Security Agent
- Validar permissão de profissionais  
- Garantir que atendimentos não vazem entre tenants  
- Revisar logs para evitar dados clínicos sensíveis  

### QA Agent
- Criar testes de fluxo completo  
- Criar testes de timeline  
- Criar testes de permissão  

### Documentation Agent
- Documentar fluxo de atendimento  
- Atualizar eventos e regras de domínio  

### Observability Agent
- Instrumentar traces de criação e conclusão  
- Criar métricas de tempo médio de atendimento  

### Human Supervisor
- Validar fluxo e critérios de aceitação  

---

# Épico 4: Consentimentos

### Product Agent
- Refinar histórias de registro e revisão de consentimentos  
- Definir critérios de aceitação para bloqueios  

### Domain Agent
- Definir entidade `ConsentRecord`  
- Definir invariantes (ex.: consentimento revogado bloqueia envio)  
- Propor eventos: `ConsentGranted`, `ConsentRevoked`  

### Backend Agent
- Implementar registro de consentimento  
- Implementar revisão de histórico  
- Integrar consentimento com fluxo de compartilhamento  

### Frontend Agent
- Criar tela de consentimentos  
- Exibir histórico e status atual  

### Security Agent
- Validar regras de permissão  
- Garantir que consentimentos não vazem entre tenants  

### QA Agent
- Criar testes de bloqueio sem consentimento  
- Criar testes de revisão de histórico  

### Documentation Agent
- Documentar regras de consentimento  
- Atualizar eventos e fluxos  

### Observability Agent
- Instrumentar logs de consentimento  
- Criar métricas de consentimentos ativos por tenant  

### Human Supervisor
- Validar regras e critérios de aceitação  

---

# Épico 5: Compartilhamento de Atualizações

### Product Agent
- Refinar histórias de geração e envio de resumo  
- Definir critérios de aceitação para visibilidade  

### Domain Agent
- Definir entidade `ShareUpdate`  
- Propor eventos: `ShareUpdateDrafted`, `ShareUpdateSent`  

### Backend Agent
- Implementar geração de resumo  
- Implementar envio controlado  
- Validar consentimento antes do envio  
- Registrar auditoria  

### Frontend Agent
- Criar tela de resumo compartilhável  
- Criar fluxo de envio  

### Security Agent
- Validar permissão de envio  
- Garantir que ResponsibleViewer só veja conteúdo liberado  

### QA Agent
- Criar testes de bloqueio sem consentimento  
- Criar testes de envio permitido  

### Documentation Agent
- Documentar fluxo de compartilhamento  
- Atualizar regras de visibilidade  

### Observability Agent
- Instrumentar métricas de compartilhamento  
- Criar alertas para falhas de envio  

### Human Supervisor
- Validar fluxo e critérios de aceitação  

---

# Épico 6: Auditoria

### Product Agent
- Refinar histórias de registro e consulta  
- Definir critérios de aceitação  

### Domain Agent
- Definir entidade `AuditEvent`  
- Propor evento: `AuditEventRegistered`  

### Backend Agent
- Implementar registro automático de eventos sensíveis  
- Implementar consulta paginada e filtrada  

### Frontend Agent
- Criar tela de auditoria básica  
- Criar filtros essenciais  

### Security Agent
- Validar permissão de acesso à auditoria  
- Garantir que dados sensíveis não apareçam em logs  

### QA Agent
- Criar testes de auditoria  
- Criar testes de permissão negativa  

### Documentation Agent
- Documentar eventos auditáveis  
- Atualizar runbook de incidentes  

### Observability Agent
- Integrar auditoria com logs estruturados  
- Criar métricas de eventos sensíveis  

### Human Supervisor
- Validar critérios de aceitação  

---

# Épico 7: Frontend MVP

### Product Agent
- Refinar telas principais  
- Validar navegação e usabilidade  

### Domain Agent
- Validar consistência da linguagem ubíqua na UI  

### Backend Agent
- Garantir que endpoints suportem todas as telas  

### Frontend Agent
- Implementar login  
- Implementar dashboard  
- Implementar listagens e detalhes  
- Implementar formulários  
- Implementar autorização na UI  

### Security Agent
- Validar exposição de dados no frontend  
- Revisar tokens e escopo  

### QA Agent
- Criar smoke tests  
- Criar testes de interface  

### Documentation Agent
- Atualizar documentação de telas  
- Criar guia de navegação  

### Observability Agent
- Instrumentar erros de UI  
- Criar métricas de uso por tela  

### Human Supervisor
- Validar experiência do usuário  

---

# Regras de preenchimento
- Cada épico deve ter tarefas claras por agente  
- Tarefas devem ser observáveis e verificáveis  
- Cada tarefa deve se relacionar a uma história de usuário  
- Deve existir rastreabilidade entre épico → história → tarefa → teste  
