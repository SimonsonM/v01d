#!/usr/bin/env bash
# 90-portfolio-repos — stub. Clones and configures. See TODO below for implementation.
set -euo pipefail
_stage_name="90-portfolio-repos"
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"

# TODO: implement the following:
# - Read repo list from config/stack.yaml for this stage
# - git_clone_or_pull each repo to its configured dest
# - python_venv_ensure for each repo that has a pyproject.toml or requirements.txt
# - pip install -e . inside each venv
# - Stage-specific post-install: cron wiring for dream_cycle, chroma init for lumen, etc.
#
# For now this stage is a no-op so bootstrap doesn't break.

warn "90-portfolio-repos: not yet implemented — skipping"
exit 0
