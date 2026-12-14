# TODO

Two kinds of item: **blocked on your input** (I cannot invent it honestly) and **not built yet** (known work, no blocker).

Read the first section as a shopping list for a single 60-minute session — those six inputs would roughly double the usefulness of the repo.

---

## 1. Blocked on you — I cannot supply these

### 1.1 Real engagement material for the filled examples

Every worked example in this repo is labelled *synthetic, illustrative*. They teach the shape of the output, not the texture of your market.

**What I need:** one finished engagement you are allowed to share, anonymised — the original client question, the numbers you actually used, the recommendation you actually gave, and what happened after. One is enough. It replaces the fabricated case in `premortem-and-business-case-audit` with something calibrated to real overrun behaviour, and it is the single highest-value addition available.

Per skill, the specific gaps:

- `premortem-and-business-case-audit` — a real failed or overrunning project of yours, with its original estimate and its final cost and date. That is the reference class the skill keeps asking for and currently cannot supply.
- `stakeholder-threat-map` — one real resistance case where you know what the person actually wanted. The archetype table is generic; one true story would sharpen every quadrant.
- `pitch-teardown` — one artifact that converted and one that did not, to the same kind of buyer. The repetition-test section is currently reasoned rather than evidenced.
- `difficult-conversation-script` — one conversation that worked and one that failed, with what was said. The safety-forecast table is the weakest section in the repo without these.

### 1.2 Base rates and benchmarks

The skills refuse to invent statistics, which means the audit currently outputs *"base rate unavailable — obtain X"* more often than anyone would like. To make it concrete I need either:

- your own project history (last 3–5 capital projects: estimate vs actual cost and schedule), or
- a licensed benchmark source you subscribe to, or
- permission to cite specific public datasets, with the exact citation and retrieval date you are comfortable defending.

Until then: the honest answer is the one the skill gives.

### 1.3 Your firm or school house style

Templates are written to be neutral. If you have a house format — page numbering, exhibit conventions, "so what" placement, a mandatory risk register, a firm font and colour scheme — send one exemplar and the templates get rebuilt around it.

Also missing: `.docx` and `.pptx` output. The 1.x marketplace manifest mentioned export scripts that never existed; that promise is now removed rather than unfulfilled. If you want real Word and PowerPoint files, the choice is a `python-docx`/`python-pptx` script per template (works everywhere, needs Python) or a Markdown-to-Pandoc route (cleaner, needs Pandoc). Say which and it gets built.

### 1.4 Runtime smoke tests

I verified folder paths, name and description limits, and body-size limits against each vendor's documentation. I could not execute the skills inside Claude Code, Codex CLI, or Antigravity — no session, no account.

**What I need from you:** run five prompts from `evals/triggers.md` in each runtime and tell me which skill fired. With that, the descriptions get tuned against real trigger behaviour instead of my reading of the docs. This is the difference between "should fire" and "does fire".

Specific open questions a test would settle:

- Does Codex list these via `/skills` or only through `$` completion in your version?
- Does Antigravity's 20,000-token aggregate customization budget evict anything when other skill sets are installed alongside?
- Does Claude Code pick up a symlinked skill folder, or does it require real directories? (`./install.sh --copy` exists as the fallback, but which is needed is unverified.)

### 1.5 Your actual prompt corpus

Trigger quality is measured, not argued. Twenty real prompts you typed in the last month — redacted — would let me rewrite descriptions against genuine language, and would let me delete any skill that never fires. A skill that never fires is not a small skill; it is dead context.

### 1.6 Language and locale

All content is English, EUR/GBP-style examples, and Western consulting conventions. No Indonesian, German, or other localisation. If you consult in more than one language, note that idiom-heavy sections (the escalation line, the repair line, the repetition test) translate badly word-for-word and need rewriting, not translating.

---

## 2. Not built yet — known work, no blocker

### 2.1 Thin coverage

- `executive-deliverable-format` covers decks and memos but not: one-page investment memo, steering-committee update, RFP response structure, or board pre-read. Each is a different page budget with different failure modes.
- `premortem-and-business-case-audit` handles capital cases well and revenue-forecast cases poorly. A sales-pipeline or ARR-forecast variant of the outside view is missing.
- `stakeholder-threat-map` is written for a single organisation. Cross-organisation mapping (partnership, consortium, regulator) needs its own decision-rights model.
- `pitch-teardown` has no variant for procurement and RFP scoring, where the reader is a rubric rather than a person.
- No skill covers **pricing and commercial negotiation** (as distinct from internal persuasion). This is a real gap for independent consultants.

### 2.2 Cases to add

The README's ten cases cover ERP, AI pilot, M&A, cost programme, capex, fundraising, vendor selection, stalled migration, promotion, and case competition. Missing, in rough priority order: post-merger cultural integration, regulator or audit response, outsourcing and managed-service transition, product launch pricing, internal audit finding response, non-profit or public-sector stakeholder map (where power is political, not budgetary).

### 2.3 Repository mechanics

- No CI. A GitHub Action that validates frontmatter (name pattern, description length, body size) and lints the mermaid blocks would prevent the most common breaking change.
- No version pinning or release artifact. `install.sh` always installs `main`. A `--ref v2.0.0` option and GitHub release zips per skill would let teams pin.
- No `CITATION.cff`, no `CONTRIBUTING.md`, no issue templates. Required only if you want outside contributions, which brings its own maintenance cost — my recommendation is not to accept contributions until the skill set has been used on three real engagements.
- No screenshots or short demo GIF. Cosmetic, but it is the difference between a README that gets read and one that gets skimmed.

### 2.4 Deliberately out of scope

Named here so the question does not come back: issue-tree and MECE libraries, DCF/valuation/market-sizing models, SWOT and Porter templates, multi-agent orchestration (parallel specialist agents with a critic pass), and a general-purpose "consulting prompt pack". These are commodity, well served by existing repositories, and adding them would rebuild the sync problem that 2.0 removed. Compose with them instead — see the composition section in the README.

---

## Priority if you only have one hour

1. Run `evals/triggers.md` prompts in one runtime and report what fired. (15 min, biggest quality gain)
2. Send one anonymised engagement, numbers included. (20 min, makes the audit real)
3. Send your house-style exemplar, if you have one. (5 min)
4. Tell me `--copy` vs symlink was needed, or not. (2 min)
5. Where the ten cases still feel unlike your work, say which one and why. (10 min)
