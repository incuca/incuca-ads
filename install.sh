#!/usr/bin/env bash
# Incuca Ads — instalador da skill de Meta Ads para o Claude Code.
# Copia a skill orquestradora, as sub-skills e os agentes para ~/.claude/.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SKILLS_DIR="$CLAUDE_DIR/skills"
AGENTS_DIR="$CLAUDE_DIR/agents"

echo "==> Incuca Ads — instalação"
echo "    Origem:  $REPO_DIR"
echo "    Destino: $CLAUDE_DIR"

mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"

# Skill orquestradora (comando /ads)
echo "==> Instalando skill 'ads' (comando /ads)"
rm -rf "$SKILLS_DIR/ads"
cp -r "$REPO_DIR/ads" "$SKILLS_DIR/ads"

# Sub-skills
echo "==> Instalando sub-skills"
for d in "$REPO_DIR"/skills/*/; do
  name="$(basename "$d")"
  rm -rf "$SKILLS_DIR/$name"
  cp -r "$d" "$SKILLS_DIR/$name"
  echo "    - $name"
done

# Agentes
echo "==> Instalando agentes"
cp "$REPO_DIR"/agents/*.md "$AGENTS_DIR/"
for f in "$REPO_DIR"/agents/*.md; do echo "    - $(basename "$f")"; done

# Dependências Python (opcional: relatório PDF, geração de imagem, análise de landing)
if command -v pip >/dev/null 2>&1; then
  echo "==> Instalando dependências Python (opcional)"
  pip install -q -r "$REPO_DIR/requirements.txt" || \
    echo "    (aviso) falha ao instalar requirements.txt — os comandos que dependem de Python podem não funcionar"
else
  echo "==> pip não encontrado — pulando dependências Python (instale com: pip install -r requirements.txt)"
fi

echo
echo "==> Pronto. Reinicie o Claude Code e rode /ads para confirmar."
