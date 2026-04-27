# Architecture and product map

Confirmed product and system decisions only. Open work and undecided items live in `TODO.md`.

## LLM_CONTEXT

Dense machine-oriented summary. Humans may skip.

```
PRODUCT: Good Programming (GoodPRO). Film streaming platform; “Steam-like” user library; no workshop/community-first focus.
WHY: Alternative to fragmented/addictive streaming with trustworthy discovery and playback.
V0: Public-domain films + accounts + Stripe integrated in codebase; viewing can stay free initially.
PLATFORM: Web only, responsive.
AUTH: Google OAuth + email magic link.
PAYMENTS: Stripe early; webhooks/idempotency first-class.
ARCHITECTURE_STYLE: Rails monolith for v0.
STACK: Ruby on Rails with Hotwire default (Turbo + Stimulus), server-rendered first.
RUNTIME: Ruby 4.0.2 via rbenv; Rails 8.1.3.
PROCESS: TDD; tests required per AGENT.md.
```

## Name

**Good Programming**. Shorthand: **GoodPRO**.

## Intent

Web-first film platform with trustworthy discovery and playback, plus a user library model as a core product shape.

## v0 (minimum real product)

1. Watch public-domain films.
2. Accounts for persistent identity.
3. Stripe integrated early, even if viewing remains free.

Ship target: web only, responsive.

## Product shape

- Library ownership is core.
- Publisher/rights-holder tooling aligns with long-term vision.
- Workshop/community mechanics are out of scope early.
- No separate lists product requirement for early milestones.

## Auth and payments

- Auth methods: Google OAuth and email magic link.
- Stripe is integrated early with webhook and idempotency handling treated as first-class.

## Stack

- Rails monolith.
- Hotwire default UI path (Turbo + Stimulus), server-rendered first.
- Runtime pinned in repo bootstrap: Ruby 4.0.2 and Rails 8.1.3.

## System map (intent)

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
    Pay[Payments]
  end
  subgraph ext [External integrations]
    Stripe[Stripe]
  end
  UI --> API
  Player --> API
  API --> Cat
  API --> Acct
  API --> Pay
  Pay --> Stripe
```
