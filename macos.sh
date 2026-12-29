#!/bin/bash
# Safe to run more than once.
set -euo pipefail

REPO_DIR="$HOME/base/host-config"
CLT_RECEIPT="com.apple.pkg.CLTools_Executables"

# 1. Command Line Tools (provide git)
if ! xcode-select -p >/dev/null 2>&1; then
  echo "==> Click Install in the window that opens (Ctrl+C to cancel)"
  xcode-select --install || true
  until xcode-select -p >/dev/null 2>&1 && pkgutil --pkg-info "$CLT_RECEIPT" >/dev/null 2>&1; do
    sleep 10
  done
fi

# 2. Private repo
if [ -d "$REPO_DIR/.git" ]; then
  echo "==> Already cloned: $REPO_DIR"
else
  GITHUB_USER="${GITHUB_USER:-}"
  while [ -z "$GITHUB_USER" ]; do
    read -r -p "GitHub username: " GITHUB_USER
  done
  echo "==> Copy the GitHub token from the Passwords app and paste it below"
  git clone "https://$GITHUB_USER@github.com/$GITHUB_USER/host-config.git" "$REPO_DIR"
fi

echo "==> Done. Next: bash $REPO_DIR/<host>/install.sh"
