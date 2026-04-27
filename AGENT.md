## Workflow Rules

- When the user states product scope, business rules, stack preferences, or other durable facts in conversation, **write them to the right doc immediately**: product and system intent go in `ARCHITECTURE.md`; unresolved work and decisions go in `TODO.md` (resolved items checked with agent name and date). **Do not** park product specification in `AGENT.md`.
- `ARCHITECTURE.md` must contain only confirmed facts/decisions. Do not write TBDs, open questions, or speculative options there; put all undecided items in `TODO.md` only.
- NEVER EVER GREP THE ENTIRE CODEBASE IF LOOKING AT ARCHITECTURE.md WOULD SUFFICE. YOU WASTE MY FUCKING TOKENS LIKE YOU DON'T KNOW THEY COST MONEY. I DON'T EVER WANT TO SEE THAT AGAIN UNLESS *ABSOLUTELY* NECESSARY.
- Do not use Homebrew for installs or environment setup unless the user explicitly asks for Homebrew.
- Tests are required for every implemented behavior.
- Prefer Test Driven Development when adding or changing functionality.
- Favor simple, inspectable technology choices over unnecessary complexity.

## Definition of done (keep this short)

A change is **done** only when:

1. It does what we agreed it should do.
2. **Automated tests** cover that behavior (new tests for new behavior; changed tests when behavior changes). Say **which test file(s) or command** proves it so anyone can rerun the same check.
3. If facts changed for the product or system, **`ARCHITECTURE.md` / `TODO.md`** are updated (minimal deltas; no padding).

**How to pick test type (project default):**

- **Unit:** small pieces of logic with **no** real database or network.
- **Integration:** behavior that really depends on **HTTP + DB**, or **webhooks / OAuth / Stripe** — exercise real boundaries with test keys, stubs, or recorded fixtures as appropriate.
- **Browser (e2e):** only for **stable** end-to-end flows; avoid writing a dozen e2e tests while screens are still moving daily.

## Communication with the maintainer

The maintainer is **still leveling up** as an engineer. In chat, explain tradeoffs in **plain language** and **concrete examples** (what lives in one repo vs many, what breaks when, what they run locally). **Do not** assume expert jargon is understood. **Do not** move long explainers into `ARCHITECTURE.md`; that file stays factual and project-specific.

## Documentation Rules

- `README.md` should stay lean.
- Put project structure, system maps, product specification, tech stack, and design reasoning in `ARCHITECTURE.md`.
- **`ARCHITECTURE.md` is not a textbook.** Do not add glossaries, generic CS or industry tutorials, “plain language” explainers of standard terms, or second-person coaching (“you asked…”). If the user needs a concept explained, **answer in chat** unless they explicitly ask for that explanation to live in the repo.
- **Minimal doc deltas:** when updating docs from conversation, add **only** facts and decisions that belong in-repo. Do not dump full Q&A transcripts or speculative padding into `ARCHITECTURE.md` / `TODO.md`.
- Keep `AGENT.md` focused on promoting desired agent behavior and staying away from undesired agent behaviour. Anything product architecture does not belong here.
- Update `TODO.md` whenever you encounter an unresolved decision, open question, or planned task.
- Do not delete items from `TODO.md`. When an item in `TODO.md` is resolved, check it off and include the agent name and timestamp.
- Update `AGENT.md` whenever the user specifies a repeated agent behavior that should persist.
- Keep documentation factual and current.
- Separate confirmed decisions from open questions clearly.