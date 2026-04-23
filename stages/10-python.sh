#!/usr/bin/env bash
# Python 3.12 + pipx + uv + pyyaml (required for every stage's config reads)
set -euo pipefail
_stage_name="10-python"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled python; then
    skip "disabled in stack.yaml"
    exit 0
fi

if is_done; then
    skip "already completed"
    exit 0
fi

apt_update_once
apt_install python3 python3-venv python3-pip python3-full

# PyYAML is required for config_get on machines without yq.
# Using --break-system-packages because Ubuntu 24 has PEP 668 enforced.
if ! python3 -c "import yaml" 2>/dev/null; then
    info "installing pyyaml"
    pip3 install --break-system-packages --quiet pyyaml
fi

if [[ "$(config_get '.stages.python.install_pipx')" == "True" ]]; then
    if ! have_cmd pipx; then
        apt_install pipx
        pipx ensurepath >/dev/null 2>&1 || true
    else
        skip "pipx already installed"
    fi
fi

if [[ "$(config_get '.stages.python.install_uv')" == "True" ]]; then
    if ! have_cmd uv; then
        info "installing uv"
        curl -LsSf https://astral.sh/uv/install.sh | sh
    else
        skip "uv already installed"
    fi
fi

mark_done
ok "python stage complete"
