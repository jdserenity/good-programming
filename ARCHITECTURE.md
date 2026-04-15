# Architecture and product map

Facts about what we are building, how subsystems relate, and what is still open. Open work and decision log: `TODO.md`.

## LLM_CONTEXT

Dense machine-oriented summary. Humans may skip.

```
PRODUCT: Good Programming (GoodPRO). Film streaming platform; “Steam-like” user LIBRARY; AAA+indie coexistence long-term; NOT community/workshop-first.
WHY: Alternative to fragmented/addictive streaming; trustworthy discovery; elevating titles; indie + AI-era films; curation/discovery vs engagement-max algorithms.
V0: PD films (bootstrap catalog; WikiFlix-class sources as reference) + accounts + Stripe in codebase (viewing may stay FREE). Web-only, responsive.
AUTH: Google OAuth + email magic link (both).
PAYMENTS: Stripe early; webhooks/idempotency first-class.
ARCHITECTURE_STYLE: MONOLITH (decided). No microservices for v0.
STACK: Ruby on Rails (decided for learning + fit). Default UI path: Hotwire (Turbo+Stimulus); server-rendered first. DB TBD; likely PostgreSQL. Video host TBD (Bunny|Mux|Cloudflare Stream).
NOT_V0: Curated “lists” product; regional pricing decided; full DRM story (post-PD); EU/GDPR deep compliance (deferred—see TODO).
PROCESS: TDD; tests required per AGENT.md; prefer integration for HTTP+DB+Stripe/OAuth boundaries.
FILES: AGENT=agent rules; ARCHITECTURE=this; TODO=decisions+log; README=why+pointer.
```

## Name

**Good Programming** (working; may change). Shorthand: **GoodPRO**.

## Intent

Web-first film platform: trustworthy discovery and playback, personal **library**, room for large and small titles as production tools evolve. Early milestones favor playback + accounts + commerce spine over feed-style product.

## v0 (minimum “real” product)

1. Watch **public-domain** titles (catalog bootstrapped from broad PD sources; WikiFlix-class projects as reference for coverage).
2. **Accounts** (persistent identity across sessions/devices).
3. **Stripe** wired in from early on; **viewing can stay free** until there is a paid offer.

**Ship target:** web only, **responsive**.

## Catalog / rights (phased)

- **Now:** PD catalog; ingestion details (metadata vs re-host, per-title checks) are implementation + legal process — tracked in `TODO.md`.
- **Next:** rights-holders with **100% owned rights** upload indie work; video likely **Bunny** or **Mux** (or comparable), chosen on cost and features — undecided.

**Commercial model:** not fixed for v0 beyond PD; post-PD direction under discussion (e.g. purchase-to-own + DRM). See `TODO.md`.

## Product shape (“Steam-like”)

- **In scope for vision:** **library** (titles the user has access to are represented as theirs on-platform).
- **Aligned later:** **publisher / rights-holder** tooling (portal), AAA and indie on same platform.
- **Out of scope early:** workshop / community mechanics.
- **Regional pricing:** undecided (some storefronts vary price by region; we have no position yet).

## Curation

No separate **lists** product requirement for early milestones; browsing/search/grid UI is still in scope.

## Video and DRM

**Host:** TBD among Bunny, Mux, Cloudflare Stream, etc. (`TODO.md`).

**DRM:** not a hard gate for PD bootstrap; becomes a real constraint once paid third-party indie and PTO-style models land. Dependencies tracked in `TODO.md`.

## Auth

**Google OAuth** and **email magic link** (both). Threat model and session details evolve in code + `TODO.md` as needed.

## Payments

**Stripe** early; webhooks and idempotent handling treated as first-class from the start.

## Stack

**Decided:** **Ruby on Rails**, **monolith**, founder learning Ruby. **Default UI stack:** **Hotwire** (Turbo + Stimulus): Ruby renders HTML on the server; small JavaScript for interactivity—**not** a separate TypeScript SPA by default. Add TypeScript only if a specific UI justifies it (optional later).

**Still to pin when code exists:** Ruby/Rails version, PostgreSQL (likely), job runner (if any), `bin/rails test` + CI, deploy target.

## System map (intent; pre-implementation detail)

```mermaid
flowchart LR
  subgraph client [Web client]
    UI[UI]
    Player[Player]
  end
  subgraph app [App]
    API[HTTP / pages]
    Cat[Catalog + entitlements]
    Acct[Accounts]
    Pay[Stripe]
  end
  subgraph ext [External]
    Stripe[Stripe]
    Video[Video host TBD]
    Mail[Email TBD]
  end
  UI --> API
  Player --> Video
  API --> Cat
  API --> Acct
  API --> Pay
  Pay --> Stripe
  API --> Mail
  Cat --> Video
```

Refine edges (e.g. signed playback URLs, entitlement objects) once code and host exist.
