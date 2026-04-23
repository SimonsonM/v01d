#!/usr/bin/env bash
# Ollama + model pulls. Skips models that are already pulled.
set -euo pipefail
_stage_name="20-ollama"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

if ! stage_enabled ollama; then
    skip "disabled in stack.yaml"
    exit 0
fi

if ! have_cmd ollama; then
    info "installing ollama"
    curl -fsSL https://ollama.com/install.sh | sh
else
    skip "ollama already installed"
fi

# Wait for the service to be reachable. The installer sets up systemd but it
# may not be ready immediately.
info "waiting for ollama service"
for i in {1..15}; do
    if curl -sf http://localhost:11434/ >/dev/null 2>&1; then
        break
    fi
    sleep 1
done

if ! curl -sf http://localhost:11434/ >/dev/null 2>&1; then
    warn "ollama service not responding; models will not be pulled"
    warn "start it manually: sudo systemctl start ollama"
    exit 0
fi

mapfile -t MODELS < <(python3 -c "
import yaml
with open('$V01D_CONFIG') as f:
    d = yaml.safe_load(f)
for m in d.get('stages', {}).get('ollama', {}).get('models', []):
    print(m)
")

# Current list of pulled models
have_model() {
    ollama list 2>/dev/null | awk 'NR>1 {print $1}' | grep -qx "$1"
}

for model in "${MODELS[@]}"; do
    if have_model "$model"; then
        skip "ollama model: $model"
    else
        info "pulling ollama model: $model (this can take several GB)"
        ollama pull "$model"
    fi
done

mark_done
ok "ollama stage complete"
