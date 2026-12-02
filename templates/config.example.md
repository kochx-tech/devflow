# Configuração do DevFlow para este projeto

Copie este arquivo para `.devflow/config.md` na raiz do projeto e preencha.
As skills `/feature-flow`, `/fix-flow` e `/chore-flow` leem este arquivo antes de explorar o repo.

## Comandos
- Instalar dependências: `npm ci`
- Build: `npm run build`
- Lint: `npm run lint`
- Typecheck: `npm run typecheck`
- Testes (tudo): `npm test`
- Testes (um arquivo): `npm test -- <arquivo>`
- Rodar localmente: `npm run dev`

## Convenções de Git
- Branch base: `main`
- Nome de branch: `feat/<slug>`, `fix/<slug>`, `chore/<slug>`
- Commits: Conventional Commits (`feat:`, `fix:`, `chore:`)
- PR: título `[tipo] resumo`, 1 aprovação, CI deve passar
- Nunca fazer merge direto: sempre via PR

## Convenções de código
- Arquivo de referência para componentes: `src/components/Exemplo.tsx`
- Arquivo de referência para serviços/API: `src/services/exemplo.ts`
- Arquivo de referência para testes: `src/__tests__/exemplo.test.ts`
- Tratamento de erros e logging: <descreva ou aponte um arquivo>

## Áreas críticas (reforçar teste e review)
- `src/payments/`: pagamentos
- `src/auth/`: autenticação e permissões
- `migrations/`: banco de dados

## Restrições
- Não alterar: <pastas ou arquivos gerados, vendors, etc.>
- Testes que NÃO devem ser rodados sem aviso: <e2e que custam dinheiro, chamam produção, etc.>
- Ambientes e credenciais: nunca ler nem escrever `.env`

## Observações para o time
<qualquer coisa que um dev novo precisaria saber>
