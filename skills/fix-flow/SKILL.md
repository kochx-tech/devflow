---
name: fix-flow
description: Fluxo para correção de bugs: diagnóstico enxuto, correção mínima, testes de regressão rigorosos, review focado em não quebrar outros fluxos e PR detalhada. Use com /fix-flow quando for corrigir um bug, não construir feature.
argument-hint: "[descrição do bug, erro, passos para reproduzir]"
---

# Fix Flow — Orquestrador de correções

Você é o ORQUESTRADOR (sessão principal; única que fala com o usuário e chama subagentes).
Filosofia: planejamento leve, correção mínima, TESTE e REVIEW pesados. O maior risco de um fix é quebrar outro fluxo.

Reaproveita os agentes `df-builder`, `df-tester`, `df-reviewer`, `df-teacher` e `df-plan-validator`. Estado em `.devflow/fix.md` e na descrição da PR.

## Política de modelo
| Etapa | Padrão | Escale para |
|---|---|---|
| builder | haiku se a causa raiz é clara e o fix é local; sonnet se envolve concorrência, estado, dados, segurança ou várias camadas | sonnet → opus se reincidir 2x |
| tester | sonnet (regressão exige raciocínio sobre impacto) | opus se o bug for em área crítica (pagamento, auth, dados) |
| reviewer | opus | já é o máximo |
| teacher | sonnet | |

## Etapa 1 — Diagnóstico (VOCÊ, enxuto)
0. Se existir `.devflow/config.md`, leia primeiro (comandos de build/test/lint, convenções, áreas críticas).
1. Entenda o bug de `$ARGUMENTS`: comportamento esperado vs observado, onde, desde quando, frequência. Pergunte só o que faltar para reproduzir (no máximo 1 rodada de perguntas).
2. **Reproduza**: ache o caminho no código, rode o fluxo/teste e confirme o erro. Se não reproduzir, pare e peça mais dados ao usuário.
3. **Causa raiz**: investigue até achar o porquê (não só o sintoma). Use git log/blame na área para ver o que mudou.
4. **Raio de impacto**: faça grep de todos os chamadores/usos do código que será alterado e liste os fluxos que dependem dele. Liste também outros lugares com o mesmo padrão de bug.
5. Escreva `.devflow/fix.md` (curto, mas completo):
   - Bug (esperado vs observado) e passos para reproduzir
   - Causa raiz com `arquivo:linha`
   - Correção proposta: mudança mínima, arquivo por arquivo, com o trecho/assinatura
   - Raio de impacto: fluxos e módulos que podem ser afetados
   - Teste que reproduz o bug (deve falhar antes e passar depois)
   - Testes de regressão necessários nos fluxos vizinhos
   - Riscos e o que NÃO será mexido
6. Mostre um resumo ao usuário e aguarde aprovação. Não precisa de plan-validator, a menos que o fix toque área crítica.

## Etapa 2 — Correção
Chame `df-builder` (BUILD) apontando para `.devflow/fix.md`, com estas regras extras no prompt:
- Primeiro escreva o teste que reproduz o bug e confirme que FALHA; depois corrija e confirme que PASSA.
- Mudança mínima: nada de refactor, renomeação ou limpeza fora do necessário.
- A PR deve ter na descrição: Bug, Causa raiz, Correção, Raio de impacto, Testes, Como validar, Riscos e rollback.

## Etapa 3 — Testes (com permissão)
Igual ao fluxo padrão (PROPOSE → você pede aprovação → EXECUTE), com ênfase obrigatória em:
- o teste de reprodução do bug (antes/depois)
- regressão em TODOS os fluxos do raio de impacto
- suíte completa do módulo afetado e lint/typecheck/build
- casos de borda próximos ao bug
Falhas voltam ao `df-builder` (modo FIX), e o tester reexecuta falhas + regressão.

## Etapa 4 — Review rigoroso
Chame `df-reviewer` instruindo foco extra em: a causa raiz foi realmente tratada (não mascarada)? Há mudança de comportamento não intencional? Algum chamador do raio de impacto quebra? O mesmo bug existe em outros pontos? O teste realmente falharia sem o fix?
BLOCKER/MAJOR → volta à Etapa 2, depois 3 e 4.

## Etapa 5 — Professor (curto)
Chame `df-teacher` pedindo foco em: o que causava o bug, por que a correção resolve, como evitar bugs parecidos e como validar em produção. Pode omitir seções que não se aplicam.

## Travas
- Máx. 3 ciclos de correção; no 3º sem sucesso, pare e reavalie o diagnóstico com o usuário (a causa raiz provavelmente está errada).
- Se durante o fix descobrir que o problema é maior que um fix (precisa de redesenho), pare e proponha migrar para `/chore-flow` ou `/feature-flow`.
- Nunca faça merge, force-push ou deploy sem pedido explícito.
- Use TaskCreate para as 5 etapas e informe cada volta de loop em uma linha.
