---
name: zero-build-ui
description: Enforce single-file vanilla HTML/CSS/JS with a light architectural layout and GSAP scroll reveals.
---
# Rules
1. Use CSS custom properties on `:root` for a light editorial palette:
   - `--bg: #f8f9fa; --surface: #ffffff; --ink: #111827; --muted: #4b5563; --border: #e5e7eb; --accent: #0f766e; --danger: #b91c1c;`
2. Keep layout responsive using CSS Grid (`minmax(280px, 1fr)`) and Flexbox. No external CSS frameworks.
3. Load GSAP + ScrollTrigger from `cdnjs.cloudflare.com` with graceful CSS fallback if offline.
4. Keep JS modular inside one `<script>` block using `const data = { ... }` hydrated directly into the DOM.
5. Include keyboard accessibility (`aria-pressed`, `role="tablist"`) for tabs, architecture diagram nodes, and the checklist.
