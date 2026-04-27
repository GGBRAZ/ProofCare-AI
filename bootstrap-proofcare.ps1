# ============================================
# ProofCare AI - Full Repository Bootstrap Script (.NET 10.0.103)
# Creates folder structure, context files, .gitignore,
# initializes .NET 10 solution (.slnx) and projects.
# ============================================

Write-Host "Initializing ProofCare AI repository with .NET 10.0.103..." -ForegroundColor Cyan

# ---------------------------
# 1. Folder Structure
# ---------------------------

$folders = @(
    "docs",
    "docs/ai-context",
    "docs/product",
    "docs/adr",
    "src",
    "src/BuildingBlocks",
    "src/Modules",
    "src/Modules/Organizations",
    "src/Modules/Identity",
    "src/WebApp",
    "src/Api",
    "tests",
    "tests/UnitTests",
    "tests/IntegrationTests",
    "tests/ArchitectureTests"
)

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
        Write-Host "Created folder: $folder"
    }
}

# ---------------------------
# 2. AI Context Files
# ---------------------------

$aiContextFiles = @{
    "docs/ai-context/system-context.md"          = "# System Context`nTODO"
    "docs/ai-context/project-context.md"         = "# Project Context`nTODO"
    "docs/ai-context/glossary.md"                = "# Glossary`nTODO"
    "docs/ai-context/ddd-guidelines.md"          = "# DDD Guidelines`nTODO"
    "docs/ai-context/coding-standards.md"        = "# Coding Standards`nTODO"
    "docs/ai-context/folder-structure.md"        = "# Folder Structure`nTODO"
    "docs/ai-context/multi-tenant-strategy.md"   = "# Multi-Tenant Strategy`nTODO"
    "docs/ai-context/authorization-matrix.md"    = "# Authorization Matrix`nTODO"
    "docs/ai-context/observability.md"           = "# Observability`nTODO"
    "docs/ai-context/security-baseline.md"       = "# Security Baseline`nTODO"
    "docs/ai-context/billing-model.md"           = "# Billing Model`nTODO"
    "docs/ai-context/integration-guidelines.md"  = "# Integration Guidelines`nTODO"
    "docs/ai-context/roadmap.md"                 = "# Roadmap`nTODO"
    "docs/ai-context/epics-and-stories.md"       = "# Epics and Stories`nTODO"
    "docs/ai-context/task-breakdown-by-agent.md" = "# Task Breakdown by Agent`nTODO"
    "docs/ai-context/risk-register.md"           = "# Risk Register`nTODO"
}

foreach ($file in $aiContextFiles.Keys) {
    if (-not (Test-Path $file)) {
        New-Item -ItemType File -Path $file -Value $aiContextFiles[$file] | Out-Null
        Write-Host "Created file: $file"
    }
}

# ---------------------------
# 3. Product Docs
# ---------------------------

$productFiles = @{
    "docs/product/sprint-plan.md"           = "# Sprint Plan`nTODO"
    "docs/product/definition-of-done.md"    = "# Definition of Done`nTODO"
    "docs/product/backlog.md"               = "# Backlog`nTODO"
}

foreach ($file in $productFiles.Keys) {
    if (-not (Test-Path $file)) {
        New-Item -ItemType File -Path $file -Value $productFiles[$file] | Out-Null
        Write-Host "Created file: $file"
    }
}

# ---------------------------
# 4. .gitignore
# ---------------------------

$gitignore = @"
############################
# .NET / C# / ASP.NET Core #
############################
bin/
obj/
out/
*.user
*.suo
*.log
.vs/
*.nupkg
packages/
.nuget/
Migrations/*Designer.cs
Migrations/*Snapshot.cs
appsettings.Development.json
appsettings.Local.json
*.secret.json

############################
# Frontend (React / Node)  #
############################
node_modules/
dist/
build/
.env
.env.*
npm-debug.log*
yarn-debug.log*

############################
# Docker                   #
############################
docker-data/
docker-compose.override.yml

############################
# OS / Editor              #
############################
.DS_Store
Thumbs.db
.vscode/
.history/

############################
# Misc                     #
############################
*.tmp
*.temp
*.bak
*.swp
*.lock
coverage/
"@

Set-Content -Path ".gitignore" -Value $gitignore
Write-Host "Created .gitignore"

# ---------------------------
# 5. README.md
# ---------------------------

if (-not (Test-Path "README.md")) {
    Set-Content -Path "README.md" -Value "# ProofCare AI`nInitial repository setup."
    Write-Host "Created README.md"
}

# ---------------------------
# 6. docker-compose for PostgreSQL
# ---------------------------

$dockerCompose = @"
version: '3.9'
services:
  postgres:
    image: postgres:16
    container_name: proofcare-postgres
    restart: always
    environment:
      POSTGRES_USER: proofcare
      POSTGRES_PASSWORD: proofcare
      POSTGRES_DB: proofcare
    ports:
      - "5432:5432"
    volumes:
      - ./docker-data/postgres:/var/lib/postgresql/data
"@

Set-Content -Path "docker-compose.yml" -Value $dockerCompose
Write-Host "Created docker-compose.yml"

# ---------------------------
# 7. Initialize .NET 10 Solution (.slnx)
# ---------------------------

Write-Host "Creating .NET 10 solution and projects (.slnx)..." -ForegroundColor Yellow

dotnet new sln -n ProofCare   # Creates ProofCare.slnx

dotnet new webapi -n ProofCare.Api -o src/Api --framework net10.0
dotnet new classlib -n ProofCare.BuildingBlocks -o src/BuildingBlocks --framework net10.0
dotnet new classlib -n ProofCare.Modules.Organizations -o src/Modules/Organizations --framework net10.0
dotnet new classlib -n ProofCare.Modules.Identity -o src/Modules/Identity --framework net10.0

dotnet sln ProofCare.slnx add src/Api/ProofCare.Api.csproj
dotnet sln ProofCare.slnx add src/BuildingBlocks/ProofCare.BuildingBlocks.csproj
dotnet sln ProofCare.slnx add src/Modules/Organizations/ProofCare.Modules.Organizations.csproj
dotnet sln ProofCare.slnx add src/Modules/Identity/ProofCare.Modules.Identity.csproj

Write-Host "Solution and projects created using .NET 10.0.103 (.slnx)."

# ---------------------------
# 8. Add Healthcheck Endpoint
# ---------------------------

$healthcheck = @"
app.MapGet("/health", () => Results.Ok(new { status = "healthy" }));
"@

Add-Content -Path "src/Api/Program.cs" -Value $healthcheck
Write-Host "Added healthcheck endpoint."

# ---------------------------
# Done
# ---------------------------

Write-Host "`nProofCare AI repository initialized successfully with .NET 10.0.103 and .slnx!" -ForegroundColor Green
