# Changelog

## 1.0.0 — 2026-12-02
### Adicionado
- Fluxos `/feature-flow`, `/fix-flow` e `/chore-flow`
- Agentes `df-builder`, `df-tester`, `df-reviewer`, `df-teacher` e `df-plan-validator`
- Template de plano (`plan-template.md`) e validação de plano contra o código real
- Política de modelos por etapa e complexidade, com escalonamento por reincidência
- Testes com permissão explícita do usuário (PROPOSE/EXECUTE)
- Loops de correção (tester/reviewer → builder) com limite de 3 ciclos
- Professor detalhado (visão técnica e user-friendly)
- Configuração opcional por projeto (`.devflow/config.md`)
- Instalação por plugin ou `install.sh`; `scripts/validate.sh` e CI
