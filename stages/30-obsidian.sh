#!/usr/bin/env bash
# Obsidian via flatpak + flathub.
set -euo pipefail
_stage_name="30-obsidian"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled obsidian; then
    skip "disabled in stack.yaml"
    exit 0
fi

if ! have_cmd flatpak; then
    die "flatpak not installed — run 00-system first"
fi

flatpak_install md.obsidian.Obsidian

mark_done
ok "obsidian stage complete"
