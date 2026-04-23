# Design decisions

Documenting the architectural choices so anyone reading (including future
me) can understand why it looks the way it does.

## Why bash, not Ansible / Python / Nix

This is a single-host developer stack. Ansible is overkill and adds a
runtime dependency. A Python bootstrapper is more fragile than bash for
pre-Python system setup — chicken-and-egg when Python itself is a stage.
Nix would be technically ideal but has a learning curve steep enough to
discourage actual use and adds a parallel package ecosystem most tools
in the stack don't ship for.

Bash with `set -euo pipefail`, a small shared library, and idempotency
checks is the smallest tool that does the job.

## Why modular stages instead of one script

Three reasons:

1. **Debuggability.** When something breaks, you re-run one stage, not
   the whole installer.
2. **Extensibility.** Adding a new component is a new file, not a diff
   across a thousand-line script.
3. **Opt-in granularity.** A laptop build might skip the music stack
   and GPU-heavy components. A server build might skip Obsidian.

## Why idempotent

Because the installer will be re-run — after adding a new component,
after wiping a machine, on a second machine. Non-idempotent installers
are write-once and become stale. State lives in `~/.v01d/<stage>.done`
so stages can self-report completion and skip cleanly.

## Why not Docker

The stack depends on:

- GPU access (Ollama, ACE-Step, AudioCraft)
- Local filesystem for MCP stdio servers and the Obsidian vault
- Cron-scheduled Python processes (Dream Cycle)
- Native desktop integration (Obsidian, Claude Desktop)

Containerizing fights every one of these. Bare-metal Ubuntu is the right
substrate for what this stack actually is.

## Why split `config/stack.yaml` from `curated/*.md`

`stack.yaml` is machine-readable install graph. `curated/` is
human-readable rationale. They serve different audiences — the
installer and the reader — and conflating them produces either a YAML
file nobody reads or a markdown file the installer can't parse.

They can drift. `tests/verify-curated.sh` (TODO) will flag drift.

## Why the separate hardening repo stays separate

`SimonsonM/Ubuntu-24.04-install-` handles system hardening, firewall
rules, net-sec tooling, ProjectDiscovery. v01d handles the agentic
stack on top of that substrate. Conflating them would make a single
installer that does both badly. Two focused repos each do one thing.

## Why sessions, not individual memories, become vault notes

(Documented in the Lumen vault mirror commits.) Memory-level writes
would produce hundreds of tiny files per week — vault bankruptcy.
Session-level writes match the natural unit of conversation and cap
file growth at roughly one per significant interaction.

## Open design questions

- Whether SOMA becomes a separate framework or folds into Dream Cycle
  as a daytime mode (leaning: fold in, extract DELTA as a standalone lib)
- Whether `curated/*.md` should be auto-synced with `stack.yaml` or
  stay independent (current answer: independent, verify with a test)
- Whether to add a `status` CLI that reports what's running / failing
  across the stack
