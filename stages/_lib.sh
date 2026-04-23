# shellcheck shell=bash
# v01d stage library — sourced by every stage script.

set -euo pipefail

V01D_ROOT="${V01D_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
V01D_STATE_DIR="${V01D_STATE_DIR:-$HOME/.v01d}"
mkdir -p "$V01D_STATE_DIR"

if [[ -t 1 ]]; then
    C_RESET='\033[0m'; C_DIM='\033[2m'
    C_RED='\033[31m'; C_GREEN='\033[32m'; C_YELLOW='\033[33m'; C_BLUE='\033[34m'
else
    C_RESET=''; C_DIM=''; C_RED=''; C_GREEN=''; C_YELLOW=''; C_BLUE=''
fi

_stage_name="${_stage_name:-unknown}"

log()   { printf "${C_DIM}[%s]${C_RESET} %s\n"       "$_stage_name" "$*"; }
info()  { printf "${C_BLUE}[%s]${C_RESET} %s\n"      "$_stage_name" "$*"; }
ok()    { printf "${C_GREEN}[%s] OK${C_RESET} %s\n"  "$_stage_name" "$*"; }
warn()  { printf "${C_YELLOW}[%s] !${C_RESET} %s\n"  "$_stage_name" "$*" >&2; }
err()   { printf "${C_RED}[%s] X${C_RESET} %s\n"     "$_stage_name" "$*" >&2; }
skip()  { printf "${C_DIM}[%s] - %s${C_RESET}\n"     "$_stage_name" "$*"; }
die()   { err "$*"; exit 1; }

mark_done()  { touch "$V01D_STATE_DIR/$_stage_name.done"; }
is_done()    { [[ -f "$V01D_STATE_DIR/$_stage_name.done" ]]; }
clear_done() { rm -f "$V01D_STATE_DIR/$_stage_name.done"; }

have_cmd()  { command -v "$1" >/dev/null 2>&1; }
have_path() { [[ -e "$1" ]]; }

apt_installed() { dpkg -s "$1" >/dev/null 2>&1; }

apt_install() {
    local missing=()
    for pkg in "$@"; do
        apt_installed "$pkg" || missing+=("$pkg")
    done
    if [[ ${#missing[@]} -eq 0 ]]; then
        skip "apt: all packages present (${*})"
        return 0
    fi
    info "apt install: ${missing[*]}"
    sudo apt-get install -y "${missing[@]}"
}

apt_update_once() {
    local stamp="$V01D_STATE_DIR/.apt-updated"
    if [[ -f "$stamp" ]] && find "$stamp" -mmin -60 2>/dev/null | grep -q .; then
        return 0
    fi
    info "apt update"
    sudo apt-get update -qq
    touch "$stamp"
}

flatpak_installed() { flatpak info "$1" >/dev/null 2>&1; }

flatpak_install() {
    if flatpak_installed "$1"; then
        skip "flatpak: $1 present"
        return 0
    fi
    info "flatpak install: $1"
    flatpak install -y flathub "$1"
}

python_venv_ensure() {
    local venv="$1"
    if [[ -x "$venv/bin/python" ]]; then
        skip "venv exists: $venv"
        return 0
    fi
    info "creating venv: $venv"
    python3 -m venv "$venv"
    "$venv/bin/pip" install --quiet --upgrade pip
}

git_clone_or_pull() {
    local url="$1" dest="$2"
    if [[ -d "$dest/.git" ]]; then
        skip "repo exists: $dest"
        return 0
    fi
    if [[ -e "$dest" ]]; then
        die "path exists but is not a git repo: $dest"
    fi
    info "cloning: $url -> $dest"
    git clone --quiet "$url" "$dest"
}

V01D_CONFIG="${V01D_CONFIG:-$V01D_ROOT/config/stack.yaml}"

config_get() {
    local path="$1"
    if have_cmd yq; then
        yq -r "$path // \"\"" "$V01D_CONFIG"
    else
        python3 -c "
import sys, yaml
with open('$V01D_CONFIG') as f:
    d = yaml.safe_load(f) or {}
keys = '$path'.lstrip('.').split('.')
cur = d
for k in keys:
    if isinstance(cur, dict) and k in cur:
        cur = cur[k]
    else:
        cur = ''
        break
print(cur if cur is not None else '')
"
    fi
}

stage_enabled() {
    local val
    val="$(config_get ".stages.$1.enabled")"
    [[ "$val" == "True" || "$val" == "true" ]]
}

confirm() {
    local prompt="${1:-Continue?}"
    if [[ "${V01D_YES:-}" == "1" ]]; then
        return 0
    fi
    read -rp "$prompt [y/N] " ans
    [[ "$ans" =~ ^[Yy] ]]
}
