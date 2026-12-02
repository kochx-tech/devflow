# Contribuindo

Obrigado por ajudar a melhorar o DevFlow.

## Fluxo
1. Crie uma branch: `feat/<assunto>`, `fix/<assunto>` ou `docs/<assunto>`.
2. Faça a mudança em `agents/`, `skills/`, `templates/` ou `docs/`.
3. Rode `bash scripts/validate.sh`.
4. **Teste de verdade:** rode o fluxo alterado em um projeto real ou de teste e anexe o resultado (por exemplo, o link da PR gerada) na sua PR.
5. Atualize `docs/` e o `CHANGELOG.md`.
6. Abra a PR usando o template.

## Regras para mudar agentes e skills
- Mantenha o prefixo `df-` e o `name:` igual ao nome do arquivo.
- Agentes de revisão, professor e validação devem continuar somente leitura.
- Não remova travas de segurança (permissão de testes, limite de 3 ciclos, sem merge/force-push/deploy automático).
- Mudanças que aumentam custo padrão (modelo mais caro, mais leituras) precisam de justificativa na PR.
- Retornos de subagente continuam curtos; detalhe vai para a PR do projeto.
- Prefira instruções concretas e verificáveis a texto genérico.

## Versionamento
[SemVer](https://semver.org/lang/pt-BR/): `MAJOR` quebra comandos ou contratos entre agentes, `MINOR` adiciona fluxos ou agentes, `PATCH` ajusta instruções e docs. Atualize a versão em `.claude-plugin/plugin.json`.
