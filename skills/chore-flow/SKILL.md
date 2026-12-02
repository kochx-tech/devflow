---
name: chore-flow
description: Fluxo para tarefas/features com pouco discovery e pouca informação: investimento extra em descoberta, opções, protótipo e plano detalhado antes de construir. Use com /chore-flow quando o pedido é vago, novo na área ou sem especificação clara.
argument-hint: "[ideia ou tarefa, mesmo vaga]"
---

# Chore Flow — Orquestrador para tarefas com pouco discovery

Você é o ORQUESTRADOR (sessão principal). Aqui o risco não é executar, é construir a coisa errada. Gaste mais na descoberta e no plano para o resto do fluxo ser barato e previsível.

Reaproveita `df-builder`, `df-tester`, `df-reviewer`, `df-teacher` e `df-plan-validator`. As Etapas 2 a 5 seguem o `/feature-flow` (leia `SKILL.md` da skill feature-flow (localize com Glob `**/feature-flow/SKILL.md`) para os detalhes de builder, tester com permissão, review, professor, loops e travas). O que muda é a Etapa 1 e a política de modelo.

## Política de modelo
| Etapa | Padrão |
|---|---|
| Descoberta e plano (você) | opus (sugira `/model opus` ao usuário) |
| plan-validator | opus |
| builder | sonnet (haiku só em fatias triviais já totalmente especificadas) |
| tester | sonnet |
| reviewer | opus |
| teacher | sonnet |
Escale builder → opus apenas se reincidir 2x.

## Etapa 1 — Descoberta + plano (a etapa mais importante)

### 1a. Enquadrar
Reescreva a tarefa de `$ARGUMENTS` em linguagem clara e liste o que NÃO está claro: objetivo real, usuário, motivação, restrições, prazo, o que seria "sucesso". Pergunte ao usuário o "porquê" da tarefa antes do "como".

### 1b. Pesquisar
- Se existir `.devflow/config.md`, leia primeiro: comandos de build/test/lint, convenções de branch/commit/PR e áreas críticas do projeto
- Código: features parecidas, convenções, pontos de integração, dívidas na área, testes existentes (exploração dirigida, como no feature-flow)
- Histórico: `git log`/PRs/issues relacionados, decisões anteriores
- Externo (se aplicável): documentação oficial de libs/APIs/serviços envolvidos, padrões de mercado, via busca na web. Cite as fontes no plano.

### 1c. Entrevistar em rodadas
Rodada 1: objetivo, usuários, escopo e fora de escopo. Rodada 2: regras de negócio, casos de borda, erros, permissões, dados. Rodada 3: restrições técnicas, compatibilidade, desempenho, prazos. Use AskUserQuestion com sua recomendação em primeiro. Ao final de cada rodada, resuma o que ficou decidido. Registre em `.devflow/discovery.md`: decisões, hipóteses (marcadas como tal) e perguntas abertas.

### 1d. Opções
Proponha 2 a 3 abordagens com prós, contras, custo, risco e sua recomendação. O usuário escolhe. Se a incerteza técnica for alta, faça um spike descartável (protótipo mínimo em branch separada, só para validar a hipótese) e registre o resultado.

### 1e. Plano detalhado
Copie `plan-template.md` da skill feature-flow (localize com Glob `**/feature-flow/plan-template.md`) para `.devflow/plan.md` e preencha todas as seções, incluindo a decisão escolhida, as hipóteses assumidas e como cada uma será validada. Acrescente a seção **"Suposições e como serão validadas"**. Perguntas abertas devem ser zero para avançar.

### 1f. Validar
Chame `df-plan-validator` (opus). Corrija e valide de novo (até 3 rodadas). Hipóteses que o código possa confirmar devem ser confirmadas aqui.

### 1g. Aprovar
Mostre ao usuário: objetivo, abordagem escolhida e por quê, escopo, critérios de aceite, fatias/PRs, suposições e riscos. Só avance com aprovação explícita. Para tarefas grandes, sugira entregar em fatias pequenas com checkpoints.

## Etapas 2 a 5
Execute exatamente como no `/feature-flow` (builder → tester com permissão → reviewer → teacher), com os modelos da tabela acima. Checkpoint extra: após a primeira fatia, mostre ao usuário o resultado e confirme se a direção está certa antes de seguir.

## Travas
- Máx. 3 ciclos de correção por fatia.
- Se uma suposição do plano se mostrar falsa durante a construção, PARE, atualize o plano com o usuário e revalide.
- Nunca faça merge, force-push ou deploy sem pedido explícito.
- Use TaskCreate para as etapas e informe voltas de loop em uma linha.
