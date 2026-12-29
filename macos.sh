#!/bin/bash
# Safe to run more than once.
set -euo pipefail

# Host folder in the private repo
HOST_CONFIG="${1:-}"
while [ -z "$HOST_CONFIG" ]; do
  read -r -p "Host name: " HOST_CONFIG
done

REPO_DIR="$HOME/base/host-config"
INSTALL="$REPO_DIR/$HOST_CONFIG/install.sh"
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
  echo "==> Past GH token below"
  git clone "https://$GITHUB_USER@github.com/$GITHUB_USER/host-config.git" "$REPO_DIR"
fi

if [ ! -f "$INSTALL" ]; then
  echo "Error: $INSTALL not found" >&2
  exit 1
fi

echo "==> Done. Next: bash $INSTALL"
