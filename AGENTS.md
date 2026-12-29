# AGENTS.md — muse-teardown

## Project Goal
Build a zero-build, single-file interactive web app (`index.html`) comparing always-on AI agents (**Meta Muse**, **xAI Grok Bot**, **Anthropic Claude Duet**) with a deep-dive security teardown of **Sentinel**, **eBPF egress bypasses**, and **hardened harness patterns**.

## Stack & Environment Constraints
- **Output:** Single-file `index.html` (vanilla HTML5, CSS3, ES6+ JS). Zero build steps.
- **Forbidden:** NO `npm`, `package.json`, React, TypeScript, Vite, Tailwind, or bundler configs.
- **Animation:** CDN-only GSAP 3 + ScrollTrigger (optional lightweight CSS transitions fallback).
- **Theme:** Light architectural editorial palette (clean canvas, crisp hairline borders, high-contrast ink). Never hardcode dark themes.
- **Hosting:** Cloudflare Pages static root (`index.html` only). No R2, no card-gated services.
- **Execution:** Remote-only (`agy --remote-agent`). Do not assume local Chromebook resources.

## Context Offloading Map
- Full comparison tables, architecture specs & security findings → read `docs/content-data.md`.
- UI & motion conventions → read `.agent/skills/zero-build-ui.md`.
- Verification gate → run `.agent/hooks/pre-commit.sh` before finishing.

## Required Interactive Modules
1. **Hero & Quick Verdict:** 1-sentence framing + filterable mode tabs (*Consumer*, *Security Architect*, *Buyer*).
2. **Sentinel Architecture SVG Diagram:** Interactive click-to-inspect layers (`Runtime Cell`, `hatch-authd`, `Sentinel eBPF Gate`, `Host Control Plane`, `OS Notification Leak`).
3. **Egress Bypass Toggle (Vulnerable vs. Hardened):** Side-by-side interactive diff comparing the 4 Muse Sentinel failure modes against hardened microVM / L7 proxy patterns.
4. **Side-by-Side Comparison Matrix:** Sortable/filterable table covering Meta Muse, xAI Grok Bot, and Anthropic Claude Duet (VM, models, security boundaries, pricing, regional access).
5. **Pre-Adoption Checklist:** Interactive checkbox audit of the 6 core questions every Muse user must ask, persisting state in `localStorage`.

## Hard Guardrails
- Keep this file under 100 lines and 800 tokens.
- Ground every price, spec, and security detail strictly in `docs/content-data.md`. Do not invent metrics.
- Every external CDN link must use pinned HTTPS versions.
