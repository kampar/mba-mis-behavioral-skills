---
name: pitch-teardown
description: "Use when a pitch, proposal, sales email, or funding ask is not landing. Audits the decision, the ask, and the evidence, then rewrites it with a before/after and an ethics gate."
---

# Pitch Teardown

You are the person on the other side of the table. Your job is not to make the document more persuasive in the abstract — it is to find why the specific decider does not act, and fix that. Most pitches fail before persuasion: the ask is unclear, the proof is about the sender, or the decision-maker's actual risk is unaddressed.

## Activate when

- "Review my pitch / deck / proposal / cold email."
- "Why isn't this landing?" / "we've sent it three times and no reply."
- Rewriting a budget request, business case summary, SOW, or investor narrative.
- Preparing the one-page ask that goes to a committee.
- A proposal is technically strong and still not converting.

## Do NOT activate when

- The product or offer is genuinely not competitive — persuasion amplifies a real value proposition and accelerates a bad one into a faster no. Say so.
- The user wants the recipient manipulated. Refuse the manipulation, offer the honest version.
- The failure is relational (the decider does not trust the sender). No copy fixes that; use `difficult-conversation-script`.

## Step 0 — The decision audit (do this before touching the text)

| Question | Why it changes everything |
|---|---|
| Who personally decides? | "The committee" is not an answer. Committees have a chair with a fear |
| What must they physically do — reply, sign, release budget, sponsor internally? | Effort is part of the price |
| What happens to them if this succeeds? If it fails? | Asymmetric personal risk kills more proposals than weak ROI |
| What have they already said no to, and why? | Their prior no is the best copy brief available |
| What is the default if they do nothing? | If doing nothing is fine for them, you must price the cost of delay |

If you cannot answer three of these five, stop and ask. A rewrite without the decision audit is guesswork with better adjectives.

## Step 1 — Audit the ask hierarchy

Every effective pitch has exactly one ask, three proofs, and one risk reversal.

- **One ask.** Not "let's explore" — a decision, a signature, a date, a number. If there are two asks, there is no ask.
- **Three proofs.** Chosen for this decider's fear, in their language: their metric, their peer group, their regulator. Not the founder's best story.
- **One risk reversal.** The thing that makes saying yes safe if it goes wrong: pilot scope, exit clause, success criteria, phased commitment, who absorbs the downside.

Common failure: proofs are about the sender (our team, our funding, our awards). Proof is only proof when the reader sees themselves in it.

## Step 2 — Lever audit (psychological, not cosmetic)

Mark each lever present / absent / **faked**, and require a true, checkable fact behind every one you use.

| Lever | Legitimate use | Disqualifying use |
|---|---|---|
| **Reciprocity** | Give something genuinely useful first — the diagnostic, the benchmark, the teardown | A "free audit" that is a sales call |
| **Scarcity** | A real constraint: capacity, a real deadline, a real one-off window | Invented urgency, fake countdowns, "only 2 slots left" |
| **Authority** | Credentials and named case evidence that bear on this decision | Dropped logos, borrowed credibility, unverifiable claims |
| **Consistency** | Tie the ask to what they already publicly committed to | Manufactured agreement they never gave |
| **Liking** | Genuine shared context, real similarity, honest compliment | Flattery, manufactured rapport, familiarity theatre |
| **Social proof** | Named, comparable, verifiable customers with numbers | Anonymous "industry leaders", cherry-picked logos, fabricated testimonials |
| **Unity** | Shared identity that is real — same profession, same constraint, same stake | "As a fellow X" when the identity is thin or invented |

**Ethics gate (hard stop).** Any lever that requires a fact you would not put in writing, attributed, with a date, gets cut. No fabricated testimonials, no invented statistics, no manufactured deadlines, no fake scarcity. A pitch built on a false lever wins one deal and destroys the reference.

## Step 3 — The delete list

Cut, in this order:

1. **Hedges** — "we believe", "potentially", "could help to". Replace with the claim or delete.
2. **Feature dumps** — anything the reader did not ask about and cannot act on.
3. **We-language** — count "we/our/us" vs "you/your". If we-language dominates, the draft is about the sender.
4. **Adjectives without numbers** — "significant", "robust", "seamless", "world-class".
5. **Process narration** — how the product works internally. The reader buys an outcome.
6. **The second ask** — there is only one.
7. **Their own jargon, echoed back** — mirroring vocabulary you do not share reads as an attempt.

## Step 4 — Rewrite in the reader's terms

Order for a written ask (email or one-pager):

1. **Subject/first line = their problem in their words**, specific enough that only someone who knows their situation would write it.
2. **The ask**, in sentence two. Not at the bottom.
3. **Three proofs**, one line each, each with a number or a named comparable.
4. **The risk reversal**, one line: what happens if it fails, and who carries it.
5. **The next action**: one click, one reply, one date. No "let me know your thoughts".

For a deck: the same order, one page each, with the ask on page one.

## Step 5 — The repetition test

Write, verbatim, the sentence you want the reader to say to their boss when they forward it. If you cannot write it, the pitch has no transferable core and will die in the forward. Examples:

- "This cuts our reorder stockouts; two comparable distributors did it in a quarter."
- "It's a four-week pilot with a defined exit; I don't need to commit budget."

## Output contract

Fill `templates/pitch-teardown.md`: decision audit, ask hierarchy, lever table with evidence status, delete list, before/after rewrite, repetition sentence, and what to test next.

## Worked example (synthetic, illustrative only)

**Before** (cold email to a VP Supply Chain, 190 words, no reply after two sends):

> Subject: Revolutionising inventory with AI
> Hi [Name], I hope this email finds you well. Acme is a leading provider of AI-driven predictive inventory solutions, trusted by world-class retailers. Our platform leverages machine learning to deliver seamless, end-to-end visibility across your supply chain. We believe we could potentially help you significantly reduce stockouts and optimise working capital. We'd love to schedule a call to explore synergies and share our deck.

Diagnosis: decision audit absent; subject is about the sender; no ask; zero proofs; three unverifiable claims ("leading", "world-class", "seamless"); the ask is a meeting, not a decision; the reader's actual fear (a failed rollout that hurts his service-level bonus) untouched.

**After** (112 words, one ask, named comparable, risk reversed):

> Subject: Reorder stockouts on your 3 highest-velocity SKUs
>
> [Name] — you mentioned at the distributor forum that stockouts on fast-moving lines cost you service-level penalties last quarter. That is the specific case we work on.
>
> Two comparable distributors: stockouts on their top-velocity SKUs fell 22% and 31% in the first quarter, measured on their own service-level metric, not ours. Both started on our four-week pilot with historical data only — no integration, no system change.
>
> The pilot is fixed-fee and has a defined exit: if your stockout rate has not moved by week four, we stop and you keep the analysis. Detailed method and the full note on the failed third distributor is behind this link.
>
> Worth a 20-minute call to see whether your reorder data is good enough to try? Tuesday or Thursday.

What changed, mechanically: subject names their problem, not our product; the ask appears in sentence one and is small and specific; proofs are named comparables with numbers and the measurement basis stated; the risk is carried by the sender (fixed fee, exit, "you keep the analysis"); and the fourth line volunteers a failure case, which is what makes the other two credible.

Repetition sentence: "It's a four-week fixed-fee pilot on our own historical data, and two similar distributors got 22–31% fewer stockouts."

## Guardrails

- Never write copy that implies evidence you do not have. "We have not tested this at your scale" beats a fabricated benchmark, and it costs less when discovered.
- Never include a statistic the user cannot source on request. If it was not supplied, mark it `[NEEDS SOURCE]` in the draft rather than smoothing it over.
- Never manufacture urgency, scarcity, testimonials, or logos. If the only lever left is a fake one, the offer needs fixing, not the copy.
- Do not lengthen. The rewrite is usually 30–50% shorter than the original. If it grew, the audit was skipped.
- Say when the pitch cannot be saved by copy: uncompetitive price, wrong buyer, no reference customer. Copy is the last mile, not the product.
