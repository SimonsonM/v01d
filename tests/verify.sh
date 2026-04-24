#!/usr/bin/env bash
# v01d post-install verification. Runs cheap checks against each stage
# and reports what's healthy vs. missing.
set -uo pipefail

check() {
    local label="$1" cmd="$2"
    if eval "$cmd" >/dev/null 2>&1; then
        printf "  [OK] %s\n" "$label"
        return 0
    else
        printf "  [--] %s\n" "$label"
        return 1
    fi
}

echo "== system =="
check "git present"         "command -v git"
check "curl present"        "command -v curl"
check "flatpak present"     "command -v flatpak"
check "flathub remote"      "flatpak remotes | grep -q flathub"

echo "== python =="
check "python3 present"     "command -v python3"
check "pyyaml importable"   "python3 -c 'import yaml'"
check "pipx present"        "command -v pipx"
check "uv present"          "command -v uv"

echo "== ollama =="
check "ollama binary"       "command -v ollama"
check "ollama daemon up"    "curl -sf http://localhost:11434/"

echo "== obsidian =="
check "obsidian installed"  "flatpak info md.obsidian.Obsidian"

echo "== vault =="
check "vault directory"     "[ -d \"$HOME/vault\" ]"
check "vault is git repo"   "[ -d \"$HOME/vault/.git\" ]"

echo "== repos =="
check "lumen cloned"        "[ -d \"$HOME/lumen/.git\" ]"
check "dream cycle cloned"  "[ -d \"$HOME/Agent_dream_cycle/.git\" ]"
check "synapse cloned"      "[ -d \"$HOME/synapse/.git\" ]"
check "synapse cli"         "[ -x \"$HOME/synapse/.venv/bin/synapse\" ]"

echo
echo "Done."
