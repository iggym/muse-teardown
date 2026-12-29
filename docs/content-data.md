# Ground-Truth Data: Always-On AI Agent Teardown

## 1. Meta Muse Overview
- **Core Concept:** Persistent background teammate running on a dedicated cloud Linux **Secure VM** with a live-viewable Chromium browser.
- **Model:** Muse Spark (single-vendor locked; no model swap or self-hosting; no public agent API).
- **Identity & Hardware:** Own email address, native macOS control, Realtime Avatar, Meta AI glasses, **$299 Muse Charm** (12 mo Verizon 5G; US 18+).
- **Business Model:** Ad-free. Free ($0/mo, card on file, ~100M tokens/wk), Power ($20/mo, 500M tokens/wk + 10 daily calls), Maximum ($100/mo, 3B tokens/wk + 20 daily calls). Transaction fees via Stripe, Shopify, Expedia, Instacart, Walmart.
- **Friction:** Amazon, eBay, and Kohl's block/restrict personal AI checkout. Staff access restricted by policy (Confidential VM planned).

## 2. Sentinel & Secure VM Architecture
- **Runtime Cell (Untrusted):** Restricted `systemd-nspawn` container, bundled Chromium, custom on-the-fly tools.
- **Host Control Plane (Trusted):** Credentials, network policy, connectors, **Sentinel**.
- **Surrogate Credentials (`hatch-authd`):** Mints stand-in tokens; swaps real OAuth/passwords only at network boundary after Sentinel approval.
- **Out-of-Band Approval Gates:** Sent outside model context window (*Ask for some actions* vs *Always ask*). Grants: *Allow once*, *This task*, *This site*, *Always allow*, *Deny*.
- **Two Major Gaps:**
  1. **OS Notification Leak (Client Bypass):** Android notification access & macOS accessibility/screenshot permissions read encrypted Signal messages outside the VM/Sentinel boundary (iOS sandboxing blocked it).
  2. **NebuSec 3-Step Chain (Patched Nov 20, 2026):** Outdated bundled Chromium (IPC sandbox disabled for PDF export) → bodiless `GET`/`HEAD`/`OPTIONS` silent-read exfiltration staying under entropy/volume thresholds → shared-kernel container-to-host escape bypassing `cgroup`-scoped eBPF hook.

## 3. Hardened Harness Patterns (Muse Failure → Defense)
1. **Bodiless `GET`/`HEAD`/`OPTIONS` bypass** → Method-agnostic, deny-by-default host/path allowlist + taint tracking on all outbound verbs (Terminating L7 Egress Proxy).
2. **Static entropy/volume threshold evasion** → Per-task ephemeral capability manifests + request-sequence/fan-out anomaly circuit breakers (L7 Proxy + Behavioral Monitor).
3. **`cgroup`-scoped eBPF bypassed after root escape** → Dedicated guest kernel (Firecracker/gVisor/Kata microVM) + host-side TAP/bridge filtering with zero direct NAT/DoH (Hypervisor/Network Boundary).
4. **Bundled browser with disabled IPC sandbox** → Separate disposable micro-sandbox per risky tool (browser, PDF renderer, code exec) with zero ambient secrets (Sandbox Orchestration).

## 4. User Pre-Adoption Checklist (6 Questions)
1. Can staff technically access my VM data? (Policy-restricted today; Confidential VM pending.)
2. What are the real costs of "Free"? (Payment card required on file; unpublished exact cap ~100M tokens/wk.)
3. Where does checkout break? (Amazon, eBay, Kohl's restrict AI agents.)
4. Am I locked in? (No public API, Muse Spark only, US/UK/EU availability constraints.)
5. What local OS permissions does it ask for? (Android notifications & macOS screen/accessibility.)
6. Who catches silent task failures? (CAPTCHAs, 2FA, layout shifts require manual activity-log review.)

## 5. Side-by-Side Comparison Matrix
| Dimension | Meta Muse | xAI Grok Bot | Anthropic Claude Duet |
|---|---|---|---|
| **Surface** | iOS, Android, macOS, WhatsApp, Glasses, Charm | Desktop, iOS, X/Cursor workflows | Claude Web/Desktop (6,000+ connectors) |
| **Model** | Muse Spark (locked) | Grok 4.7 (locked) | Claude Opus 5.5 / Fable 5.2 (effort selector) |
| **VM / Runtime** | Dedicated Secure VM (`systemd-nspawn` + Chromium) | Shared persistent cloud OS (multi-bot swarm + shell) | Cloud workspace & browser VM (2–3 hr polling + triggers) |
| **Security** | `hatch-authd` surrogates + Sentinel eBPF (OS leak gap) | No inter-bot isolation; Auto Review / Ask-first rules | Credential isolation + Team/Enterprise SSO & audit logs |
| **Pricing** | $0 / $20 / $100 mo + merchant fees | $30 (Premium) / $100 (Super) / $200 (Ultra) X Sub | $20 (Pro) / $100 (Max) / $200 (Ultra) / $25–$125 Team |
| **Region/Admin** | US, UK, EU (18+); consumer-only | Broad; no memory export | 153 countries (no UK/EEA/CH); strongest admin controls |
