# Remote Execution Prompt

/goal Read AGENTS.md, docs/content-data.md, and .agent/skills/zero-build-ui.md. Build the complete single-file interactive web app in `index.html`.
Include:
1. Audience switcher tabs (Consumer, Security Architect, Buyer) that reorder/highlight relevant sections.
2. Interactive SVG diagram of Meta Muse's Secure VM showing `Runtime Cell`, `hatch-authd`, `Sentinel eBPF Gate`, `Host Control Plane`, and `OS Notification Leak`—clicking any node reveals its exact mechanism and failure gap.
3. Vulnerable vs. Hardened toggle table mapping the 4 Sentinel egress failures to hardened microVM / L7 proxy defenses.
4. Filterable comparison table for Meta Muse, xAI Grok Bot, and Anthropic Claude Duet.
5. Persistent `localStorage` Pre-Adoption Checklist (6 questions) with a live readiness score badge.
Run `.agent/hooks/pre-commit.sh` when complete and report any violations.

## Multi-Tier Contingency Plan
- **Plan A (Default):** Run `agy --remote-agent` against the repo; verify `index.html` locally in browser; deploy root straight to Cloudflare Pages.
- **Plan B (CDN blocked / slow GSAP):** Strip CDN `<script>` tags and rely on pure CSS `@keyframes` + `IntersectionObserver` scroll reveals inside `index.html`.
- **Plan C (Remote agent hits token limit):** Split the task into two passes: Pass 1 builds static HTML/CSS + comparison matrix; Pass 2 wires the interactive SVG diagram, toggle table, and `localStorage` checklist.
- **Plan D (Cloudflare Pages deploy issue):** Push `index.html` directly to GitHub Pages (`main` branch root) as an instant zero-config mirror.
