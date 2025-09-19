#!/usr/bin/env bash
# .githooks/lib/git-crypt-guard.sh
set -euo pipefail

is_unlocked() {
  [ -f "$(git rev-parse --show-toplevel)/.git-crypt/.unlocked" ]
}

has_encrypted_files_staged() {
  git diff --cached --name-only | rg -q "$(get_encrypted_patterns)"
}

get_encrypted_patterns() {
  rg "filter=git-crypt" .gitattributes | cut -d' ' -f1 | tr '\n' '|' | sed 's/|$//'
}

require_unlocked() {
  if ! is_unlocked; then
    echo "Blocked: git-crypt is locked; run 'git-crypt unlock'." >&2
    exit 1
  fi
}
