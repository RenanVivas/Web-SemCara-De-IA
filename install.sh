#!/usr/bin/env bash
# Instala as skills (e agente, no Claude Code) desta biblioteca.
# Uso:
#   ./install.sh                    # copia para ~/.claude (global)
#   ./install.sh --link             # cria symlinks (git pull atualiza na hora)
#   ./install.sh --project          # instala no projeto atual (./.claude ou ./.cursor)
#   ./install.sh --openbot          # instala skills em ~/.agents/skills (alias: --agents)
#   ./install.sh --cursor           # instala skills em ~/.cursor/skills
#   ./install.sh --dest <diretorio> # instala skills em <diretorio>/skills
set -euo pipefail

ORIGEM="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ALVO="claude"
ESCOPO="global"
DESTINO=""
MODO="copy"

while [ $# -gt 0 ]; do
  case "$1" in
    --link) MODO="link" ;;
    --project) ESCOPO="project" ;;
    --openbot|--agents) ALVO="agents" ;;
    --cursor) ALVO="cursor" ;;
    --dest)
      if [ $# -lt 2 ]; then
        echo "Erro: --dest exige um caminho de diretório." >&2
        exit 1
      fi
      ALVO="custom"
      DESTINO="$2"
      shift
      ;;
    -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $1" >&2; exit 1 ;;
  esac
  shift
done

INSTALAR_AGENTES="no"
case "$ALVO" in
  claude)
    INSTALAR_AGENTES="yes"
    if [ "$ESCOPO" = "project" ]; then DESTINO="$(pwd)/.claude"; else DESTINO="${HOME}/.claude"; fi
    ;;
  agents)
    if [ "$ESCOPO" = "project" ]; then DESTINO="$(pwd)/.agents"; else DESTINO="${HOME}/.agents"; fi
    ;;
  cursor)
    if [ "$ESCOPO" = "project" ]; then DESTINO="$(pwd)/.cursor"; else DESTINO="${HOME}/.cursor"; fi
    ;;
  custom) ;;
esac

mkdir -p "$DESTINO/skills"
if [ "$INSTALAR_AGENTES" = "yes" ]; then
  mkdir -p "$DESTINO/agents"
fi

# Backups ficam fora de skills/ e agents/ para os clientes não carregarem versões duplicadas.
BACKUP_DIR="$DESTINO/backups/web-sem-cara-de-ia-$(date +%Y%m%d%H%M%S)"

instalar() {
  local src="$1" dst="$2"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local tipo; tipo="$(basename "$(dirname "$dst")")"
    local backup="$BACKUP_DIR/$tipo/$(basename "$dst")"
    mkdir -p "$(dirname "$backup")"
    mv "$dst" "$backup"
    echo "  backup: $backup"
  fi
  if [ "$MODO" = "link" ]; then ln -s "$src" "$dst"; else cp -R "$src" "$dst"; fi
  echo "  ok: $dst"
}

echo "Skills → $DESTINO/skills ($MODO)"
for skill in "$ORIGEM"/skills/*/; do
  nome="$(basename "$skill")"
  instalar "${skill%/}" "$DESTINO/skills/$nome"
done

if [ "$INSTALAR_AGENTES" = "yes" ]; then
  echo "Agentes → $DESTINO/agents ($MODO)"
  for agente in "$ORIGEM"/agents/*.md; do
    instalar "$agente" "$DESTINO/agents/$(basename "$agente")"
  done
  echo "Pronto. Reinicie o Claude Code para carregar as skills e o agente."
else
  echo "Pronto. Skills instaladas em $DESTINO/skills (alvo: $ALVO)."
fi
