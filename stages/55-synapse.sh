#!/usr/bin/env bash
# Synapse — GraphRAG MCP server over the Obsidian vault.
# Clones the repo, sets up a venv, installs the package, runs an initial
# index against the configured vault.
set -euo pipefail
_stage_name="55-synapse"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled synapse; then
    skip "disabled in stack.yaml"
    exit 0
fi

REPO="$(config_get '.stages.synapse.repo')"
DEST="$(config_get '.stages.synapse.dest')"
DEST="${DEST/#\~/$HOME}"
VAULT="$(config_get '.stages.obsidian.vault_path')"
VAULT="${VAULT/#\~/$HOME}"
INDEX_ON_INSTALL="$(config_get '.stages.synapse.index_on_install')"

if [[ -z "$REPO" ]] || [[ -z "$DEST" ]]; then
    die "synapse: repo and dest must be configured in stack.yaml"
fi

# Clone or pull
git_clone_or_pull "$REPO" "$DEST"

# Create venv and install
python_venv_ensure "$DEST/.venv"
info "installing synapse (editable)"
"$DEST/.venv/bin/pip" install --quiet -e "$DEST"

# Verify the CLI is reachable
if [[ ! -x "$DEST/.venv/bin/synapse" ]]; then
    die "synapse CLI not installed correctly at $DEST/.venv/bin/synapse"
fi

# Verify nomic-embed-text is pulled (synapse depends on it)
if have_cmd ollama; then
    if ! ollama list 2>/dev/null | awk 'NR>1 {print $1}' | grep -qx "nomic-embed-text"; then
        warn "nomic-embed-text not pulled — synapse won't index until it is"
        warn "run: ollama pull nomic-embed-text"
    fi
else
    warn "ollama not installed — run stage 20-ollama first or synapse won't work"
fi

# Optional initial index
if [[ "$INDEX_ON_INSTALL" == "True" ]]; then
    if [[ ! -d "$VAULT" ]]; then
        warn "vault not found at $VAULT — skipping initial index"
    else
        info "running initial vault index (this can take a minute)"
        SYNAPSE_VAULT="$VAULT" "$DEST/.venv/bin/synapse" index || \
            warn "initial index failed — run manually: synapse index"
    fi
fi

mark_done
ok "synapse stage complete"
ok "to wire into Claude Desktop, add the MCP config from $DEST/README.md"
