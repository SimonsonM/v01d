# v01d

Modular bootstrap for the Simonson agentic stack. Named after the machine
it was originally built on (`V01d`).

## What this is

A reproducible installer for a local-plus-cloud LLM stack. Not a platform,
not a framework — a **sequence of idempotent stages** that install and
configure the tools as a coherent whole.

The stack itself:

- **Two-tier LLM routing** — Ollama (local Qwen/Gemma for generation and
  embeddings) + Claude API (for judgment and synthesis)
- **Persistent memory** — [Lumen](https://github.com/SimonsonM/lumen) with
  ChromaDB backend and room-routed synthesis
- **Nightly reflection** — [Agent_dream_cycle](https://github.com/SimonsonM/Agent_dream_cycle)
  scanning arxiv, reflecting on its own performance, and writing judged
  outputs to the knowledge base
- **Knowledge base** — Obsidian vault as the human-readable projection
  layer. Lumen and Dream Cycle both mirror into it
- **MCP servers** — mempalace, gimp-mcp, lumen, context7, sqlite, github,
  Desktop Commander
- **Creative tooling** — music21-mcp, SuperCollider, ACE-Step, AudioCraft

## Usage

```bash
git clone https://github.com/SimonsonM/v01d
cd v01d
./bootstrap.sh --list        # see the stages and their status
./bootstrap.sh               # run all enabled stages
./bootstrap.sh --only vault  # run just one
./bootstrap.sh --yes         # non-interactive
```

Each stage caches completion in `~/.v01d/<stage>.done`. Delete that file
(or pass `V01D_FORCE=1`) to re-run a stage.

## Configuration

`config/stack.yaml` controls which stages run, which repos get cloned,
which Ollama models get pulled, and where things land. Every stage can
be toggled with `enabled: true|false`.

Environment secrets (API keys, SMTP creds) go in `~/.v01d/env` — copy
`env.example` and fill in. That file is gitignored.

## Adding a new component

1. Add a new `stages/NN-<name>.sh` file — idempotent, self-contained,
   sources `_lib.sh` for logging and helpers.
2. Add a `stages.<name>` block to `config/stack.yaml`.
3. Add an entry to the appropriate file in `curated/`.
4. (Optional) Add a check to `tests/verify.sh`.

That's it. The framework absorbs new components without refactoring.

## Structure

```
v01d/
  bootstrap.sh          top-level orchestrator
  stages/
    _lib.sh             shared bash library
    00-system.sh        apt deps + flatpak
    10-python.sh        python 3.12 + uv + pipx
    20-ollama.sh        ollama + model pulls
    30-obsidian.sh      obsidian via flatpak
    40-vault.sh         vault structure + git init
    50-mcp-servers.sh   (stub)
    60-dream-cycle.sh   (stub)
    70-lumen.sh         (stub)
    80-music-stack.sh   (stub)
    90-portfolio-repos.sh (stub)
  config/
    stack.yaml          which stages, which repos, which models
  curated/
    README.md           index
    mcp-servers.md      MCP servers installed + curated
    agentic-tooling.md  Claude Code, Ollama, Desktop Commander
    portfolio.md        my GitHub repos in the stack
    creative-media.md   music / image / audio tools
    cybersecurity.md    delegated to Ubuntu-24.04-install-
    research-reading.md reading list, not installed
  tests/
    verify.sh           post-install health check
  env.example           copy to ~/.v01d/env
  DECISIONS.md          why modular, why bash, why not Docker
```

## Status

- **Phase 1 (this commit):** scaffold + working stages for system,
  python, ollama, obsidian, vault
- **Phase 2:** implement MCP server, Dream Cycle, Lumen stages
- **Phase 3:** music stack, portfolio repos, cron wiring, verify harness

## Related

- [`SimonsonM/Ubuntu-24.04-install-`](https://github.com/SimonsonM/Ubuntu-24.04-install-)
  — system hardening and net-sec tooling. Run first on a fresh machine.
- [`SimonsonM/lumen`](https://github.com/SimonsonM/lumen) — memory layer
- [`SimonsonM/Agent_dream_cycle`](https://github.com/SimonsonM/Agent_dream_cycle)
  — nightly research agent

## License

MIT. See `LICENSE`.
