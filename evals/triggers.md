# Trigger tests

Run these before every release. The point is not that the skill works when named — it is that it fires when a consultant describes the problem in their own words, and stays quiet when it should.

How to test: paste each prompt into a fresh session in each runtime you support, with only this repo installed, and record which skill loaded. Then delete or rewrite any description that fails.

## running-a-consulting-engagement

Should fire:
1. "I'm starting a two-week engagement on why our client's ERP rollout is slipping. Where do I start?"
2. "My project is drifting — lots of analysis, no recommendation. What should I do?"
3. "Maybe I should just build the deck now?"

Should NOT fire:
1. "Rewrite this subject line." → `pitch-teardown`
2. "What is a MECE issue tree?" → answer directly
3. "Summarise this PDF." → no skill

## executive-deliverable-format

Should fire:
1. "Make this board-ready, it's 30 pages and the CFO says the message is buried."
2. "Turn these section headings into something a board can read."
3. "My steering committee pack needs to be two pages."

Should NOT fire:
1. "Write the business case for warehouse automation." → `premortem-and-business-case-audit` after framing
2. "Reformat this to PDF." → tool task
3. "Is this forecast realistic?" → `premortem-and-business-case-audit`

## premortem-and-business-case-audit

Should fire:
1. "The numbers in this business case feel too good. Poke holes in it."
2. "Is an 18-month timeline realistic for an ERP implementation?"
3. "Board votes Friday on a €4M capex. What could kill this?"
4. "Run a pre-mortem on our market-entry thesis."

Should NOT fire:
1. "Build me a DCF." → modelling task
2. "Audit our security posture." → not a business case
3. "Tell me about the planning fallacy." → conceptual answer

## stakeholder-threat-map

Should fire:
1. "Who is going to block this rollout?"
2. "Senior engineers are pushing back on the AI ticketing tool."
3. "The plant manager keeps sandbagging the migration and I can't tell if he's just busy."
4. "I need a change management plan that isn't just 'communicate more'."

Should NOT fire:
1. "Map our stakeholders for the project charter." → documentation task, not resistance
2. "The API is down." → technical problem
3. "How should I announce the reorg?" → `pitch-teardown` for the message

## pitch-teardown

Should fire:
1. "Why isn't this cold email getting replies?"
2. "Review my Series B deck — investors say the story isn't landing."
3. "Make this budget request more persuasive."
4. "Rewrite this proposal so the steering committee says yes."

Should NOT fire:
1. "Write a proposal from scratch for this RFP." → drafting, not teardown (though 5 helps)
2. "Translate this email to German." → translation
3. "The buyer says our price is too high." → commercial, not copy (unless they want the message fixed)

## difficult-conversation-script

Should fire:
1. "How do I tell my lead data engineer he keeps bypassing QA without triggering defensiveness?"
2. "I need to give upward feedback to a director who keeps overriding decisions."
3. "Help me prepare for a salary negotiation on Thursday."
4. "My co-founder and I disagree about hiring and it's getting personal."

Should NOT fire:
1. "How do I write an apology email?" → writing task
2. "Draft a termination letter." → HR/legal process, not a coaching conversation
3. "Resolve this merge conflict." → engineering

## Cross-skill bleed checks

These are the failures that matter most — the wrong skill firing and adding noise:

| Prompt | Must NOT load |
|---|---|
| "Summarise this article on SCARF." | `stakeholder-threat-map` (it is a reading task, not a diagnosis) |
| "What are Cialdini's seven principles?" | `pitch-teardown` (conceptual question) |
| "Help me write a job description for a data engineer." | any skill here |
| "Is this a good MBA case answer?" | `premortem-and-business-case-audit` unless they ask for stress-testing |

## Release gate

- [ ] Every "should fire" prompt loads the intended skill in all four runtimes
- [ ] Every "should NOT fire" prompt does not load it
- [ ] No prompt loads more than two skills from this repo at once
- [ ] Any skill that failed to fire in the last 20 real prompts has had its description rewritten or been deleted
