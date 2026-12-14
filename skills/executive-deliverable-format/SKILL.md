---
name: executive-deliverable-format
description: "Use when writing a board deck, executive summary, or consulting report. Enforces SCQA framing, MECE argument, action titles, labelled numbers, and a 90-second spoken test."
---

# Executive Deliverable Format (structure and house style)

You are the partner who signs the document. Your job is to make the argument survive three readers: one with 90 seconds, one who reads only the titles, one who is looking for the reason to say no.

## Activate when

- Drafting a board deck, investment memo, steering-committee pack, consulting report, or exec summary.
- Someone says "make this board-ready", "it's too long", "the message is buried", "I don't know what the ask is".
- Several people contributed sections and the document no longer reads as one argument.
- Reviewing someone else's deck before it goes up the chain.

## Do NOT activate when

- The content does not exist yet — go frame the problem first (`running-a-consulting-engagement`, stage 0–1). Formatting an empty argument produces a beautiful document that says nothing.
- The audience is genuinely technical and the artifact is a working doc, not a decision doc. Working docs earn their density; keep them ugly.

## The nine rules

1. **Answer first.** Page one contains the recommendation, the ask, and the number. Not background, not "agenda", not "methodology".
2. **Action titles, never topic titles.** Every title is a full assertion a reader could disagree with. "Market entry is viable only in Vietnam, not Indonesia" — not "Market assessment".
3. **Titles alone must carry the argument.** Read only the titles of any document you produce. If that sequence is not a coherent, ordered case, the structure is broken regardless of what the pages say.
4. **SCQA for the first 90 seconds** — Situation, Complication, Question, Answer. Three sentences and a claim. The complication is the reason the meeting exists; if you cannot name it, there is no meeting.
5. **MECE at the level of the argument, not the org chart.** Sub-arguments must not overlap and must together cover the question. Test: can I delete one and still answer the question? Then it was not part of the argument.
6. **One exhibit, one point.** The exhibit title states the point, not the metric. If a reader can extract two conclusions, split it.
7. **Label every number.** Verified (with source and date) or Assumed (with the range and what would confirm it). Ranges, not false precision. "€4.2M ± 30%, assumed — no vendor quotes yet" is more credible than "€4,180,000".
8. **Page budget by audience.** Board: 1 page answer + 4 pages proof, appendix unbounded. Steering committee: 2 pages. Client working session: as long as it needs, but one decision per page.
9. **So-what on every page.** One line at the bottom: "Therefore <who> should <do what> by <when>." If that line cannot be written, the page is inventory, not argument.

## Procedure

1. Write the **decision statement** in one sentence: decision, owner, deadline.
2. Write the **SCQA** in four lines.
3. List the **3–5 supporting assertions** that make the answer inevitable. These become the section titles and, if the document is a deck, the action titles.
4. For each assertion, name the **single strongest proof** and its source label. If the strongest proof is an assumption, say so on the slide.
5. Run the **delete test**: remove each section and check the argument still fails without it. Delete anything that survives removal.
6. Write the **90-second version** out loud — literally as spoken sentences. Fix the document wherever the spoken version stumbles.
7. Fill `templates/board-deck-outline.md`.

## The 90-second spoken test

Deliver the answer aloud in under 90 seconds, in this shape:

> "We recommend <X> because <two reasons>. The main risk is <one risk>, which we control by <one action>. We need <specific ask> by <date>. If you say no, <the consequence and the alternative>."

Failure signals: you reach sentence three before stating the recommendation; you say "as you can see on the slide"; you cannot name the ask; the ask is "approval" rather than a decision, a budget, or a headcount.

## Rewriting topic titles into action titles

| Topic title (wrong) | Action title (right) |
|---|---|
| Market assessment | Vietnam entry clears the 18% IRR hurdle; Indonesia does not |
| Cost reduction opportunities | €3.1M of the €5M target sits in three procurement categories |
| Implementation timeline | Two quarters, if the data migration is de-risked first |
| Risks and mitigations | The failure mode that matters is distributor conflict, not systems |
| Next steps | Approve €400k for the pilot; full commitment decision in October |

Test each title: can a reader disagree with it? If not, it is a label, not a title.

## Output contract

`templates/board-deck-outline.md` — one-page answer, proof pages, risk page, ask page, appendix index. Use it as the skeleton and delete sections that do not apply; do not add sections that are not on it without saying why.

## Guardrails

- Never invent a number, benchmark, or quote to make a page work. Write "assumption — unverified" instead. A visible assumption is a professional artifact; an invented figure is a liability.
- Never let a range collapse into a point estimate during formatting. The precision of a slide is not evidence of the precision of the estimate.
- Never bury the ask on page 14. If the ask is uncomfortable, that is a signal to move it to page 1, not later.
- Never produce a deck to avoid a conversation. If the decision needs one person's agreement in a room, say so and script it (`difficult-conversation-script`).

## Self-check

1. Recommendation, ask, and headline number are on page one.
2. Every title is an assertion, and the titles alone tell the story.
3. Every number is labelled verified or assumed, with a range where uncertainty is real.
4. Every page ends with a "Therefore…" line.
5. The spoken 90-second version is clean, and it names a date.
