# TODO and decisions log

Do not delete entries. When something is resolved, check it off and record **agent name** and **date (ISO)**.

Format: `- [x] … — AgentName — YYYY-MM-DD` or `- [ ] …`

## Resolved (from founder input — Cursor Agent — 2026-04-14)

- [x] **v0 functional spine** — Watch PD films + user accounts + Stripe integrated (viewing may remain free initially) — Cursor Agent — 2026-04-14
- [x] **First platform** — Web only; responsive — Cursor Agent — 2026-04-14
- [x] **“Steam-like” priority** — Library ownership is core; developer/publisher portal aligned with vision; no workshop/community focus early — Cursor Agent — 2026-04-14
- [x] **Cold start strategy** — Bootstrap catalog with public-domain films; WikiFlix-class open sources as reference for breadth — Cursor Agent — 2026-04-14
- [x] **Post-PD ingestion intent** — Indie filmmakers with 100% rights upload; host on Bunny or Mux (cost-driven) — Cursor Agent — 2026-04-14
- [x] **v0 curation surface** — No lists product requirement for early milestones — Cursor Agent — 2026-04-14
- [x] **Payments posture** — Stripe present early even if catalog stays free — Cursor Agent — 2026-04-14
- [x] **Working product name** — “Good Programming” for now; subject to change — Cursor Agent — 2026-04-14
- [x] **EU / GDPR-style compliance** — Detailed work **deferred** until a deliberate pre-launch checkpoint (meaningful EU users and/or real money); not a v0 implementation focus — Cursor Agent — 2026-04-14
- [x] **Monolith** — Single deployable app for v0; no split services — Cursor Agent — 2026-04-14
- [x] **Application stack** — **Ruby on Rails** monolith; Hotwire default for UI (see `ARCHITECTURE.md`) — Cursor Agent — 2026-04-14
- [x] **Founder sentiment: EU paperwork** — EU sucks (LOL); real compliance work still hits the deferred checkpoint, not v0 vibes — Cursor Agent — 2026-04-14

## Open questions and tasks

- [x] **Choose application stack** (e.g. Ruby on Rails vs TypeScript/Next.js vs other) and record the decision in `ARCHITECTURE.md` with rationale and runbooks — **Rails monolith + Hotwire default** (see `ARCHITECTURE.md`) — Cursor Agent — 2026-04-14
- [ ] **Choose primary database** (likely PostgreSQL unless stack dictates otherwise).
- [ ] **Choose video host** among Bunny, Mux, Cloudflare Stream, etc., including rough cost model for PD streaming at low scale.
- [x] **Decide auth mechanism** — Google OAuth + email magic link; account-takeover / session threat model still TBD as code lands — Cursor Agent — 2026-04-14
- [ ] **Decide PD ingestion path** — metadata only vs re-hosting video; legal/process checklist for PD claims per title.
- [ ] **Model “library ownership” in data** — what objects exist (User, Title, License, Entitlement, PlaybackGrant) and how PD vs future paid titles differ.
- [ ] **Stripe shape** — one-off payments vs subscriptions vs customer portal; map to “free viewing now, paid later” without hacks.
- [ ] **DRM plan** — education milestone tied to host + client support; not blocking PD v0 but must block naive “we’ll figure it out in prod” for paid indie.
- [ ] **Regional pricing** — yes/no and how it interacts with Stripe + tax.
- [ ] **Compliance checkpoint** — before meaningful EU traffic and before money: GDPR-style basics, privacy policy, data retention, subprocessors (Stripe, email, video host); **timing** per resolved “EU / GDPR-style compliance” deferral above.
- [x] **Define first automated test target** once stack is chosen (e.g. “catalog query,” “signed URL minting stub,” “Stripe webhook handler”) to start strict TDD. — Home page request/response contract (`HomeControllerTest`) — Codex 5.3 — 2026-04-15
- [ ] **Verify WikiFlix upstream** — license, data fields, and whether we ingest from them or only mirror the same PD sources they use.
