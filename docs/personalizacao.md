# Personalização

## 1. Configuração por projeto
Copie `templates/config.example.md` para `.devflow/config.md` no projeto. As skills leem este arquivo antes de explorar. Preencha:
- comandos de build, lint, typecheck e testes (todos e por arquivo)
- convenções de branch, commit e PR
- arquivos de referência para cada tipo de código
- **áreas críticas** (pagamento, auth, migrações): o fluxo reforça teste e review nelas
- restrições (o que não alterar, testes que custam dinheiro)

## 2. Trocar modelos
Veja [modelos-e-custos.md](modelos-e-custos.md#como-ajustar).

## 3. Restringir o que o testador executa
O testador já só roda o que você aprova. Para reforçar, limite o `Bash` em `.claude/settings.json` do projeto (permissões de allow/deny para comandos) e remova ferramentas do campo `tools:` do agente se quiser.

## 4. Mudar o template do plano
Edite `skills/feature-flow/plan-template.md`. O `/chore-flow` usa o mesmo arquivo. O validador confere "todas as seções preenchidas", então ajuste `agents/df-plan-validator.md` se remover seções.

## 5. Adicionar uma etapa
Exemplos: segurança (SAST/dependências), acessibilidade, performance.
1. Crie `agents/df-<nome>.md` (frontmatter + instruções, somente leitura se possível).
2. Cite o agente na etapa desejada dos `SKILL.md`.
3. Rode `bash scripts/validate.sh`: ele falha se uma skill cita um agente inexistente.

## 6. Idioma
As instruções estão em português e os agentes respondem em português. Para outro idioma, traduza os arquivos de `agents/` e `skills/` (o frontmatter `name` não muda).

## 7. Convenções do time na PR
Ajuste as seções da descrição da PR em `agents/df-builder.md` (seção "Modo BUILD", passo 4) e em `skills/fix-flow/SKILL.md` (Etapa 2).
