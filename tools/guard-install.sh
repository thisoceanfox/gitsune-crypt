#!/usr/bin/env bash
# tools/guard-install.sh
set -euo pipefail

if ! command -v rg >/dev/null 2>&1; then
  echo "ripgrep (rg) is required. Install: https://github.com/BurntSushi/ripgrep" >&2
  exit 1
fi

repo_root="$(git rev-parse --show-toplevel)"
mkdir -p "$repo_root/.githooks/lib"

install -m 0755 hooks/pre-commit "$repo_root/.githooks/pre-commit"
install -m 0755 hooks/pre-merge-commit "$repo_root/.githooks/pre-merge-commit"
install -m 0755 hooks/pre-push "$repo_root/.githooks/pre-push"
install -m 0755 hooks/post-checkout "$repo_root/.githooks/post-checkout"
install -m 0644 hooks/lib/git-crypt-guard.sh "$repo_root/.githooks/lib/git-crypt-guard.sh"

git -C "$repo_root" config core.hooksPath .githooks
echo "Gitsune-crypt guard hooks installed via core.hooksPath" >&2
