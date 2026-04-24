# MCP servers

Model Context Protocol servers that extend an LLM client (Claude Desktop,
Claude Code) with tools, memory, or data access. Stdio transport unless
otherwise noted.

---

## Installed

### mempalace
- **Repo:** https://github.com/SimonsonM/mempalace
- **Status:** installed
- **Why:** Palace-of-memory structured knowledge store with wing/room/drawer
  taxonomy and a separate knowledge graph for facts. Complements Lumen's
  session-scoped memory with long-term semantic storage.

### gimp-mcp
- **Repo:** https://github.com/SimonsonM/gimp-mcp
- **Status:** installed
- **Why:** Lets Claude execute GIMP Script-Fu for image generation and
  manipulation. Used for MKCGA art pieces.

### github
- **Source:** official anthropic-ai MCP server
- **Status:** installed
- **Why:** Repo operations from Claude without shelling out. Search, read,
  commit, PR review.

### lumen
- **Repo:** https://github.com/SimonsonM/lumen
- **Status:** installed
- **Why:** Own project. Persistent memory with room routing (technical,
  creative, identity, memory, projects, relationships, consciousness) and
  ChromaDB backend. Mirrors sessions to the Obsidian vault.

### mem0
- **Source:** mem0ai/mem0 community MCP
- **Status:** installed
- **Why:** Lightweight long-term memory — used as a baseline comparison to
  Lumen while Lumen was being built out.

### context7
- **Source:** upstash/context7 MCP
- **Status:** installed
- **Why:** Up-to-date library documentation lookup. Reduces training-data
  staleness for code generation tasks.

### sqlite
- **Source:** official anthropic-ai MCP server
- **Status:** installed
- **Why:** Direct query access to local SQLite databases from Claude.

### desktop-commander
- **Source:** wonderwhy-er/DesktopCommanderMCP
- **Status:** installed
- **Why:** Filesystem + process control — essential for Claude Desktop to
  operate on V01d directly rather than via copy-paste.

### synapse
- **Repo:** https://github.com/SimonsonM/synapse
- **Status:** installed
- **Why:** GraphRAG read-layer over the Obsidian vault. Hybrid vector +
  graph retrieval using wikilinks and frontmatter as structure. Closes
  the read loop on Lumen and Dream Cycle writes — the vault stops being
  write-only. Local Ollama embeddings (nomic-embed-text), ChromaDB store,
  NetworkX graph, no LLM cost at index time.

---

## Curated (not yet installed)

*(none currently)*

---

## Research-only / evaluating

*(none currently)*
