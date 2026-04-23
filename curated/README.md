# Curated tooling

Human-readable source of truth for the stack. Each file lists the tools
selected in a category, with status (installed / curated / research-only /
deprecated) and rationale.

## Files

- [`mcp-servers.md`](mcp-servers.md) — MCP servers (installed + curated)
- [`agentic-tooling.md`](agentic-tooling.md) — Claude Code, Ollama, Desktop
  Commander, and the broader agentic runtime
- [`portfolio.md`](portfolio.md) — my GitHub repos that are part of the stack
- [`creative-media.md`](creative-media.md) — music, image, audio tools
- [`cybersecurity.md`](cybersecurity.md) — security tooling (mostly deferred
  to `SimonsonM/Ubuntu-24.04-install-`)
- [`research-reading.md`](research-reading.md) — reading list, not installed.
  Robotics / embodiment / research tooling I intend to explore.

## Entry schema

Every entry has frontmatter:

```yaml
---
name: short-name
repo: https://github.com/...    # or homepage
category: one-of-the-files
status: installed | curated | research-only | deprecated
added: YYYY-MM
why: "one line on what it does and why it's here"
---
```

## Relationship to `config/stack.yaml`

`stack.yaml` is the machine-readable install graph. `curated/*.md` is the
human-readable rationale. They are maintained independently and can drift;
`tests/verify-curated.sh` (TODO) will flag drift.

When a tool graduates from `research-only` to `installed`, update both.
