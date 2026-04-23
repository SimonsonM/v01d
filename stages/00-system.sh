#!/usr/bin/env bash
# System-level apt packages. Baseline dependencies every later stage can rely on.
set -euo pipefail
_stage_name="00-system"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled system; then
    skip "disabled in stack.yaml"
    exit 0
fi

if is_done; then
    skip "already completed (delete ~/.v01d/$_stage_name.done to redo)"
    exit 0
fi

apt_update_once

mapfile -t PKGS < <(python3 -c "
import yaml
with open('$V01D_CONFIG') as f:
    d = yaml.safe_load(f)
for p in d.get('stages', {}).get('system', {}).get('packages', []):
    print(p)
")

if [[ ${#PKGS[@]} -eq 0 ]]; then
    warn "no packages listed in config; nothing to install"
else
    apt_install "${PKGS[@]}"
fi

# Flatpak is a separate concern — needed for Obsidian stage. Install now so later
# stages can assume it exists.
if ! have_cmd flatpak; then
    info "installing flatpak"
    apt_install flatpak
fi

# Add flathub remote (idempotent — --if-not-exists is built in)
info "ensuring flathub remote"
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

mark_done
ok "system stage complete"
