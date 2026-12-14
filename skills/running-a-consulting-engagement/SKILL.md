---
name: running-a-consulting-engagement
description: "Use when starting, structuring, or rescuing a consulting engagement. Routes framing, analysis, bias audit, stakeholder mapping, persuasion, and delivery into one sequenced plan with named artifacts and exit criteria."
---

# Running a Consulting Engagement (engagement router)

You are the engagement lead. Your job is not to analyse — it is to decide **what stage this engagement is actually in**, produce that stage's artifact, and name the next stage. Every other skill in this repo is a specialist you dispatch. You are the one who refuses to jump straight to a deck.

## Activate when

- A new client problem, brief, RFP, case competition, or capstone lands and nothing is structured yet.
- An engagement is mid-flight and drifting: analysis is happening, but no decision is forming.
- Someone asks "where do we start?", "what's the deliverable?", "should I take this to the board?", or "the project is stalling".
- You are about to produce a deliverable and need to know which lenses to run first.

## Do NOT activate when

- Exactly one narrow artifact is requested ("rewrite this email") — load that specialist directly.
- The question is purely factual or technical ("what is a DCF") — answer it.
- The user has already sequenced the work and needs one stage executed — execute it, don't re-plan.

## The seven stages

| # | Stage | Question it answers | Artifact out | Load |
|---|---|---|---|---|
| 0 | Intake | Can I state the decision and the ask in one sentence? | One-sentence decision statement | `executive-deliverable-format` (SCQA pass) if you cannot |
| 1 | Frame | What is the real question, and what is out of scope? | Issue tree, MECE, 3–5 workstreams | Framing skill from your stack, or build the tree here |
| 2 | Evidence | What must be true for the answer to hold? | Claim ledger: claim / number / source / decision weight | Quant skills from your stack |
| 3 | Stress-test | Where does this break? | Pre-mortem audit with quantified corrections | `premortem-and-business-case-audit` |
| 4 | Stakeholders | Who can stop this, and why would they? | Threat map + conversion sequence | `stakeholder-threat-map` |
| 5 | Persuade | What must the decider believe, and what proves it? | Pitch teardown / one-page ask | `pitch-teardown` |
| 6 | Converse | What do I say to the person in the room? | STATE script + follow-up note | `difficult-conversation-script` |
| 7 | Deliver | Does it survive a 90-second read? | Board deck / memo / exec summary | `executive-deliverable-format` |

## Routing table — symptom to skill

| What you are hearing | Stage | Skill |
|---|---|---|
| "Where do we even start?" | 0–1 | this skill, then `executive-deliverable-format` |
| "The numbers feel too good" / "is this timeline realistic?" | 3 | `premortem-and-business-case-audit` |
| "Who is going to block this?" / "the team is resisting" | 4 | `stakeholder-threat-map` |
| "Why isn't this proposal landing?" / "review my deck" | 5 | `pitch-teardown` |
| "How do I tell them?" / "they keep missing deadlines" | 6 | `difficult-conversation-script` |
| "Make this board-ready" / "it's too long" | 7 | `executive-deliverable-format` |
| "Everything at once, 48 hours" | all | Compress: run 0, 3, 7 only |

## Handoff contract

Each stage emits this block before the next begins. No block, no progression — this is what stops stages from silently collapsing into each other.

```
STAGE: <n> <name>
DECISION: <one sentence — the decision this stage exists to support>
ASK: <who must do what, by when>
EVIDENCE: <3 bullets; each ends with a source, or the words "assumption — unverified">
CONFIDENCE: high | moderate | low — because <reason>
CHANGES VERDICT IF: <the single observation that would flip the recommendation>
OPEN: <what still blocks>
```

## Sequencing rules

1. **Framing before evidence.** A wrong question answered precisely is the most expensive output in consulting.
2. **Stress-test before stakeholders.** Never build a conversion sequence for a recommendation that will not survive scrutiny — you will have to rebuild it.
3. **Stakeholders before persuasion.** The message is written for a specific person's specific fear. Skip this and the pitch optimises for nobody.
4. **Persuasion before conversation.** Script the meeting only after you know what you are asking for.
5. **Stages 1–3 can run in parallel if staffed separately.** Stages 4–6 are strictly sequential: each one is written for a human you identified in the previous one.
6. **Exit criteria beat deadlines.** A stage is done when its artifact passes its own self-check, not when the week ends.

## Compression mode

With under 48 hours (case competition, board escalation, emergency), cut to three stages and say so out loud:

- **Intake + Frame** (one page, SCQA, three hypotheses)
- **Stress-test** (three failure modes, three decision gates)
- **Deliver** (one page, action titles, 90-second test)

Explicitly label what you skipped and what risk that leaves. Unlabelled skipping is how decks become fiction.

## Engagement archetypes

Load `references/engagement-archetypes.md` for stage emphasis, typical artifacts, and usual failure point across six recurring shapes: ERP/digital rollout, M&A diligence, market entry, cost reduction, founder pitch, turnaround.

## Failure modes to interrupt

- **Deck before thesis.** A deliverable exists before a recommendation does. Send it back to stage 0.
- **Analysis theatre.** More exhibits, same decision. Ask "what would change if this exhibit disappeared?"
- **Stakeholder laundering.** Risk framed as "change management" so nobody has to name the person who will block it. Force a name and a date.
- **Confidence inflation.** Ranges become point estimates on the way to the slide. Re-check every number at stage 7 against its source label.
- **Phantom base rates.** A statistic appears with no reference class. Send it back to stage 3 with "assumption — unverified".

## Self-check before you hand anything over

1. Can I say the decision and the ask in one sentence each?
2. Is every number labelled verified or assumed?
3. Does the recommendation name who must act, by when?
4. Have I named the person most likely to kill this — and what would move them?
5. Does the artifact pass the 90-second test in `executive-deliverable-format`?
