# Fluxos em detalhe

Todos terminam com o professor e respeitam as mesmas travas: máx. 3 ciclos de correção, nada de merge/force-push/deploy sem pedido, testes só com permissão.

---

## `/feature-flow`
Para features com discovery claro e tarefas grandes.

### Etapa 1: Planejamento (sessão principal)
- **1a Entender:** reescreve o pedido e confirma com você.
- **1b Explorar:** lê `.devflow/config.md` (se existir), estrutura, features parecidas, chamadores do que vai mudar, testes existentes e o estado inicial de build/lint/teste.
- **1c Entrevistar:** só o que o código não responde (regras, bordas, escopo, erros). Repete até zerar pontos abertos.
- **1d Escrever:** preenche `plan-template.md` inteiro. A seção "Mudanças por arquivo" traz assinaturas, passos numerados, `arquivo:linha` e exemplos de entrada/saída. Meta: o builder (haiku) não decide nada.
- **1e Validar:** `df-plan-validator` confere contra o código; até 2 rodadas.
- **1f Aprovar:** você vê um resumo e aprova.

### Etapa 2: Construção (`df-builder`)
Branch, implementação em commits pequenos, testes unitários do plano, PR com descrição estruturada.

### Etapa 3: Testes (`df-tester`)
`PROPOSE` (lista com comando, efeitos colaterais e risco) → você aprova → `EXECUTE` só do aprovado → documenta na PR. Falhas voltam ao builder.

### Etapa 4: Review (`df-reviewer`)
Achados BLOCKER / MAJOR / MINOR / NIT. BLOCKER/MAJOR voltam à Etapa 2 (depois 3 e 4). MINOR/NIT: você decide.

### Etapa 5: Professor (`df-teacher`)
Explicação em 6 blocos: resumo, visão user-friendly, visão técnica profunda, qualidade, operação, perguntas para fixar.

---

## `/fix-flow`
Para correção de bugs. Planejamento leve, teste e review pesados.

### Etapa 1: Diagnóstico enxuto
1. Entende o bug (esperado vs observado). No máximo uma rodada de perguntas.
2. **Reproduz** o erro. Se não reproduz, para e pede dados.
3. **Causa raiz** com `arquivo:linha` e histórico git da área.
4. **Raio de impacto:** todos os chamadores e outros pontos com o mesmo padrão.
5. Escreve `.devflow/fix.md` e pede aprovação.

### Etapa 2: Correção mínima
Primeiro o teste que reproduz o bug (deve falhar), depois a correção (deve passar). Sem refactor fora do necessário. PR com Bug, Causa raiz, Correção, Raio de impacto, Testes, Como validar, Riscos e rollback.

### Etapa 3: Testes com ênfase em regressão
Teste de reprodução, todos os fluxos do raio de impacto, suíte do módulo, lint/typecheck/build, casos de borda próximos.

### Etapa 4: Review rigoroso
A causa raiz foi tratada ou mascarada? Mudança de comportamento não intencional? Algum chamador quebra? O mesmo bug existe em outro lugar? O teste falharia sem o fix?

### Etapa 5: Professor curto
O que causava, por que a correção resolve, como evitar, como validar em produção.

### Escape
Se descobrir que é redesenho, não um fix, para e propõe `/chore-flow` ou `/feature-flow`. Se 3 ciclos não resolvem, o diagnóstico provavelmente está errado: reavalia com você.

---

## `/chore-flow`
Para tarefas vagas, sem discovery. Investe na descoberta para o resto ser barato e previsível.

### Etapa 1: Descoberta + plano
- **1a Enquadrar:** reescreve a tarefa e lista o que não está claro; pergunta o "porquê" antes do "como".
- **1b Pesquisar:** código, histórico git/PRs/issues e, se preciso, documentação externa (com fontes).
- **1c Entrevistar em 3 rodadas:** objetivo/escopo → regras/bordas → restrições técnicas. Registra em `.devflow/discovery.md`.
- **1d Opções:** 2 a 3 abordagens com prós, contras, custo, risco e recomendação. Spike descartável se a incerteza técnica for alta.
- **1e Plano:** mesmo template, mais a seção "Suposições e como serão validadas".
- **1f Validar:** `df-plan-validator` em opus, até 3 rodadas.
- **1g Aprovar:** abordagem, escopo, fatias, suposições e riscos.

### Etapas 2 a 5
Como no `/feature-flow`, com builder em sonnet e checkpoint extra depois da primeira fatia. Se uma suposição se mostrar falsa na construção, para e replaneja com você.
