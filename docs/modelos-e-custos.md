# Modelos e custos

## Princípio
Gaste o modelo forte onde o erro é caro e o raciocínio é difícil (planejar e revisar). Gaste o barato onde a tarefa já está bem especificada (construir e rodar testes).

## Tabela de padrões

| Etapa | feature-flow | fix-flow | chore-flow |
|---|---|---|---|
| Plano (sessão principal) | opus recomendado | sonnet/opus | opus |
| df-plan-validator | sonnet | só em área crítica | opus |
| df-builder | S/M/L: haiku (sonnet se segurança/migração/concorrência) | haiku se fix local; sonnet se multi-camada, estado, dados, segurança | sonnet (haiku só em fatia trivial) |
| df-tester | haiku (sonnet em L) | sonnet (opus em área crítica) | sonnet |
| df-reviewer | sonnet em S/M, opus em L | opus | opus |
| df-teacher | sonnet | sonnet | sonnet |

## Escalonamento
Sobe um nível (haiku → sonnet → opus) apenas se:
- o mesmo erro voltar 2 vezes, ou
- o agente reportar confiança baixa.

Nunca "por precaução".

## Onde o custo realmente vai
1. **Loops de correção.** Cada volta repete teste e review. Um plano vago custa mais que um plano caro.
2. **Contexto lido.** Agentes que varrem o repo gastam tokens à toa. Por isso o plano cita arquivos e os agentes são instruídos a ler só o necessário.
3. **Retornos longos.** Os subagentes devolvem resumos curtos (limites de linhas) e o detalhe fica na PR.

## Boas práticas para gastar menos
- Preencha `.devflow/config.md`: comandos corretos evitam tentativa e erro.
- Entregue em fatias pequenas (uma PR por vez).
- Escreva a US com regras e exemplos: menos rodadas de entrevista.
- Se o haiku erra muito, melhore o plano antes de trocar o modelo.
- Rode o review só depois que os testes passam (já é o padrão).

## Como ajustar
- **Padrão de um agente:** edite `model:` no frontmatter do arquivo em `agents/`.
- **Política por complexidade:** edite a tabela "Política de modelo" no `SKILL.md` do fluxo.
- **Uma execução específica:** diga ao orquestrador, por exemplo "use sonnet no builder nesta feature".
