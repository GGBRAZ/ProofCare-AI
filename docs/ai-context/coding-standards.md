# Coding Standards — ProofCare AI

## Objetivo
Padronizar estilo de código, nomenclatura e decisões de engenharia.

## Princípios
- clareza antes de esperteza
- nomes explícitos
- funções pequenas
- responsabilidade única
- regras de negócio fora de controllers
- evitar acoplamento acidental

## Convenções gerais
- inglês para código
- português apenas para textos de negócio
- nomes completos
- comentários apenas para decisões

## .NET
- PascalCase para classes e métodos públicos
- camelCase para variáveis e parâmetros
- interfaces com prefixo I
- DTOs com sufixo Request/Response/Dto
- handlers com sufixo Handler
- validators com sufixo Validator

## Métodos
- uma intenção principal
- validar cedo
- retornar cedo
- evitar indentação profunda

## Erros
- exceções apenas para casos excepcionais
- erros esperados retornam resultados padronizados

## Persistência
- repositórios sem lógica de negócio
- queries pesadas explícitas

## Testes
- nomes descritivos
- foco em comportamento
- regras críticas sempre testadas
