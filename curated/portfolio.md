# Portfolio repos

My own projects — part of the stack either because they provide capability
(Lumen, Dream Cycle, music21-mcp) or because they're portfolio evidence
of the work (data-quality-validator, AgentFlow, responsible-ai-dashboard).

---

## Installed (part of the running stack)

### lumen
- **Repo:** https://github.com/SimonsonM/lumen
- **Status:** installed
- **Why:** Persistent memory architecture with room routing and ChromaDB
  backend. Vault mirror added 2026-04.

### Agent_dream_cycle
- **Repo:** https://github.com/SimonsonM/Agent_dream_cycle
- **Status:** installed
- **Why:** Nightly research/reflection agent. Four phases:
  scan, reflect, research, judge/stage. Vault mirror + atomic paper notes
  added 2026-04.

### music21-mcp
- **Repo:** https://github.com/SimonsonM/music21-mcp
- **Status:** installed
- **Why:** MCP server exposing music21's theory and composition tools.
  Seven tools — key detection, harmonization, counterpoint, etc.

### synapse
- **Repo:** https://github.com/SimonsonM/synapse
- **Status:** installed
- **Why:** GraphRAG MCP server over the vault. Read-layer that connects
  Lumen and Dream Cycle writes by relationship, not just keyword. The
  third leg of the memory architecture: Lumen writes session memory,
  Dream Cycle writes nightly research, synapse makes both queryable as
  one graph.

---

## Installed (portfolio, not in the daily loop)

### data-quality-validator
- **Repo:** https://github.com/SimonsonM/data-quality-validator
- **Status:** installed
- **Why:** Data quality validation tool. Portfolio piece demonstrating
  data engineering chops.

### AgentFlow
- **Repo:** https://github.com/SimonsonM/AgentFlow
- **Status:** installed
- **Why:** Multi-agent orchestration with judge-agent verification layer.
  Portfolio piece.

### responsible-ai-dashboard
- **Repo:** https://github.com/SimonsonM/responsible-ai-dashboard
- **Status:** installed
- **Why:** Azure ML-powered fairness/explainability dashboard. Portfolio
  piece showing MLOps + responsible AI experience.

---

## Planned

### Text-to-SQL Analytics Agent
- **Status:** planned
- **Why:** Next portfolio build. NL to validated SQL, safe execution,
  explained results, self-correction loop. Targets data analytics roles.

### SOMA / DELTA (or extension of Dream Cycle)
- **Status:** planned / in-design
- **Why:** Failure taxonomy + daytime orchestration. Under active design —
  may land as a Dream Cycle extension rather than a separate framework.
