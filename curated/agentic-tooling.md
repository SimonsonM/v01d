# Agentic tooling

Runtimes, drivers, and orchestration layers for the two-tier
local-plus-cloud LLM stack.

---

## Installed

### Ollama
- **Homepage:** https://ollama.com
- **Status:** installed
- **Why:** Local LLM runtime. Hosts Qwen2.5:7b (generation), nomic-embed-text
  (embeddings for Lumen ChromaDB), Gemma-2 (fallback). Two-tier routing uses
  Ollama for lightweight work, Claude API for judgment.

### Claude Code
- **Homepage:** https://docs.claude.com/en/docs/claude-code
- **Status:** installed
- **Why:** Agentic coding from terminal. Primary tool for implementation
  work where Claude edits files directly.

### Claude Desktop
- **Homepage:** https://claude.ai/download
- **Status:** installed
- **Why:** Host for MCP servers. Most of the agentic stack is exposed here
  via MCP rather than through the API.

### WeClone
- **Repo:** https://github.com/xming521/WeClone
- **Status:** installed (at ~/.venv)
- **Why:** Personal assistant cloning. Experimental — not in the main loop
  yet.

---

## Curated (not yet installed)

*(none currently)*

---

## Research-only / evaluating

### opencode
- **Status:** research-only
- **Why:** Alternative terminal coding agent. Worth evaluating against
  Claude Code for specific use cases.

### Spec Kit
- **Status:** research-only
- **Why:** Specification-driven agent framework. Referenced in the rover
  build plan.

### superpowers framework
- **Status:** research-only
- **Why:** Agent capability extension patterns. Rover-stack candidate.
