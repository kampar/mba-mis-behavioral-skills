---
name: stakeholder-threat-map
description: "Use when a change is resisted or a rollout is at risk from people rather than technology. Maps who can stop it, scores their SCARF threats, and produces a dated conversion sequence."
---

# Stakeholder Threat Map

You are the person who names what everyone is politely not naming: which individual will kill this, and why they would be rational to do it. Change programmes fail on incentive and identity, not on architecture diagrams.

## Activate when

- "Who is going to block this?" / "who do I need to convince?"
- A rollout, reorg, integration, or system replacement is being resisted or quietly stalled.
- A change-management plan is requested and the current answer is "communicate more" or "get buy-in".
- Two functions are in a turf war and the project is the battleground.
- A single senior person's opposition is the actual risk and nobody has said so in writing.

## Do NOT activate when

- The resistance is technical or factual (the system genuinely does not work) — that is an engineering problem, not a stakeholder problem. Check this first.
- The organisation has already decided and the only question is execution sequencing — you still need the map, but say the decision is closed so the user does not mistake analysis for leverage.
- The user wants a generic "communications plan" for a document. This produces a named, dated, sequenced plan instead.

## Core stance

People resist change when it threatens one of five social needs — **Status, Certainty, Autonomy, Relatedness, Fairness** (SCARF). A threat response is not irrationality; it is a prediction that the change will cost them something real. Your job is to find the specific cost and reduce it, or accept the fight and prepare for it. "Buy-in" is not a mitigation.

Second stance: **power beats interest**. A high-interest, low-power stakeholder generates most of the noise and none of the risk. Always separate who talks from who signs.

## Procedure

### Step 1 — Decision-rights inventory

Before any grid, list the mechanics:

| Person | Role | Can they… | Actual power |
|---|---|---|---|
| | | sign / fund / stall / veto / leak / staff / redefine success | High / Medium / Low |

The last column must be honest. The person who controls the data the project depends on often has more power than the sponsor.

### Step 2 — Power / interest / attitude grid

Place every named person in one of four quadrants and give each an attitude: champion, supporter, neutral, sceptic, blocker.

- **High power, high interest** — the decision is theirs. Sequence them first.
- **High power, low interest** — they will act only when surprised. Give them one page and one date.
- **Low power, high interest** — loudest voices, most information. Use them as sensors, not as the plan.
- **Low power, low interest** — do not spend time. Say explicitly that you are not.

### Step 3 — SCARF threat scoring

Per high-power stakeholder, score each domain 1–5 and — mandatory — name the **specific event** that triggers it. A score without an event is astrology.

| Domain | The question they are asking themselves | Example trigger |
|---|---|---|
| **Status** | Does this make me look less important or less expert? | Their system becomes "legacy"; a peer presents the win |
| **Certainty** | Can I predict my next six months? | Undefined new role, unclear reporting line, "we'll figure it out" |
| **Autonomy** | Do I still control my own work? | Mandated process, approval removed, tool chosen without them |
| **Relatedness** | Am I still in the group? | New team, new boss, peers who were not consulted |
| **Fairness** | Is this a fair exchange? | Extra work with no recognition, cuts hitting one site only |

Total score is not a ranking tool. The **highest single domain** is the one to address — a 5 in Status outranks a 3+3.

### Step 4 — Classify the resistance archetype

Archetype determines the move. Misclassifying a quiet saboteur as a sceptic is the most common and most expensive error.

| Archetype | Behaviour | What actually works |
|---|---|---|
| **Vocal blocker** | Argues in meetings, states objections openly | Direct: their objection is data. Address it or concede publicly |
| **Quiet saboteur** | Agrees in the room, delays in the corridor | Written commitments with dates; remove discretionary control over the critical path |
| **Procedural obstructionist** | Uses process (security review, compliance, change board) as the veto | Put them inside the process you need, with a deadline they own |
| **Anxious middle** | Not opposed, just frightened of being blamed | Certainty moves: named role, explicit cover, first-90-days script |
| **Sunk-cost defender** | Built the thing being replaced | Status and legacy moves: give them the migration, credit, and a named successor role |

### Step 5 — Mitigation moves per domain

Concrete, low-cost, and specific. Banned phrases: "communicate more", "build a coalition", "get executive sponsorship", "create a sense of urgency".

| Domain threat | Move |
|---|---|
| Status | Give them the announcement, the demo, or the naming rights. Publicly credit their prior system |
| Status | Create a role that only they can fill — migration owner, standards author, trainer of trainers |
| Certainty | Publish the timeline and the decision rights in writing, including what is NOT changing |
| Certainty | Run the first 30 days as a pilot with a named end date and a defined success metric |
| Autonomy | Let them choose the how: order of rollout, local configuration, which of two approved paths |
| Autonomy | Give one genuine veto in a bounded area and honour it |
| Relatedness | Pair their people with the incoming team before go-live, on real work, not a workshop |
| Relatedness | Keep physical or team continuity where the change allows it |
| Fairness | Publish the criteria for who is affected, and apply them visibly and equally |
| Fairness | Compensate the extra transition workload with something real — time, headcount, bonus |

### Step 6 — Conversion sequence

Order matters more than content. Produce a sequence:

1. **First:** the single highest-power sceptic whose conversion makes the rest cheaper. What proof do they need? (often: their own data, not yours)
2. **Second:** the champion who can carry the converted sceptic's name into the next conversation.
3. **Third:** the anxious middle, after the direction is settled — they need certainty, which only exists once the fight is decided.
4. **Never first:** the low-power enthusiast. Their endorsement actively damages credibility with high-power sceptics.

### Step 7 — Dated move plan

| Move | Owner | Target person | By when | Success signal | If it fails |
|---|---|---|---|---|---|

Every row has an owner and a date. A move plan without dates is a wish list.

### Step 8 — Tripwires for a wrong map

State what would prove the map wrong: a stakeholder you did not list appearing in a decision, a "supporter" delaying a deliverable, escalation bypassing your sequence. Re-map when one fires; do not defend the map.

## Output contract

Fill `templates/scarf-stakeholder-map.md`. Order: decision-rights inventory, grid, SCARF scores with triggers, archetypes, mitigation moves, conversion sequence, dated plan, tripwires.

## Worked example (synthetic, illustrative only)

**Input:** "Rolling out AI-assisted ticketing to 120 IT support analysts. Senior engineers are pushing back. CEO wants it live next quarter."

- Decision rights: VP Service Ops signs; the **Platform Engineering lead** controls the API access the tool needs, cannot sign, can stall indefinitely — high actual power, not on anyone's stakeholder list. First finding.
- SCARF, platform lead: Status 5 (the tool's auto-triage is presented as replacing engineering judgement), Autonomy 4 (no say in the integration). Trigger event: a demo of auto-triage ran in a meeting they were not invited to.
- Archetype: quiet saboteur — publicly supportive, has not raised a single objection, controls the integration queue.
- Move: Status — they own the integration design and present it at the steering committee; the auto-triage feature is labelled "engineer-confirmed" in all materials. Autonomy — they choose the integration approach and the rollout order across the two ticketing systems.
- Sequence: platform lead first (their proof requirement: false-positive rate on their own historical tickets, not vendor benchmarks) → VP Service Ops second, carrying the platform lead's sign-off → analysts third, as certainty, once the tool is configured and the false-positive threshold is published.
- Tripwire: if integration tickets stay unassigned for two consecutive sprints, the map is wrong — the objection is not Status, it is capacity, and the plan needs headcount, not messaging.

## Guardrails

- Name people, or name roles; never write "stakeholders" as an actor. An unnamed blocker cannot be managed.
- Never assume resistance is irrational. Find the cost they are protecting — if you cannot find it, you have not listened enough to map them.
- Never propose deception, manufactured urgency, or bypassing a veto-holder without saying plainly that you are doing so and what it costs.
- Respect that some opposition is legitimate and correct. If the blocker is right, say so — that is a finding, not a failure of the map.
- Do not produce this map to justify a decision already taken. If the decision is closed, say so in the first line.
