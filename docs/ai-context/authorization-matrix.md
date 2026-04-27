# Authorization Matrix — ProofCare AI

## Papéis
- PlatformAdmin
- OrganizationAdmin
- Manager
- Professional
- ResponsibleViewer

## Permissões principais

| Ação | Admin | Manager | Professional | ResponsibleViewer |
|------|--------|----------|--------------|-------------------|
| Criar organização | ✔ | ✖ | ✖ | ✖ |
| Criar usuário | ✔ | ✔ | ✖ | ✖ |
| Cadastrar pessoa atendida | ✔ | ✔ | ✔ | ✖ |
| Registrar atendimento | ✔ | ✔ | ✔ | ✖ |
| Ver atualizações | ✔ | ✔ | ✔ | ✔ (limitado) |
| Enviar atualização | ✔ | ✔ | ✔ | ✖ |
| Ver auditoria | ✔ | ✔ | ✖ | ✖ |

## Regras
- policies explícitas
- validação por tenant + papel
- ações sensíveis exigem permissão explícita
