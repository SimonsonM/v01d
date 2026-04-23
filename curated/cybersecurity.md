# Cybersecurity tooling

Delegated to the separate [`SimonsonM/Ubuntu-24.04-install-`](https://github.com/SimonsonM/Ubuntu-24.04-install-)
repo, which handles system hardening, net-sec tooling, and ProjectDiscovery
installation. v01d does not duplicate that work.

---

## Delegated

### Ubuntu-24.04-install-
- **Repo:** https://github.com/SimonsonM/Ubuntu-24.04-install-
- **Status:** delegated
- **Why:** Canonical home for system hardening + net-sec tooling. Separate
  concern from v01d's agentic stack. Run first on a fresh machine, then
  v01d layers on top.

---

## Tracked (part of the hardening stack)

### ProjectDiscovery suite
- **Tools:** nuclei, subfinder, httpx, naabu, katana
- **Status:** installed (via Ubuntu-24.04-install-)
- **Why:** Core recon + vulnerability scanning stack. Used in prior
  Wembley Partners work and for Security+ preparation.

### faster-whisper, opencv, mediapipe
- **Status:** installed
- **Why:** Installed alongside the security stack on V01d. Used for
  GigHUD AI (OCR + HUD) and MobileClaw (accessibility service vision).
