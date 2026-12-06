#!/usr/bin/env bash
# One-click Claude Code setup for SuJin AI (素槿).
#
# Writes ANTHROPIC_BASE_URL and ANTHROPIC_API_KEY to your shell rc file
# (~/.zshrc or ~/.bashrc, whichever matches your shell).
# Safe to re-run: lines that are already correct are skipped, and an
# existing key line is updated in place.
#
# Your API key is read with `read -s` and never printed.
# Get a key in the SuJin AI console: https://sujinai.com/en/

set -euo pipefail

# --- pick the rc file for the current shell -------------------------------
RC=""
if [ -n "${ZSH_VERSION:-}" ] || [ "${SHELL:-}" = */zsh ]; then
  RC="$HOME/.zshrc"
elif [ -n "${BASH_VERSION:-}" ] || [ "${SHELL:-}" = */bash ]; then
  RC="$HOME/.bashrc"
elif [ -f "$HOME/.zshrc" ]; then
  RC="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
  RC="$HOME/.bashrc"
else
  RC="$HOME/.bashrc"
fi
touch "$RC"

# --- read the key (hidden input) ------------------------------------------
printf 'Enter your SuJin AI API key (input is hidden): '
read -rs SUJINAI_KEY
printf '\n'
if [ -z "$SUJINAI_KEY" ]; then
  echo "No key entered. Nothing was changed." >&2
  exit 1
fi

# Escape characters that are special in a sed replacement.
ESCAPED_KEY=$(printf '%s' "$SUJINAI_KEY" | sed -e 's/[&|\]/\\&/g')

BASE_LINE='export ANTHROPIC_BASE_URL="https://sujinai.com"'
KEY_LINE="export ANTHROPIC_API_KEY=\"$ESCAPED_KEY\""

# --- base URL: skip if already correct, fix if set to something else ------
if grep -qxF "$BASE_LINE" "$RC"; then
  echo "ANTHROPIC_BASE_URL is already set in $RC - skipped."
elif grep -q '^export ANTHROPIC_BASE_URL=' "$RC"; then
  sed -i.bak "s|^export ANTHROPIC_BASE_URL=.*|$BASE_LINE|" "$RC"
  rm -f "$RC.bak"
  echo "ANTHROPIC_BASE_URL in $RC pointed elsewhere - updated to https://sujinai.com."
else
  printf '%s\n' "$BASE_LINE" >> "$RC"
  echo "Added ANTHROPIC_BASE_URL to $RC."
fi

# --- API key: update in place if present, else append ----------------------
if grep -q '^export ANTHROPIC_API_KEY=' "$RC"; then
  sed -i.bak "s|^export ANTHROPIC_API_KEY=.*|$KEY_LINE|" "$RC"
  rm -f "$RC.bak"
  echo "Updated ANTHROPIC_API_KEY in $RC."
else
  printf '%s\n' "$KEY_LINE" >> "$RC"
  echo "Added ANTHROPIC_API_KEY to $RC."
fi

unset SUJINAI_KEY ESCAPED_KEY

cat <<EOF

Done. Apply the changes with one of these:

  source $RC        # this terminal only, or
  # restart your terminal

Then start Claude Code:

  claude

Your key lives only in $RC - do not share that file.
EOF
