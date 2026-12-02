# DevFlow

Fluxos de desenvolvimento com agentes para o [Claude Code](https://claude.com/claude-code). Três comandos, cinco etapas, modelo escolhido pelo custo: barato quando dá, caro só quando precisa.

```
/feature-flow   feature com discovery claro, tarefa grande
/fix-flow       correção de bug, com testes e review pesados
/chore-flow     pedido vago, pouca informação, precisa descobrir antes de construir
```

## Como funciona (resumo)

```
 1. Planejar  ──►  2. Construir  ──►  3. Testar  ──►  4. Revisar  ──►  5. Explicar
   (você +          (df-builder)       (df-tester)     (df-reviewer)    (df-teacher)
   df-plan-            ▲                  │                │
   validator)          └──── falhas ──────┘                │
                       └────────── achados BLOCKER/MAJOR ──┘
```

- **Planejar:** conversa com você na sessão principal, escreve `.devflow/plan.md` e um validador confere o plano contra o código real antes de você aprovar.
- **Construir:** cria a branch, implementa, abre a PR e mantém a descrição atualizada.
- **Testar:** propõe os testes, **pede sua permissão**, executa só o que você aprovar e documenta na PR.
- **Revisar:** code review criterioso, achados classificados por severidade.
- **Explicar:** o "professor" explica a solução na visão técnica e na visão para o usuário final.
- **Loops:** erro no teste ou BLOCKER/MAJOR no review voltam ao construtor e o fluxo segue. Limite de 3 ciclos.

## Qual fluxo usar

| Situação | Comando | Onde o custo vai |
|---|---|---|
| Tenho a US/spec clara e quero construir | `/feature-flow` | Plano detalhado (opus) e execução barata (haiku) |
| Tem um bug para corrigir | `/fix-flow` | Testes de regressão e review |
| Não sei bem o que construir, o pedido é vago | `/chore-flow` | Descoberta, opções e plano |

Não sabe qual escolher? Se consegue escrever os critérios de aceite sozinho, `/feature-flow`. Se é um bug, `/fix-flow`. Caso contrário, `/chore-flow`.

## Instalação

### Opção A: plugin (recomendada, o time recebe atualizações)
No Claude Code:
```
/plugin marketplace add <dono>/<repositorio>
/plugin install devflow@devflow
```
Reinicie o Claude Code. Dependendo da versão, os comandos podem aparecer com prefixo do plugin (`/devflow:feature-flow`). Confira com `/skills`.

### Opção B: copiar para `~/.claude` (global) ou para o projeto
```bash
git clone https://github.com/<dono>/<repositorio>.git
cd <repositorio>
./install.sh              # global, vale para todos os projetos
./install.sh --project    # só no projeto atual (rode na raiz do projeto)
./install.sh --uninstall  # remove
```
Reinicie o Claude Code e confira com `/agents` e `/skills`.

### Pré-requisitos
- Claude Code atualizado (`claude update`)
- GitHub CLI autenticado: `gh auth login` (os agentes abrem e editam PRs)
- Um repositório git com remote no GitHub

## Primeiro uso

1. (Opcional, recomendado) copie `templates/config.example.md` para `.devflow/config.md` no seu projeto e preencha comandos de build/teste/lint e convenções. Isso reduz muito leitura desnecessária.
2. Abra o Claude Code na raiz do projeto. Para melhor planejamento: `/model opus`.
3. Rode, por exemplo:
   ```
   /feature-flow Como lojista, quero filtrar pedidos por status na listagem...
   ```
4. Responda às perguntas, aprove o plano, aprove os testes quando solicitado.

## O que fica no seu projeto

| Arquivo | Conteúdo |
|---|---|
| `.devflow/config.md` | (opcional) comandos e convenções do projeto |
| `.devflow/plan.md` | plano aprovado da feature |
| `.devflow/discovery.md` | decisões e hipóteses do `/chore-flow` |
| `.devflow/fix.md` | diagnóstico e correção do `/fix-flow` |
| Descrição da PR | diário vivo: plano, o que foi construído, testes, revisão |

Sugestão: adicione `.devflow/plan.md`, `.devflow/fix.md` e `.devflow/discovery.md` ao `.gitignore` do projeto, ou versione-os se o time quiser rastrear decisões.

## Modelos e custo

Padrões (ajustáveis, ver [docs/modelos-e-custos.md](docs/modelos-e-custos.md)):

| Etapa | feature-flow | fix-flow | chore-flow |
|---|---|---|---|
| Plano (sessão principal) | opus recomendado | sonnet/opus | opus |
| Validador de plano | sonnet | só em área crítica | opus |
| Construtor | haiku | haiku ou sonnet | sonnet |
| Testador | haiku (sonnet em L) | sonnet | sonnet |
| Revisor | sonnet (opus em L) | opus | opus |
| Professor | sonnet | sonnet | sonnet |

Escalonamento: só sobe de modelo se o mesmo erro voltar 2 vezes ou o agente avisar baixa confiança.

## Segurança

- Nenhum agente faz merge, force-push ou deploy sem pedido explícito.
- O testador nunca executa nada antes da sua aprovação.
- Revisor, professor e validador são somente leitura.
- Limite de 3 ciclos de correção; depois disso o fluxo para e pergunta a você.

## Documentação

- [Arquitetura](docs/arquitetura.md): como orquestrador e subagentes se encaixam
- [Fluxos em detalhe](docs/fluxos.md): cada etapa dos três fluxos
- [Agentes](docs/agentes.md): papel, ferramentas e contrato de cada agente
- [Modelos e custos](docs/modelos-e-custos.md): política de escolha e como ajustar
- [Personalização](docs/personalizacao.md): config por projeto, trocar modelos, adicionar etapas
- [Solução de problemas](docs/solucao-de-problemas.md)
- [Contribuindo](CONTRIBUTING.md) · [Changelog](CHANGELOG.md)

## Licença
MIT
