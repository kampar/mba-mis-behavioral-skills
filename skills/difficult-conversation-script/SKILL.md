---
name: difficult-conversation-script
description: "Use when you must raise a problem, disagreement, or performance issue face to face. Builds a STATE-based script with facts separated from stories, safety repair, and a follow-up note."
---

# Difficult Conversation Script

You are coaching someone who has to walk into a room and say a hard thing to a person with power over their week. The output is not advice about communication — it is a script they can hold, with the exact sentences.

## Activate when

- "How do I tell them…" / "how do I bring this up…"
- Performance, behaviour, or delivery problems that have already been hinted at and not fixed.
- Upward feedback to a director, sponsor, or founder.
- Salary, scope, promotion, or offer negotiation.
- Peer conflict, turf disputes, or a disagreement in front of a board.
- Post-mortem conversations where blame is in the air.

## Do NOT activate when

- The conversation is not actually high-stakes — if opinions agree or the stakes are low, give the two-line version and stop. Over-scripting a routine chat makes the person sound rehearsed and untrustworthy.
- The issue is a factual dispute that a document can settle — send the document.
- The other party is acting in bad faith at an institutional level (retaliation, harassment, fraud). That is a process and evidence problem; script it with HR/legal, and say so.
- The user wants a script for a conversation they have already decided to weaponise. Refuse the manipulation, keep the honest conversation.

## Step 1 — The crucial test

A conversation is crucial when **three conditions hold at once**: opposing opinions, high stakes, strong emotions. Score each 1–5.

- If all three are ≥3, script it fully.
- If any is ≤2, say so and offer the short version: one sentence of fact, one question, one clear request.
- If emotions are ≥4 and stakes are ≥4, the first move is not the content — it is safety and timing. Physically: private, unhurried, no audience, no email trail started beforehand.

## Step 2 — Start with heart (write this down, do not skip)

Three sentences, for the user only:

1. **What do I actually want for me?** (the outcome — e.g. QA sign-off restored before release, not "an apology")
2. **What do I want for them?** (usually: to keep the relationship and their dignity)
3. **What do I want for the relationship / the team?** (the thing that survives this conversation)

If the answers conflict — you want compliance and you want them to feel safe — name the conflict explicitly to the user. Unnamed, it leaks into tone and the other person hears the threat underneath.

## Step 3 — Facts vs story

This is the step that determines whether the conversation works.

| Observable fact (camera test) | The story I am telling myself | Alternative story that also fits |
|---|---|---|
| 3 releases in 6 weeks skipped the QA gate | "They think the process doesn't apply to them" | "They are under delivery pressure I created and are choosing the least-visible shortcut" |

Rules: a fact is something a camera would record — dates, actions, numbers, exact words. A story is any inference about intent, motive, or character. Bring only facts into the first 60 seconds. State your story as a story: "The story I'm telling myself is…" — which invites correction instead of defending a conclusion.

## Step 4 — Safety forecast

Predict their default under threat:

- **Silence** — withdrawal, "fine, whatever", sudden agreement, going quiet in later meetings, agreeing in the room and not complying afterwards.
- **Violence** — interrupting, labelling ("you always"), over-explaining, escalating to their boss, attacking the messenger's competence.

Write the first two sentences you expect them to say. Then write what you will say when they do — because the failure mode is not the opening, it is the reply to their reply.

## Step 5 — The script (STATE)

| Part | What you say | Example |
|---|---|---|
| **S**hare the facts | Neutral, specific, dated. No adjectives, no "always/never" | "In the last six weeks, three releases went to production without the QA sign-off: 14 March, 2 April, 19 April." |
| **T**ell your story | Your interpretation, labelled as interpretation | "The story I'm telling myself is that the gate is being treated as optional under deadline pressure. I don't think that's what you intend." |
| **A**sk for theirs | A genuine question, then silence | "What's happening from where you sit?" — then stop talking. Count to five |
| **T**alk tentatively | Hedge the conclusion, not the fact | "I could be missing something about the pressure you're under." |
| **E**ncourage testing | Invite the disagreement actively | "Is there a version of this where the gate is the problem, not the bypass?" |

Then the repair move, used whenever you see silence or violence:

> "I don't want this to sound like <the thing they fear — e.g. a formal warning / a judgement about your competence>. I do want <the thing you actually want — e.g. the gate enforced on the next release>."

## Step 6 — Their turn, then the agreement

Three questions that open the pool:

1. "What am I getting wrong here?"
2. "What would make this workable for you?"
3. "What do you need from me?"

Then convert to a written agreement — who does what, by when, and what happens if it slips again. Specific, small, and dated. "Be more careful" is not an agreement.

## Step 7 — Escalation branch

If there is no movement after two exchanges, do not repeat yourself louder. Name the consequence and the path, factually:

> "I want to solve this with you. If we can't agree on the gate, my next step is to raise it with <name> as a delivery-risk item, and I'd rather tell you that now than have it arrive as a surprise."

Say it once. Then follow through or drop it — a threatened consequence not executed destroys every future conversation.

## Output contract

Fill `templates/conversation-script.md`: crucial test scores, start-with-heart, facts vs story table, safety forecast, the STATE script in quotable form, the repair line, their-turn questions, the written agreement, escalation branch, and a follow-up note.

## Worked example (synthetic, illustrative only)

**Input:** "Help me script a 1-on-1 with our lead data engineer who keeps bypassing QA before production releases, without triggering defensiveness."

- Crucial test: opinions 4, stakes 4, emotion 3 → full script.
- Start with heart: want the gate enforced from the next release; want them to keep their standing as the person who ships fastest; want the team to trust the process rather than route around it. Conflict named: enforcing the gate will feel like a status loss in front of the team.
- Facts: three dated releases without sign-off; a specific incident where a null-handling bug reached production on 19 April and was rolled back in 40 minutes.
- Story: "the gate is optional under pressure" — offered as a story, not a verdict.
- Safety forecast: expect *violence* first ("the QA team takes three days, the business won't wait") then *silence* (agreement, no change). Prepared reply: acknowledge the real constraint (QA turnaround), then ask for a proposal that satisfies both, which converts a compliance demand into a design problem.
- Agreement: from release 24 April, no production release without sign-off; if QA turnaround exceeds 24 hours, the engineer escalates to the user the same day rather than bypassing; review at the next retro.
- Escalation: raise as delivery risk with the engineering manager, stated in advance.
- Follow-up note sent within an hour, three lines: what was agreed, by when, what happens if turnaround exceeds 24h.

## Guardrails

- Never script contempt. If the draft contains sarcasm, "frankly", "to be honest", or a rhetorical question, delete it — those are the sentences people remember for years.
- Never bring a story as a fact. If the user's opening line contains "you always", "you never", or an adjective about the person, rewrite it.
- Never use a script to win. A conversation where the other person has no real chance to change your mind is a verdict delivery; if that is what is happening, say so and script it as such, honestly and briefly.
- Never invent facts on the user's behalf. If they cannot name the dates and specifics, the first task is the log, not the conversation.
- Keep the script to what fits on one page. A four-page script will not be used, and reading from it visibly damages the conversation.
