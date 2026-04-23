#!/usr/bin/env bash
# v01d — modular stack bootstrap
# Usage: ./bootstrap.sh [--yes] [--only <stage>] [--skip <stage>] [--list]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export V01D_ROOT="$SCRIPT_DIR"

# shellcheck source=stages/_lib.sh
_stage_name="bootstrap"
source "$SCRIPT_DIR/stages/_lib.sh"

ONLY=""
SKIP=""
LIST=0

while [[ $# -gt 0 ]]; do
    case "$1" in
        --yes|-y)    export V01D_YES=1 ;;
        --only)      ONLY="$2"; shift ;;
        --skip)      SKIP="$2"; shift ;;
        --list)      LIST=1 ;;
        --help|-h)
            cat <<'HELP'
v01d bootstrap — install and configure the full stack

Usage:
  ./bootstrap.sh                run all enabled stages
  ./bootstrap.sh --list         list stages and status
  ./bootstrap.sh --only NAME    run only the named stage (matches filename)
  ./bootstrap.sh --skip NAME    skip the named stage
  ./bootstrap.sh --yes          non-interactive mode, assume yes to prompts

State is cached in ~/.v01d/ — delete a <stage>.done file to force a re-run.
Config lives in config/stack.yaml.
HELP
            exit 0
            ;;
        *) die "unknown arg: $1" ;;
    esac
    shift
done

# Find stage scripts, sorted by filename
mapfile -t STAGE_FILES < <(find "$SCRIPT_DIR/stages" -maxdepth 1 -type f -name '[0-9]*.sh' | sort)

if [[ ${#STAGE_FILES[@]} -eq 0 ]]; then
    die "no stages found in $SCRIPT_DIR/stages/"
fi

if [[ "$LIST" == "1" ]]; then
    printf "%-4s %-20s %-10s %s\n" "#" "stage" "done?" "path"
    printf "%-4s %-20s %-10s %s\n" "---" "-----" "-----" "----"
    for f in "${STAGE_FILES[@]}"; do
        name="$(basename "$f" .sh)"
        num="${name%%-*}"
        stage="${name#*-}"
        done_mark="-"
        [[ -f "$V01D_STATE_DIR/$name.done" ]] && done_mark="done"
        printf "%-4s %-20s %-10s %s\n" "$num" "$stage" "$done_mark" "$f"
    done
    exit 0
fi

info "v01d bootstrap starting ($(date))"
info "root:  $V01D_ROOT"
info "state: $V01D_STATE_DIR"

for f in "${STAGE_FILES[@]}"; do
    name="$(basename "$f" .sh)"
    stage="${name#*-}"

    if [[ -n "$ONLY" && "$stage" != "$ONLY" && "$name" != "$ONLY" ]]; then
        continue
    fi
    if [[ -n "$SKIP" && ( "$stage" == "$SKIP" || "$name" == "$SKIP" ) ]]; then
        skip "--skip: $name"
        continue
    fi

    echo
    info "===== running $name ====="
    bash "$f" || { err "$name failed"; exit 1; }
done

echo
ok "bootstrap complete"
