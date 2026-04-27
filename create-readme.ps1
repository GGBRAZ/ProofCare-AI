# create-readme.ps1
# ProofCare AI - README.md Generator Script (corrigido)
# Gera README.md em UTF-8 com BOM e faz backup do README existente

Write-Host "Gerando README.md com encoding UTF-8 BOM..." -ForegroundColor Cyan

$path = "README.md"
$backupPath = "README.md.bak"

# Faz backup do README existente, se houver
if (Test-Path $path) {
    Copy-Item -Path $path -Destination $backupPath -Force
    Write-Host "Backup criado em $backupPath" -ForegroundColor Yellow
}

# Conteúdo do README (usar here-string sem interpolação para evitar problemas com $)
$content = @'
# ProofCare AI

O **ProofCare AI** é um ecossistema moderno baseado em **arquitetura multi‑agente**, projetado para garantir consistência, governança, segurança e automação inteligente em todas as etapas do ciclo de desenvolvimento de software.

Este repositório contém:

- Estrutura completa do projeto
- Documentação de contexto para agentes
- Arquitetura multi‑agente
- Scripts de automação e governança
- Solução .NET 10.0.103 (.slnx)
- Módulos de backend
- Base para WebApp
- Testes automatizados

---

## 🚀 Visão Geral

O ProofCare AI combina:

- **Agentes especializados** (Product, Domain, Backend, Frontend, Security, QA, Documentation)
- **Agentes de governança** (Governance Agent e AutoFix Agent)
- **Supervisor Humano**
- **Contexto-base unificado**
- **Scripts de automação**
- **Infraestrutura .NET 10 + PostgreSQL**

O objetivo é criar um ambiente onde:

- decisões são consistentes
- violações são detectadas automaticamente
- correções são aplicadas de forma segura
- documentação permanece atualizada
- o time humano atua apenas no que importa

---

## 📁 Estrutura do Repositório

docs/
ai-context/        → contexto-base dos agentes
product/           → artefatos de produto
adr/               → decisões arquiteturais

src/
Api/               → API principal (.NET 10)
BuildingBlocks/    → blocos reutilizáveis
Modules/
Organizations/   → módulo de organizações
Identity/        → módulo de identidade
WebApp/            → frontend (futuro)

tests/
UnitTests/
IntegrationTests/
ArchitectureTests/


---

## 🧠 Arquitetura Multi‑Agente

O ProofCare AI utiliza um conjunto de agentes especializados:

### Agentes de Execução
- Product Agent
- Domain Agent
- Backend Agent
- Frontend Agent
- Security Agent
- QA Agent
- Documentation Agent

### Agentes de Governança
- Governance Agent (audita)
- AutoFix Agent (corrige)

### Supervisor Humano
Responsável por decisões críticas e aprovação final.

O fluxo operacional completo está documentado em:

docs/ai-context/agents-operation.md


---

## 🛠️ Requisitos

- **.NET SDK 10.0.103**
- **Docker + Docker Compose**
- **PostgreSQL 16**
- **PowerShell 7+**

---

## ⚙️ Inicialização do Projeto

Para configurar todo o repositório automaticamente, execute:

./bootstrap-proofcare.ps1


Esse script cria:

- Estrutura de pastas
- Arquivos de contexto
- Solução `.slnx`
- Projetos base (.NET 10)
- docker-compose
- Endpoint de healthcheck
- Configurações iniciais

---

## 🧩 Contexto Base dos Agentes

Todos os agentes utilizam o contexto localizado em:

docs/ai-context/


Incluindo:

- system-context.md
- project-context.md
- glossary.md
- ddd-guidelines.md
- multi-tenant-strategy.md
- authorization-matrix.md
- security-baseline.md
- observability.md
- roadmap.md
- epics-and-stories.md
- risk-register.md
- agents-operation.md

Esse contexto é a **fonte única de verdade** do ecossistema.

---

## 🔍 Governança Automática

O repositório inclui:

### ✔ Governance Agent
Audita violações, inconsistências e divergências.

### ✔ AutoFix Agent
Corrige automaticamente violações simples e mantém consistência.

### ✔ Scripts de Governança
- `validate-agents.ps1`
- `autofix-agents.ps1`
- `create-governance-agent.ps1`
- `create-autofix-agent.ps1`

---

## 🧪 Testes

O repositório já inclui estrutura para:

- Testes unitários
- Testes de integração
- Testes de arquitetura

---

## 🐘 Banco de Dados

O ambiente PostgreSQL pode ser iniciado com:

docker-compose up -d


---

## 📄 Licença

[Definir licença aqui]

---

## 📬 Contato

[Adicionar informações de contato ou organização]
'@

# Gravar arquivo em UTF-8 com BOM para evitar problemas de encoding
$utf8Bom = New-Object System.Text.UTF8Encoding $true
[System.IO.File]::WriteAllText($path, $content, $utf8Bom)

Write-Host "README.md gerado com sucesso em UTF-8 BOM!" -ForegroundColor Green
