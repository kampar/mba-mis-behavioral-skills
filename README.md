# Consulting Skills for MBA & MIS Practitioners

Six agent skills that make a consultant's work survive scrutiny and land with the person who signs. Written to run unchanged in **Claude Code, Codex CLI, Google Antigravity, and Hermes** — same folders, same `SKILL.md` format, no forks.

Most agent skill collections teach the model frameworks it already knows. These do three things a base model does not do on its own:

1. **Sequence the work.** A router decides which lens this engagement actually needs, in what order, with an artifact per stage.
2. **Refuse to fabricate.** Every number is labelled *Verified* or *Assumed*. Where a base rate does not exist, the skill says "unavailable — obtain X", instead of inventing a benchmark.
3. **Fire on how you actually talk.** Descriptions are written in a consultant's vocabulary ("the team is resisting", "the numbers feel too good"), not in book titles. Describe the problem and the right lens loads.

**Version 2.0.0** — the six skills were renamed from book titles to deliverables. See [CHANGELOG.md](CHANGELOG.md) and [TODO.md](TODO.md) for what is deliberately not here yet.

---

## Install

```sh
git clone https://github.com/kampar/mba-mis-behavioral-skills.git
cd mba-mis-behavioral-skills
./install.sh                 # Claude, Hermes, Antigravity global, and this folder as a project
```

Symlinks by default, so `git pull` updates every runtime at once. Options:

```sh
./install.sh --claude --hermes          # only these runtimes
./install.sh --workspace ~/client-x     # project scope -> ~/client-x/.agents/skills
./install.sh --copy                     # copy instead of symlink (containers, remote runtimes)
./install.sh --uninstall
./install.sh --dry-run                  # print what would happen
```

Where things land — this is the whole cross-runtime story, checked against each vendor's docs:

| Runtime | Location | How it finds them |
|---|---|---|
| Claude Code | `~/.claude/skills/` (or `<project>/.claude/skills/`) | scans skill folders at session start |
| Codex CLI | `<repo>/.agents/skills/` | walks up from cwd to the repo root |
| Antigravity | `~/.gemini/config/skills/` (global), `<project>/.agents/skills/` (workspace) | scans one level into `skills/` |
| Hermes | `$HERMES_HOME/skills/` (default `~/.hermes/skills/`) | indexes name + description every turn |

**Claude.ai web / desktop:** zip a single skill folder so `SKILL.md` sits at the archive root, then Settings → Capabilities → Skills → Upload.

Requirements for anything added to this repo — these are the cross-runtime limits, not ours:

- `name`: ≤64 chars, lowercase letters, digits, hyphens. Never the words `claude` or `anthropic`.
- `description`: ≤1,024 chars, third person. **Put the trigger phrase in the first 60 characters** — Hermes shows roughly that much in its index.
- `SKILL.md` body: under 500 lines and under 24 KB. Antigravity truncates preloaded bodies at 24 KB and caps each on-demand read at 800 lines / 45 KiB.
- Folder must sit directly in `skills/` — deeper nesting is silently skipped.
- No runtime-specific features (no `allowed-tools` dependence, no Node). Plain `python3` stdlib if you ever add scripts.

---

## How to call it

You do not need to name a skill. Describe the problem and description matching picks the lens.

```
"Rolling out AI-assisted ticketing to 120 analysts, senior engineers are pushing back, CEO wants it live next quarter."
```

If you want to be explicit, every runtime has a way:

| Runtime | Explicit invocation |
|---|---|
| Antigravity | type `/` then the skill name, e.g. `/stakeholder-threat-map` |
| Claude Code | name it in the prompt: "use the stakeholder-threat-map skill" |
| Codex CLI | `/skills` to list, `$` to complete a name (confirm syntax for your version) |
| Hermes | name it in the prompt; the skill is loaded on demand |

Skill names, and the sentence that should make each one fire:

| Skill | Fires when you say |
|---|---|
| `running-a-consulting-engagement` | "where do I start", "the project is drifting", "should I take this to the board" |
| `executive-deliverable-format` | "make this board-ready", "the message is buried", "it's 30 pages" |
| `premortem-and-business-case-audit` | "the numbers feel too good", "is this timeline realistic", "what could kill this" |
| `stakeholder-threat-map` | "who will block this", "the team is resisting", "they keep sandbagging it" |
| `pitch-teardown` | "why isn't this landing", "review my deck", "make this proposal persuasive" |
| `difficult-conversation-script` | "how do I tell them", "performance issue", "negotiation on Thursday" |

---

## The engagement pipeline

Stages are gated, not calendared. Each one emits a handoff block (decision, ask, evidence with source labels, confidence, what would change the verdict). No block, no progression.

```mermaid
flowchart TD
    START(["Engagement lands"]):::trigger
    START -->|"decision or ask is unclear"| S0
    START -->|"already clear"| S1
    S0["Stage 0 - Intake<br/>SCQA pass<br/>out: one-sentence decision and ask"]:::skill
    S0 --> S1["Stage 1 - Frame<br/>MECE issue tree, 3-5 workstreams"]:::stage
    S1 --> S2["Stage 2 - Evidence<br/>claim ledger, every number labelled"]:::stage
    S2 -->|"any number carries the decision"| S3["Stage 3 - Stress-test<br/>premortem, bias matrix, dated gates"]:::skill
    S2 -->|"no material numbers"| S4
    S3 -.->|"base rate or bias found: recalibrate"| S2
    S3 -->|"anyone able to say no"| S4["Stage 4 - Stakeholders<br/>SCARF scores, conversion sequence"]:::skill
    S3 -->|"no one can block it"| S5
    S4 --> S5["Stage 5 - Persuade<br/>ask hierarchy, lever audit, rewrite"]:::skill
    S5 -->|"face to face"| S6["Stage 6 - Converse<br/>STATE script, agreement, follow-up"]:::skill
    S5 -->|"written only"| S7
    S6 --> S7["Stage 7 - Deliver<br/>board deck or one-page memo"]:::skill
    S7 -.->|"90-second test fails: rewrite"| S7
    S7 --> DONE(["Decision made, with an owner and a date"]):::done

    classDef stage fill:#1f2937,stroke:#4b5563,color:#e5e7eb
    classDef skill fill:#312e81,stroke:#6366f1,color:#e0e7ff
    classDef gate fill:#3f2d1a,stroke:#d97706,color:#fde68a
    classDef trigger fill:#0f172a,stroke:#334155,color:#cbd5e1
    classDef done fill:#052e16,stroke:#16a34a,color:#bbf7d0
```

Edge labels are the gates: a stage is skipped only when its condition is stated out loud. Each stage's full artifact and handoff block live in the skill itself. Under 48 hours, run stage 0, stage 3, and stage 7 only — and say what you skipped.

## Which lens, when

```mermaid
flowchart LR
    subgraph SAY["What you are hearing"]
        Q1["'Where do we even start?'"]
        Q2["'The numbers feel too good'"]
        Q3["'Who is going to block this?'"]
        Q4["'Why isn't the deck landing?'"]
        Q5["'How do I tell them?'"]
        Q6["'Make this board-ready'"]
    end
    subgraph LOAD["Skill that loads"]
        K1["running-a-consulting-engagement"]
        K2["premortem-and-business-case-audit"]
        K3["stakeholder-threat-map"]
        K4["pitch-teardown"]
        K5["difficult-conversation-script"]
        K6["executive-deliverable-format"]
    end
    Q1 --> K1
    Q2 --> K2
    Q3 --> K3
    Q4 --> K4
    Q5 --> K5
    Q6 --> K6
    K1 --> ALL(["then the pipeline above"]):::done
    classDef done fill:#052e16,stroke:#16a34a,color:#bbf7d0
```

## Composition with strategy and finance skill sets

This repo is the **human-execution layer**. It does not include issue-tree libraries, DCF models, or market-sizing frameworks — and it deliberately does not vendor anyone else's. You install those separately and both sets coexist, because the interface is the handoff contract, not merged code.

```mermaid
flowchart TB
    subgraph L1["Layer 1 - Framing: install separately"]
        X1["issue-tree and hypothesis skill sets"]
        X2["industry and strategy libraries"]
    end
    subgraph L2["Layer 2 - Quant: install separately"]
        Y1["finance, DCF, ROI, market sizing"]
        Y2["data, SQL, analyst skills"]
    end
    subgraph L3["This repo - Human execution"]
        Z0["running-a-consulting-engagement - router"]
        Z1["premortem-and-business-case-audit"]
        Z2["stakeholder-threat-map"]
        Z3["pitch-teardown"]
        Z4["difficult-conversation-script"]
        Z5["executive-deliverable-format"]
    end
    L1 --> Z0
    L2 --> Z0
    Z0 --> Z1
    Z0 --> Z2
    Z0 --> Z3
    Z0 --> Z4
    Z0 --> Z5
    Z3 --> OUT["Board-ready deliverable<br/>with named owner and dates"]:::done
    Z5 --> OUT
    classDef done fill:#052e16,stroke:#16a34a,color:#bbf7d0
```

Wiring it up without syncing anything: in your project's `AGENTS.md` (Codex, Antigravity) or `CLAUDE.md`, add three lines naming the layers.

```markdown
## Consulting stack
- Framing: <your issue-tree skill set> — use at stage 1
- Quant: <your finance skill set> — use at stage 2
- Human execution: consulting-skills — router at stage 0, specialists as named in stages 3-6
```

If a layer is missing, the router still runs; it just does that stage inline. Nothing breaks, and nothing needs to be vendored, pinned, or synced.

---

## Ten worked cases

Each case shows the sentence a consultant actually types, what loads, and what comes back. Figures in the outputs are synthetic and illustrative — the skills are written to refuse invented benchmarks, and the examples are labelled the same way.

### 1. ERP rollout slipping at a mid-size manufacturer (MIS)

> **You type:** "The S/4HANA rollout is 5 months late, the system integrator blames our data quality, our CFO wants a revised date and number. Steering committee Thursday."

**Loads:** `running-a-consulting-engagement` → `premortem-and-business-case-audit` → `stakeholder-threat-map`

**You get:** a stage plan with three artifacts. From the audit: a claim ledger separating what the integrator committed from what your own team committed; the reference-class question asked as *"what is your own schedule variance across the last three capital projects"* rather than a made-up industry statistic; three failure modes split across execution (data migration), market (reframed as incentive, since there is no market actor) and organisational (the plant controlling master data has no reason to hurry). From the threat map: the master-data owner is a procedural obstructionist with high actual power, and was never on the steering deck.

**What changes:** you walk in with a revised date as a range tied to your own history, and a name attached to the critical path — instead of a new estimate from the party being measured.

### 2. AI copilot pilot with suspicious productivity numbers (MIS / data)

> **You type:** "Our AI coding assistant pilot reports a 34% productivity gain. The CTO wants to roll it out to 400 engineers. I think the numbers are cooked."

**Loads:** `premortem-and-business-case-audit`

**You get:** the ledger flags the 34% as *Contested* — self-reported task time, volunteers, a pilot population that opted in. Outside view requested from your own data (two prior tool rollouts, measured the same way) plus a control design you can propose. Bias matrix quantifies volunteer selection, novelty effect, and the missing measure: review time returned to code reviewers. Gates: measure review-cycle time before scaling; kill criterion at a stated threshold.

**What changes:** the conversation moves from "is 34% real" to "here are the three measurements that would make 34% believable", which the CTO can act on.

### 3. M&A diligence on a regional logistics firm (MBA finance)

> **You type:** "We're bidding on a €45M logistics acquisition. The synergy case says €6M of cost synergy. Stress-test this before it goes to IC."

**Loads:** `premortem-and-business-case-audit` → `executive-deliverable-format`

**You get:** every synergy line gets an owner column, and the lines without an accountable person inside the acquired entity are flagged as revenue synergy in disguise. The pre-mortem's organisational branch names the failure that kills logistics deals: the depot managers whose routes are being consolidated are the people whose cooperation the synergy model assumes. The verdict template forces *proceed with conditions* to carry three dated gates instead of adjectives.

**What changes:** the IC memo leads with the condition that decides the deal, not with the €6M headline.

### 4. Plant consolidation cost programme (operations)

> **You type:** "We need to take €12M out by closing warehouse 3. The site director is against it and has started copying his MP. What's the plan?"

**Loads:** `stakeholder-threat-map` → `difficult-conversation-script`

**You get:** a decision-rights inventory showing the site director cannot sign but controls the capacity data the business case depends on. SCARF scores: Status 5 (his site becomes the example of failure), Relatedness 5 (his team disperses), Fairness 4 (one site absorbs the whole target). Archetype: sunk-cost defender, with legitimate standing. Moves that are concrete — he owns the transition design and the redeployment promise; the fairness test is published as a rule applied to all sites. Then a script for the conversation, including the escalation line to say once.

**What changes:** the plan is addressed to the person rather than the org chart, and the fairness objection becomes a designed rule instead of a leak.

### 5. Warehouse automation capex to the board (finance)

> **You type:** "€4.2M automation, 18 months, 2.6-year payback, 30% labour productivity. Board votes Friday. Make this board-ready."

**Loads:** `premortem-and-business-case-audit` → `executive-deliverable-format`

**You get:** one page: recommendation, ask, headline number labelled. Three proof pages with action titles ("Payback holds at 3.4–4.1 years even under a 35% schedule overrun — still inside policy"). A risk page with mechanisms and tripwire dates, not a heat map. An ask page naming the decision and what happens after no.

**What changes:** the board is asked to approve a decision with a stated range and a kill criterion, which is what makes approval possible at all.

### 6. Series B deck that isn't landing (founder)

> **You type:** "Eight investor meetings, no second meetings. Why isn't it landing?"

**Loads:** `pitch-teardown`

**You get:** a decision audit first — the deck is written for "a VC" while the actual buyer is a specific partner with a stated thesis. Ask hierarchy rebuilt: one ask (a term-sheet conversation, not "explore"), three proofs in *their* comparables, one risk reversal (the milestone that de-risks the next round). Lever audit marks two faked proofs and cuts them. Delete list: 41% of the we-language, eleven adjectives. Rewrite of the first slide and the subject line, plus the repetition sentence you want the partner to say to their committee.

**What changes:** the next meeting has a stated reason to exist.

### 7. Vendor selection anchored on the incumbent's quote (procurement / MIS)

> **You type:** "Two ERP vendors, one quoted €2.1M, the other €2.7M. Everyone's comparing everything to the €2.1M. Is that sane?"

**Loads:** `premortem-and-business-case-audit`

**You get:** anchoring named, with the mechanism (the first quote set the mental range, and every feature is now priced against it). The claim ledger forces the comparison onto total cost of ownership: implementation, integration, licences at year 3, exit cost. Corrective action is concrete — re-derive from a requirements-based bottom-up estimate, score both vendors blind to price, then reveal.

**What changes:** the decision separates "which system" from "which number came first".

### 8. Data platform migration stalled — CTO and CFO at war (MIS politics)

> **You type:** "Our data platform migration has been 'in progress' for 14 months. CTO wants more engineers, CFO wants it killed. I'm the PM and stuck in the middle."

**Loads:** `running-a-consulting-engagement` → `stakeholder-threat-map` → `difficult-conversation-script`

**You get:** the router refuses to pick a side and produces the decision statement that is missing: what the platform is *for*, and who decides whether it continues. The threat map scores both sponsors — the CFO's Fairness threat (sunk cost with no visible output) and the CTO's Status threat (killing it reads as failure). The move is not a better status report: it is a bounded six-week deliverable that produces a visible output the CFO can defend, plus a named kill criterion the CTO agrees to in advance.

**What changes:** the standoff becomes a decision with a date instead of a status meeting that recurs monthly.

### 9. Promotion and salary negotiation (MBA / behavioral)

> **You type:** "I'm asking for a promotion to senior consultant on Thursday. My sponsor is supportive but non-committal. Help me prepare."

**Loads:** `difficult-conversation-script` → `pitch-teardown` for the written ask

**You get:** the crucial test scored, start-with-heart written out including the conflict (you want the title and you want to keep the sponsor comfortable). Facts vs story: the two engagements you led, the revenue you brought, dated. Safety forecast: the sponsor's likely silence is "let me look at the band", so the script converts it into a dated commitment or a stated gap. Escalation branch written but marked *say once*. Follow-up note within the hour.

**What changes:** you leave with a decision date or a written gap list, instead of a warm maybe.

### 10. Case competition or capstone in 24 hours (MBA)

> **You type:** "Case competition, 24 hours, data pack, 10-slide deck. Four of us and we disagree on the answer."

**Loads:** `running-a-consulting-engagement` (compression mode) → `premortem-and-business-case-audit` (light) → `executive-deliverable-format`

**You get:** the compressed three-stage plan, stated explicitly. Stage 0 forces the one-sentence decision and the ask, which resolves most of the disagreement because the team was arguing about analysis before agreeing on the question. The audit contributes three failure modes and three gates in 20 minutes. The format skill produces action titles and the 90-second spoken version the presenter rehearses.

**What changes:** judges hear a recommendation in the first 15 seconds, and the team stops re-litigating the model at hour 18.

---

## Skill reference

| Skill | What it produces | Template |
|---|---|---|
| `running-a-consulting-engagement` | stage plan, handoff blocks, archetype-specific sequences | `references/engagement-archetypes.md` |
| `executive-deliverable-format` | board deck, memo, exec summary, action titles | `templates/board-deck-outline.md` |
| `premortem-and-business-case-audit` | claim ledger, outside view, pre-mortem, bias matrix, dated gates, verdict | `templates/premortem-audit.md` |
| `stakeholder-threat-map` | decision-rights inventory, SCARF scores, archetypes, conversion sequence, dated plan | `templates/scarf-stakeholder-map.md` |
| `pitch-teardown` | decision audit, ask hierarchy, lever audit, rewrite, repetition line | `templates/pitch-teardown.md` |
| `difficult-conversation-script` | crucial test, facts vs story, safety forecast, STATE script, agreement, follow-up | `templates/conversation-script.md` |

## Design rules these skills follow

- **Deliverables, not books.** Skills are named for what a consultant hands over. The source authors (Rock, Kahneman, Cialdini, Patterson et al.) appear inside the bodies as provenance for the frameworks, never as the trigger. See [PROVENANCE.md](PROVENANCE.md).
- **No invented numbers.** Every skill carries a hard rule against fabricating benchmarks, base rates, testimonials, or urgency. "Unavailable — obtain X from Y" is an acceptable output; a plausible fake is not.
- **Banned generic advice.** "Communicate more", "build a coalition", "get executive sponsorship", "create urgency" are explicitly disallowed as mitigations — they are the phrases that fill change-management decks with nothing.
- **Named owners and dates.** Every plan, gate, and agreement carries a person and a date, or it is not a plan.
- **Trigger discipline.** `evals/triggers.md` holds should-fire and should-not-fire prompts. Run it before every release; a skill that never fires in real use gets its description rewritten or gets deleted.
- **One page beats five.** Outputs are sized to be used, not admired.

## Repository layout

```text
.
├── install.sh                  cross-runtime installer
├── evals/triggers.md           trigger tests and release gate
├── skills/
│   ├── running-a-consulting-engagement/{SKILL.md,references/}
│   ├── executive-deliverable-format/{SKILL.md,templates/}
│   ├── premortem-and-business-case-audit/{SKILL.md,templates/}
│   ├── stakeholder-threat-map/{SKILL.md,templates/}
│   ├── pitch-teardown/{SKILL.md,templates/}
│   └── difficult-conversation-script/{SKILL.md,templates/}
├── .claude-plugin/             Claude Code plugin + marketplace manifests
├── CHANGELOG.md  PROVENANCE.md  TODO.md
└── README.md
```

## Not included, on purpose

Issue-tree and MECE libraries, DCF and valuation models, market-sizing frameworks, SWOT/Porter templates, and multi-agent orchestration. Those are commodity and well served elsewhere; this repo is the layer that decides whether a recommendation survives contact with people. See [TODO.md](TODO.md) for what is planned or blocked on your input.

## License

MIT for this repository's text and templates. Frameworks referenced belong to their authors; no third-party skill text is vendored here. See [PROVENANCE.md](PROVENANCE.md).
