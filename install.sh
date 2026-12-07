#!/usr/bin/env bash
# Installs the 12 LinkedIn outreach skills in your AI tool. Usage: ./install.sh claude|cursor|codex
# Grok Build: grok plugin install https://github.com/julienlieben/linkedin-outreach-team   Grok Bot: see grok-bot/IMPORT.md.
# Layout adapted from julescoldiq/hiring-5-agents (MIT, ColdIQ).
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
case "${1:-}" in
  claude)
    mkdir -p "$HOME/.claude/skills"
    cp -R "$DIR"/skills/* "$HOME/.claude/skills/"
    echo "12 skills copied to ~/.claude/skills. Connect the MCP: claude mcp add --transport http coldiq https://mcp.coldiq.com/mcp" ;;
  cursor)
    mkdir -p .cursor/rules
    for d in "$DIR"/skills/*/; do cp "$d/SKILL.md" ".cursor/rules/$(basename "$d").mdc"; done
    [ -f .cursor/mcp.json ] || cp "$DIR/install/cursor-mcp.json" .cursor/mcp.json
    echo "12 skills written to .cursor/rules, ColdIQ MCP in .cursor/mcp.json (kept yours if it existed)" ;;
  codex)
    { echo "# LinkedIn Outreach Team (12 agents)"; echo; echo "When the user names an agent, follow its section below. Never send anything: drafts only."
      for d in "$DIR"/skills/*/; do echo; awk 'f>=2{print} /^---$/{f++}' "$d/SKILL.md"; done; } > AGENTS.md
    echo "AGENTS.md written. Add the MCP block of install/codex-config.toml to ~/.codex/config.toml" ;;
  *) echo "Usage: ./install.sh claude|cursor|codex"; exit 1 ;;
esac
