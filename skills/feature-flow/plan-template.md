# Plano: <nome da feature>

Complexidade: S | M | L   (justifique em 1 linha)
Risco: baixo | médio | alto (segurança, dados, migração, concorrência, pagamento?)

## 1. Objetivo e contexto
Problema, quem usa, resultado esperado. Link da US/ticket.

## 2. Critérios de aceite
Lista verificável. Formato: DADO ... QUANDO ... ENTÃO ...
Cada critério deve mapear para pelo menos um teste na seção 6.

## 3. Fora de escopo
O que NÃO será feito (evita o builder ampliar escopo).

## 4. Convenções do repo (descobertas na exploração)
Estrutura de pastas, padrão de nomes, estilo de erro/logging, como são feitos testes, lint/format, comandos (build, test, lint). Cite 1 arquivo de referência para cada padrão ("siga o padrão de `src/x/y.ts`").

## 5. Mudanças por arquivo (o coração do plano)
Para CADA arquivo, em ordem de implementação:

### `caminho/do/arquivo` (criar | alterar)
- O que mudar, em passos numerados e inequívocos
- Assinaturas exatas (funções, tipos, props, endpoints, campos/colunas)
- Pontos de integração (quem chama, o que chama), com `arquivo:linha` de referência
- Regras de negócio e validações
- Tratamento de erros esperado
- Pseudocódigo ou trecho de código quando a lógica não for trivial
- Não fazer: armadilhas conhecidas

## 6. Plano de testes
Para cada critério de aceite: teste, arquivo, entradas e saídas esperadas (exemplos concretos), casos de borda e erros. Comando para rodar.

## 7. Divisão em PRs/fatias
Ordem, o que entra em cada uma, dependências entre elas. Cada fatia deve compilar e passar testes sozinha.

## 8. Dados, migração e compatibilidade
Mudanças de schema, backfill, feature flag, retrocompatibilidade, rollback.

## 9. Riscos e decisões tomadas
Decisão, alternativas descartadas, motivo. Perguntas ainda abertas = deve estar vazio antes da aprovação.

## 10. Definição de pronto
Checklist final (testes, lint, docs, descrição da PR).
