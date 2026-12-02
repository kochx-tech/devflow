#!/usr/bin/env bash
# Valida a estrutura do repositório: frontmatter dos agentes e skills, modelos válidos e referências.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
fail=0
err() { echo "ERRO: $*" >&2; fail=1; }

for f in agents/*.md; do
  base="$(basename "$f" .md)"
  head -1 "$f" | grep -q '^---$' || err "$f sem frontmatter"
  grep -q "^name: $base$" "$f" || err "$f: name deve ser '$base'"
  grep -q '^description: .\+' "$f" || err "$f sem description"
  m="$(grep -m1 '^model: ' "$f" | awk '{print $2}')"
  case "$m" in haiku|sonnet|opus|inherit) ;; *) err "$f: model inválido '$m'" ;; esac
  grep -q '^tools: ' "$f" || err "$f sem tools"
done

for d in skills/*/; do
  s="$d/SKILL.md"
  [ -f "$s" ] || { err "$d sem SKILL.md"; continue; }
  n="$(basename "$d")"
  grep -q "^name: $n$" "$s" || err "$s: name deve ser '$n'"
  grep -q '^description: .\+' "$s" || err "$s sem description"
done

# todo agente citado nas skills precisa existir
for a in $(grep -rhoE '`df-[a-z-]+`' skills | tr -d '`' | sort -u); do
  [ -f "agents/$a.md" ] || err "agente '$a' citado nas skills mas não existe em agents/"
done

[ -f skills/feature-flow/plan-template.md ] || err "plan-template.md ausente"
python3 -c "import json;json.load(open('.claude-plugin/plugin.json'));json.load(open('.claude-plugin/marketplace.json'))" || err "JSON inválido em .claude-plugin"

[ "$fail" -eq 0 ] && echo "OK: estrutura válida" || exit 1
