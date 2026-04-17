#!/usr/bin/env bash
# Bootstrap Claude Code config en una nueva máquina
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "======================================"
echo " Setup dotfiles Claude Code"
echo "======================================"
echo ""

# --- settings.json ---
cp "$DOTFILES_DIR/claude/settings.json" "$CLAUDE_DIR/settings.json"
echo "✓ settings.json"

# --- CLAUDE.md global ---
cp "$DOTFILES_DIR/claude/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
echo "✓ CLAUDE.md global"

# --- Claude skills ---
mkdir -p "$CLAUDE_DIR/skills"
cp -r "$DOTFILES_DIR/claude/skills/." "$CLAUDE_DIR/skills/"
echo "✓ Skills"

echo ""
echo "======================================"
echo " Listo! Abrí Claude Code y corré /plugin para instalar los plugins."
echo "======================================"
