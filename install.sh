#!/usr/bin/env bash
# Instala o DevFlow copiando agentes e skills para o Claude Code.
# Uso:
#   ./install.sh              # global: ~/.claude (vale para todos os projetos)
#   ./install.sh --project    # no projeto atual: ./.claude
#   ./install.sh --uninstall  # remove os arquivos do DevFlow (combine com --project se for o caso)
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.claude"
UNINSTALL=0

for arg in "$@"; do
  case "$arg" in
    --project)   TARGET="$(pwd)/.claude" ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help)   sed -n '2,7p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $arg" >&2; exit 1 ;;
  esac
done

AGENTS=(df-builder df-tester df-reviewer df-teacher df-plan-validator)
SKILLS=(feature-flow fix-flow chore-flow)

if [ "$UNINSTALL" -eq 1 ]; then
  for a in "${AGENTS[@]}"; do rm -f "$TARGET/agents/$a.md"; done
  for s in "${SKILLS[@]}"; do rm -rf "$TARGET/skills/$s"; done
  echo "DevFlow removido de $TARGET"
  exit 0
fi

mkdir -p "$TARGET/agents" "$TARGET/skills"
for a in "${AGENTS[@]}"; do
  [ -f "$TARGET/agents/$a.md" ] && echo "Atualizando agente existente: $a"
  cp "$SRC/agents/$a.md" "$TARGET/agents/$a.md"
done
for s in "${SKILLS[@]}"; do
  [ -d "$TARGET/skills/$s" ] && echo "Atualizando skill existente: $s"
  mkdir -p "$TARGET/skills/$s"
  cp -R "$SRC/skills/$s/." "$TARGET/skills/$s/"
done

echo
echo "DevFlow instalado em $TARGET"
echo "Reinicie o Claude Code e confira com /agents e /skills."
echo "Comandos: /feature-flow  /fix-flow  /chore-flow"
echo "Requer: gh (GitHub CLI) autenticado -> gh auth login"
