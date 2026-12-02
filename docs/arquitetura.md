# Arquitetura

## Peças

| Peça | Tipo | Onde roda | Fala com o usuário? |
|---|---|---|---|
| `feature-flow`, `fix-flow`, `chore-flow` | Skills (orquestradores) | Sessão principal | Sim |
| `df-builder` | Subagente | Contexto isolado | Não |
| `df-tester` | Subagente | Contexto isolado | Não |
| `df-reviewer` | Subagente | Contexto isolado | Não |
| `df-teacher` | Subagente | Contexto isolado | Não |
| `df-plan-validator` | Subagente | Contexto isolado | Não |

## Por que o orquestrador é uma skill e não um agente

1. **Subagentes não conversam com o usuário.** A Etapa 1 (planejar) é uma discussão, então precisa rodar na sessão principal.
2. **Subagentes não chamam outros subagentes.** Quem roteia (builder → tester → reviewer → loops) precisa estar na sessão principal.
3. **Permissões.** O tester não pode pedir permissão ao usuário sozinho. Ele propõe, o orquestrador pergunta, e só então o tester executa.

## Comunicação entre etapas

Os agentes não compartilham memória. O estado vive em arquivos e na PR:

- `.devflow/plan.md` (ou `fix.md`, `discovery.md`): fonte da verdade do que será feito
- **Descrição da PR:** seções `Plano`, `O que foi construído`, `Testes`, `Revisão`, `Decisões e desvios`. Cada agente edita só a sua seção.
- **Retorno do subagente:** curto (limites de linhas nas instruções) para não inflar o contexto principal.

O orquestrador passa a cada subagente apenas ponteiros (caminho do plano, número da PR). O subagente lê o que precisa. Isso evita colar diffs e planos longos nos prompts e economiza tokens.

## Loops

```
builder ──► tester ──► reviewer ──► teacher
   ▲          │  FAIL      │ BLOCKER/MAJOR
   └──────────┴────────────┘     (ciclo +1, máx. 3)
```

Depois de qualquer correção do builder: tester reexecuta o que falhou + regressão direta; depois o reviewer revê. O reviewer só roda depois que os testes passam, para não revisar código que ainda vai mudar.

## Escolha de modelo

O orquestrador define o parâmetro `model` em cada chamada de subagente com base na complexidade (S/M/L) do plano e na tabela de cada skill. O frontmatter de cada agente guarda o padrão; a skill pode sobrescrever.

## Estrutura do repositório

```
.claude-plugin/       plugin.json e marketplace.json
agents/               df-builder, df-tester, df-reviewer, df-teacher, df-plan-validator
skills/
  feature-flow/       SKILL.md e plan-template.md
  fix-flow/           SKILL.md
  chore-flow/         SKILL.md
templates/            config.example.md
scripts/validate.sh   valida frontmatter e referências
docs/                 esta documentação
install.sh            instalação sem plugin
```
