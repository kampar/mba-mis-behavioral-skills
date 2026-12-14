# Changelog

All notable changes to this repository. Format follows [Keep a Changelog](https://keepachangelog.com/); versioning follows [SemVer](https://semver.org/) — a skill rename is a breaking change for anyone who invokes skills by name.

## [2.0.0] — 2026-12-14

The release that changes what this repo *is*: from a four-book behavioural companion to a six-skill, cross-runtime consulting toolkit with an entry point.

### Added

- **`running-a-consulting-engagement`** — the router. Seven gated stages (intake → frame → evidence → stress-test → stakeholders → persuade → converse → deliver), a symptom-to-skill routing table, a mandatory handoff block format, sequencing rules, compression mode for 48-hour work, and five named failure modes it is instructed to interrupt. Includes `references/engagement-archetypes.md` for six recurring engagement shapes.
- **`executive-deliverable-format`** — shared house style: SCQA, action titles, MECE at the level of the argument, labelled numbers, page budgets, the 90-second spoken test, and a table for rewriting topic titles into assertions. Includes `templates/board-deck-outline.md`.
- **`install.sh`** — one installer for Claude Code, Hermes, Antigravity (global), and project scope (`.agents/skills`, shared by Codex and Antigravity). Symlink by default, `--copy`, `--uninstall`, `--dry-run`.
- **`evals/triggers.md`** — should-fire and should-not-fire prompts per skill, cross-skill bleed checks, and a release gate.
- **`PROVENANCE.md`** — framework sources, what is original text, and the licensing position.
- **`TODO.md`** — what is deliberately missing and what is blocked on input that cannot be invented.
- Ten worked cases in the README, each with the sentence a consultant types, what loads, what comes back, and what changes as a result.
- Three mermaid diagrams replacing the single linear flow: the gated pipeline, the symptom-to-skill router, and the three-layer composition model.

### Changed — breaking

Every skill folder was renamed from a book/author title to a deliverable. Old names no longer exist.

| 1.x | 2.0 |
|---|---|
| `rock-change-architect` | `stakeholder-threat-map` |
| `kahneman-decision-auditor` | `premortem-and-business-case-audit` |
| `cialdini-pitch-optimizer` | `pitch-teardown` |
| `crucial-dialogue-coach` | `difficult-conversation-script` |

- **Descriptions rewritten for trigger matching.** 1.x descriptions led with author names and book titles, 260–335 characters of third-party branding. 2.0 leads with the sentence a consultant actually says, in the first 60 characters, so the skill fires from problem language and survives Hermes' short index. Full text stays under the 1,024-character spec limit.
- **Bodies rewritten, not reformatted.** Every skill gained: explicit do-not-trigger conditions, a numbered procedure with the reasoning for each step, quantifiable output rules, a labelled synthetic worked example, and a self-check. 1.x bodies averaged 60 lines of framework summary; 2.0 bodies run 120–190 lines of procedure.
- **Templates rebuilt.** 1.x templates were empty slot tables that a base model produces without help. 2.0 templates encode the decision rules — claim ledgers with a constrained status vocabulary, SCARF scores that require a triggering event, lever audits with a *Faked* column, decision gates that require a date and an owner.
- **README restructured** around use: install, invocation per runtime, ten cases, skill reference, design rules.
- **`.claude-plugin/plugin.json` and `marketplace.json`** bumped to 2.0.0 with the new skill list and keywords.
- **Composition stance reversed.** 1.x recommended installing six third-party repositories and effectively promised a synced stack. 2.0 composes through an interface (the handoff contract and three lines in `AGENTS.md`) and vendors nothing, so there is no upstream to track.

### Added — anti-fabrication rules

Each skill now carries hard prohibitions, because these are the failure modes that make a consulting agent dangerous rather than unhelpful:

- No invented base rate, benchmark, statistic, testimonial, logo, or deadline. Where a base rate does not exist, the required output is "unavailable — obtain X from Y".
- Every number labelled *Verified*, *Assumed*, or *Contested*.
- Generic mitigations banned explicitly: "communicate more", "build a coalition", "get executive sponsorship", "create urgency".
- Persuasion levers that require a false fact are cut, not softened.

### Removed

- The "4 Behavioral Skills Matrix" framing and the book-per-skill taxonomy.
- The "Recommended Ecosystem Stack" table naming other repositories, and the mix-and-match playbooks built on it.
- The linear mermaid diagram in which stages had no gates, no artifacts, and no failure paths.
- References to `.docx`/`.xlsx` export scripts that were never present in the repository.

### Migration from 1.x

1. Delete the four old folders from every skills directory (`~/.claude/skills/`, `~/.hermes/skills/`, `~/.gemini/config/skills/`, `.agents/skills/`).
2. Re-run `./install.sh`.
3. Replace invocations: `kahneman-decision-auditor` → `premortem-and-business-case-audit`, `rock-change-architect` → `stakeholder-threat-map`, `cialdini-pitch-optimizer` → `pitch-teardown`, `crucial-dialogue-coach` → `difficult-conversation-script`.
4. If you customised a 1.x template, port the customisation into the 2.0 template — the section structure changed, so a diff will not apply cleanly.

## [1.0.0] — 2026-12-10

Initial release. Four behavioural skills, one template each, packaged as a Claude plugin.

- `rock-change-architect` — SCARF threat and reward model, change audit template.
- `kahneman-decision-auditor` — System 1 biases, outside view, pre-mortem template.
- `cialdini-pitch-optimizer` — seven principles of persuasion, persuasion matrix template.
- `crucial-dialogue-coach` — STATE path, dialogue script builder template.
- `.claude-plugin/plugin.json` and `marketplace.json` for Claude Code installation.
- README with a four-book framing, installation for Claude Code and Claude.ai, and an ecosystem table pointing at six third-party skill repositories.
