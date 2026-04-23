#!/usr/bin/env bash
# Vault structure + git init. Independent of Obsidian being installed; the
# vault is just a directory of markdown files that tools mirror into.
set -euo pipefail
_stage_name="40-vault"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled obsidian; then
    skip "vault depends on obsidian stage being enabled"
    exit 0
fi

VAULT_PATH="$(config_get '.stages.obsidian.vault_path')"
VAULT_PATH="${VAULT_PATH/#\~/$HOME}"

if [[ -z "$VAULT_PATH" ]]; then
    die "no vault_path configured"
fi

info "vault path: $VAULT_PATH"
mkdir -p "$VAULT_PATH"

mapfile -t FOLDERS < <(python3 -c "
import yaml
with open('$V01D_CONFIG') as f:
    d = yaml.safe_load(f)
for v in d.get('stages', {}).get('obsidian', {}).get('vault_folders', []):
    print(v)
")

for folder in "${FOLDERS[@]}"; do
    target="$VAULT_PATH/$folder"
    if [[ -d "$target" ]]; then
        skip "folder exists: $folder"
    else
        mkdir -p "$target"
        info "created: $folder"
    fi
done

# README marker so Obsidian has something to show
if [[ ! -f "$VAULT_PATH/README.md" ]]; then
    cat > "$VAULT_PATH/README.md" <<README
# Vault

Obsidian vault created by v01d bootstrap on $(date -I).

## Structure

$(for f in "${FOLDERS[@]}"; do echo "- \`$f/\`"; done)

Dream Cycle writes to \`40-Dream-Cycle/\`. Lumen writes to \`20-Projects/lumen-sessions/\`.
README
    info "created vault README"
fi

# Vault git init (if enabled)
if stage_enabled vault_git; then
    if [[ -d "$VAULT_PATH/.git" ]]; then
        skip "vault is already a git repo"
    else
        info "initializing git in vault"
        (
            cd "$VAULT_PATH"
            git init -q
            cat > .gitignore <<VAULTGI
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/cache
.trash/
VAULTGI
            git add -A
            git -c user.email="${GIT_AUTHOR_EMAIL:-v01d@local}" \
                -c user.name="${GIT_AUTHOR_NAME:-v01d}" \
                commit -q -m "initial vault structure (v01d bootstrap)"
        )
        ok "vault initialized as git repo"
    fi

    REMOTE="$(config_get '.stages.vault_git.remote')"
    if [[ -n "$REMOTE" ]]; then
        if git -C "$VAULT_PATH" remote | grep -qx origin; then
            skip "remote 'origin' already configured"
        else
            git -C "$VAULT_PATH" remote add origin "$REMOTE"
            info "added remote: $REMOTE"
        fi
    fi
fi

mark_done
ok "vault stage complete"
