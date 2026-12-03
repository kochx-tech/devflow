<p align="center">
  <img src="assets/banner.png" alt="DevFlow — fluxos de desenvolvimento com agentes, por KochX Technologies" width="100%">
</p>

<p align="center">
  <img alt="Licença MIT" src="https://img.shields.io/badge/licen%C3%A7a-MIT-0B0B0A?style=flat-square">
  <img alt="Claude Code" src="https://img.shields.io/badge/para-Claude%20Code-0B0B0A?style=flat-square">
  <img alt="Versão 1.0.0" src="https://img.shields.io/badge/vers%C3%A3o-1.0.0-0B0B0A?style=flat-square">
  <img alt="Documentação em português" src="https://img.shields.io/badge/docs-portugu%C3%AAs-0B0B0A?style=flat-square">
</p>

<p align="center">
  <b>Cinco agentes. Três fluxos. O modelo mais barato que dá conta de cada etapa.</b><br>
  Planeja, constrói, testa, revisa e explica. Você aprova o que importa.
</p>

---

## `>_` Em 30 segundos

```
/feature-flow   feature com discovery claro, tarefa grande
/fix-flow       correção de bug, com testes e review pesados
/chore-flow     pedido vago, pouca informação: descobre antes de construir
```

<p align="center">
  <img src="assets/flow.gif" alt="Animação do fluxo: planejar, construir, testar, revisar e explicar, com loops de correção" width="100%">
</p>

Falhou no teste ou o revisor achou um problema grave? O trabalho volta ao construtor e o fluxo segue. No máximo 3 ciclos. Depois disso, ele para e pergunta a você.

---

## `>_` Qual fluxo usar

<p align="center">
  <img src="assets/tres-fluxos.png" alt="Os três fluxos: feature-flow, fix-flow e chore-flow" width="100%">
</p>

Na dúvida: se você consegue escrever os critérios de aceite sozinho, use `/feature-flow`. Se é um bug, `/fix-flow`. Caso contrário, `/chore-flow`.

---

## `>_` As cinco etapas

<p align="center">
  <img src="assets/flow.png" alt="Diagrama das cinco etapas e dos loops de correção" width="100%">
</p>

| # | Etapa | Quem faz | O que entrega |
|---|---|---|---|
| 01 | **Planejar** | Você, na sessão principal, com `df-plan-validator` | `.devflow/plan.md` validado contra o código real |
| 02 | **Construir** | `df-builder` | Branch, código, PR com a descrição sempre atualizada |
| 03 | **Testar** | `df-tester` | Propõe os testes, **pede sua permissão**, executa e documenta na PR |
| 04 | **Revisar** | `df-reviewer` | Code review com achados BLOCKER, MAJOR, MINOR e NIT |
| 05 | **Explicar** | `df-teacher` | Explicação técnica e user-friendly, com perguntas para fixar |

---

## `>_` Instalação

### Como plugin (recomendado, o time recebe atualizações)
No Claude Code:
```
/plugin marketplace add kochx-tech/devflow
/plugin install devflow@devflow
```
Reinicie o Claude Code e confira com `/skills` e `/agents`. Dependendo da versão, os comandos podem aparecer com prefixo do plugin (`/devflow:feature-flow`).

### Copiando para o seu ambiente
```bash
git clone https://github.com/kochx-tech/devflow.git
cd devflow
./install.sh              # global, vale para todos os projetos
./install.sh --project    # só no projeto atual (rode na raiz dele)
./install.sh --uninstall  # remove
```

### Pré-requisitos
- Claude Code atualizado (`claude update`)
- GitHub CLI autenticado: `gh auth login`
- Um repositório git com remote no GitHub

---

## `>_` Primeiro uso

1. **Opcional, recomendado:** copie `templates/config.example.md` para `.devflow/config.md` no seu projeto e preencha comandos de build, teste e lint, convenções e áreas críticas.
2. Abra o Claude Code na raiz do projeto. Para um planejamento melhor: `/model opus`.
3. Rode:
   ```
   /feature-flow Como lojista, quero filtrar pedidos por status na listagem...
   ```
4. Responda às perguntas, aprove o plano e aprove os testes quando solicitado.

---

## `>_` Custo sob controle

Modelo forte onde o erro é caro (planejar e revisar). Modelo barato onde a tarefa já está especificada (construir e testar).

| Etapa | feature-flow | fix-flow | chore-flow |
|---|---|---|---|
| Plano | opus recomendado | sonnet ou opus | opus |
| Validador de plano | sonnet | só em área crítica | opus |
| Construtor | haiku | haiku ou sonnet | sonnet |
| Testador | haiku (sonnet em L) | sonnet | sonnet |
| Revisor | sonnet (opus em L) | opus | opus |
| Professor | sonnet | sonnet | sonnet |

Só sobe de modelo se o mesmo erro voltar 2 vezes ou se o agente avisar baixa confiança. Detalhes em [docs/modelos-e-custos.md](docs/modelos-e-custos.md).

---

## `>_` Segurança

- Nenhum agente faz merge, force-push ou deploy sem pedido explícito.
- O testador nunca executa nada antes da sua aprovação.
- Revisor, professor e validador são somente leitura.
- Limite de 3 ciclos de correção por etapa.

---

## `>_` O que fica no seu projeto

| Arquivo | Conteúdo |
|---|---|
| `.devflow/config.md` | (opcional) comandos e convenções do projeto |
| `.devflow/plan.md` | plano aprovado da feature |
| `.devflow/discovery.md` | decisões e hipóteses do `/chore-flow` |
| `.devflow/fix.md` | diagnóstico e correção do `/fix-flow` |
| Descrição da PR | diário vivo: plano, o que foi construído, testes, revisão |

---

## `>_` Documentação

- [Arquitetura](docs/arquitetura.md): como orquestrador e subagentes se encaixam
- [Fluxos em detalhe](docs/fluxos.md): cada etapa dos três fluxos
- [Agentes](docs/agentes.md): papel, ferramentas e contrato de cada um
- [Modelos e custos](docs/modelos-e-custos.md): política de escolha e como ajustar
- [Personalização](docs/personalizacao.md): config por projeto, trocar modelos, adicionar etapas
- [Solução de problemas](docs/solucao-de-problemas.md)
- [Contribuindo](CONTRIBUTING.md) · [Changelog](CHANGELOG.md)

---

<p align="center">
  <img src="assets/kochx-simbolo.svg" alt="KochX" width="56"><br>
  <b>KochX Technologies</b><br>
  <sub>Excelência como padrão. · <a href="https://kochx.com.br">kochx.com.br</a> · Licença MIT</sub>
</p>
