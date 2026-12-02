# Agentes

Cada agente é um arquivo em `agents/` com frontmatter (`name`, `description`, `model`, `tools`) e instruções.

## df-builder
- **Modelo padrão:** haiku
- **Ferramentas:** Read, Write, Edit, Bash, Grep, Glob
- **Modos:** `BUILD` (implementa o plano) e `FIX` (aplica correções vindas do tester/reviewer)
- **Entrada:** caminho do plano, fatia/PR alvo, modo
- **Faz:** branch `feat/<slug>`, commits pequenos, testes do plano, `gh pr create`, mantém a descrição da PR
- **Não faz:** merge, force-push, apagar ou desativar testes, ampliar escopo, redesenhar o plano
- **Retorno (máx. 15 linhas):** link da PR, arquivos alterados, incertezas, confiança (alta/média/baixa)
- **Economia:** lê só o que o plano cita; roda só o teste do arquivo alterado; usa Edit em vez de reescrever

## df-tester
- **Modelo padrão:** haiku (sonnet em features L e no fix-flow)
- **Ferramentas:** Read, Bash, Grep, Glob (não edita código de produção)
- **Modos:** `PROPOSE` (só lista) e `EXECUTE` (só o aprovado)
- **Cobre:** critérios de aceite, bordas, regressão, erros e entradas inválidas; segurança, performance e acessibilidade quando aplicável
- **Saída:** `STATUS: PASS` ou `STATUS: FAIL` + relatório de falhas com passos de reprodução, esperado vs obtido, hipótese e arquivo/linha provável
- **Documenta:** seção `Testes` da PR (edita só ela)

## df-reviewer
- **Modelo padrão:** sonnet (opus em L, no fix-flow e no chore-flow)
- **Ferramentas:** Read, Bash, Grep, Glob (somente leitura)
- **Verifica:** critérios de aceite, corretude, concorrência, erros, segurança, performance, compatibilidade, legibilidade, convenções, qualidade dos testes
- **Saída:** `[BLOCKER|MAJOR|MINOR|NIT] arquivo:linha` com problema, impacto e sugestão; `VEREDITO: APROVADO` ou `MUDANÇAS NECESSÁRIAS`
- **Regra:** só aponta o que consegue justificar lendo o código; hipóteses são marcadas como tal

## df-teacher
- **Modelo padrão:** sonnet
- **Ferramentas:** Read, Bash, Grep, Glob (somente leitura)
- **Entrega:** resumo em uma frase, visão user-friendly, visão técnica profunda (arquitetura, fluxo com arquivo e função reais, trechos comentados, decisões, conceitos, casos de borda), qualidade, operação/rollback, 3 perguntas para fixar
- **Regra:** nunca inventa; se algo não está claro, diz

## df-plan-validator
- **Modelo padrão:** sonnet (opus no chore-flow)
- **Ferramentas:** Read, Bash, Grep, Glob (somente leitura)
- **Confere:** existência de arquivos/funções citados, completude, rastreabilidade critério→teste→código, executabilidade por modelo pequeno, impacto esquecido, convenções, ordem das fatias, riscos
- **Saída:** problemas com seção, evidência e correção sugerida; `PRONTO PARA EXECUÇÃO: SIM|NÃO`

## Por que o prefixo `df-`
Evita colisão com agentes que você ou o time já tenham (`builder`, `reviewer` são nomes comuns) e deixa explícito de onde vêm.
