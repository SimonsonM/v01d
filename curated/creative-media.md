# Creative / media tooling

Music, image, and audio tooling for MKCGA and the creative-work side of
the stack.

---

## Installed

### music21
- **Homepage:** https://www.music21.org
- **Status:** installed (in the music21-mcp venv)
- **Why:** Python toolkit for symbolic music. Foundation for music21-mcp.

### SuperCollider
- **Homepage:** https://supercollider.github.io
- **Status:** installed (apt)
- **Why:** Real-time audio synthesis. Used for generative ambient pieces
  ("Liminal Static").

### MuJoCo
- **Homepage:** https://mujoco.org
- **Status:** installed
- **Why:** Physics simulation. Rover build preparation.

### GIMP
- **Homepage:** https://www.gimp.org
- **Status:** installed
- **Why:** Paired with gimp-mcp for Claude-driven image work.

---

## Installed but heavy (off by default in bootstrap)

### ACE-Step
- **Status:** installed (torch 2.10.0+cu128 venv)
- **Why:** Music generation model. Heavy GPU dependency. Off in bootstrap
  default — enable `music_stack.install_ace_step` to include.

### AudioCraft 1.4.0a2
- **Status:** installed (torch 2.5.1+cu121 venv)
- **Why:** MusicGen + AudioGen. Heavy GPU dependency. Same gate.

---

## Curated / research-only

### Adobe Fresco
- **Status:** curated (non-Linux)
- **Why:** Wacom + Fresco pipeline for Murica! vector caricatures.
  Not installable on Linux — kept here as reference for the creative stack.
