# Solução de problemas

## O comando `/feature-flow` (ou outro) não aparece
1. **Local errado.** Instalação manual: os arquivos precisam estar em `~/.claude/skills/<nome>/SKILL.md` (global) ou `<projeto>/.claude/skills/<nome>/SKILL.md`. Rode `./install.sh` e confira com `ls -R ~/.claude/skills`.
2. **Sessão antiga.** Se a pasta não existia ao abrir o Claude Code, reinicie (`/exit` e `claude`).
3. **Confira o carregamento:** `/skills` e `/agents`.
4. **Versão antiga:** `claude update`. Em versões antigas, copie a skill para `.claude/commands/<nome>.md`.
5. **Plugin:** os comandos podem estar com prefixo (`/devflow:feature-flow`). Digite `/devflow` para ver.

## `gh: command not found` ou erro de autenticação
Instale o GitHub CLI e rode `gh auth login`. Teste com `gh auth status`.

## O builder (haiku) erra ou improvisa
Quase sempre é plano vago. Rode o validador de novo, detalhe a seção "Mudanças por arquivo" e só então considere subir o modelo. O orquestrador já escala sozinho depois de 2 reincidências.

## O fluxo está lento ou gasta muitos tokens
- Preencha `.devflow/config.md`.
- Reduza o tamanho da fatia (uma PR por vez).
- Confira se os agentes não estão varrendo o repo: o plano deve citar os arquivos.
- Veja [modelos-e-custos.md](modelos-e-custos.md).

## O testador não pergunta antes de executar
Ele não pergunta sozinho: propõe, e o orquestrador pergunta. Se executou sem pedir, o fluxo foi disparado fora da skill (chamada direta do agente). Use sempre os comandos `/feature-flow`, `/fix-flow` ou `/chore-flow`.

## Estourou 3 ciclos de correção
É intencional. Reavalie o diagnóstico ou o plano com o orquestrador. No fix-flow, a causa raiz provavelmente está errada. No feature-flow, falta detalhe ou o escopo cresceu.

## Conflito com agentes existentes
Os agentes têm prefixo `df-`. Se ainda houver conflito de nome, renomeie o arquivo, o campo `name:` e as referências nas skills; depois rode `bash scripts/validate.sh`.

## Validar o repositório
```bash
bash scripts/validate.sh
```
