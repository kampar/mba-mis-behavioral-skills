# MBA & MIS Behavioral Leadership Skills (`mba-mis-behavioral-skills`)

> **An operational, Claude-compatible Agent Skills suite translating four foundational behavioral science books into diagnostic frameworks, audit templates, and executive deliverables for MBA students, MIS practitioners, and management consultants.**

Most MBA and MIS toolkits excel at quantitative modeling (DCF, SQL, ERP architecture, Porter's Five Forces) yet fail at **human execution**—where stakeholders resist system rollouts, cognitive biases distort capital allocation, pitches fall flat, and high-stakes conversations derail.

Instead of a single bloated "general business" prompt, this repository separates **four distinct behavioral lenses** into modular, composable skills with strict trigger boundaries and standardized executive templates.

---

## Why This Architecture Beats Monolithic Business Prompts

1. **Zero Trigger Bleed:** When you are rewriting an enterprise SaaS pitch, you need **Cialdini's persuasion levers**—not Kahneman questioning your optimism or Rock auditing team fairness. Separate skills ensure precise activation.
2. **Standardized Executive Artifacts:** Every skill maps directly to a concrete consulting deliverable stored in its `templates/` directory (e.g., *SCARF Friction Matrix*, *Pre-Mortem Bias Audit*, *Persuasion Tear-Down*, and *STATE Dialogue Script*).
3. **Sequential Composability:** For complex MBA capstone cases or MIS digital transformations (e.g., an ERP/AI rollout), invoke the skills in sequence:
   * **Step 1 (`kahneman-decision-auditor`):** Stress-test the business case ROI and timeline against System 1 biases.
   * **Step 2 (`rock-change-architect`):** Map employee and departmental resistance across the 5 SCARF social domains.
   * **Step 3 (`cialdini-pitch-optimizer`):** Craft the executive sponsor pitch and user adoption messaging.
   * **Step 4 (`crucial-dialogue-coach`):** Script the difficult 1-on-1 conversations with resistant department heads.

---

## The 4 Behavioral Skills Matrix

| Skill Folder | Author & Core Text | Analytical Lens | Primary MBA / MIS Use Cases | Included Deliverable Template |
| :--- | :--- | :--- | :--- | :--- |
| **`skills/rock-change-architect/`** | **David Rock**<br>*Good with Humans* | **Social Neuroscience**<br>(SCARF Threat & Reward Model) | ERP/AI implementation, M&A cultural integration, reorgs, cross-functional leadership | `templates/scarf-change-audit.md` |
| **`skills/kahneman-decision-auditor/`** | **Daniel Kahneman**<br>*Thinking, Fast and Slow* | **Behavioral Economics**<br>(System 1 Biases & Outside View) | M&A valuation, cap-ex approvals, vendor selection, case competition stress-testing | `templates/premortem-bias-audit.md` |
| **`skills/cialdini-pitch-optimizer/`** | **Robert Cialdini**<br>*Influence* | **Persuasion Psychology**<br>(7 Levers of Ethical Compliance) | Investor pitch decks, B2B/SaaS sales emails, executive buy-in proposals, product launches | `templates/persuasion-matrix.md` |
| **`skills/crucial-dialogue-coach/`** | **Kerry Patterson et al.**<br>*Crucial Conversations* | **High-Stakes Communication**<br>(Pool of Shared Meaning & STATE) | Salary/offer negotiation, co-founder conflict, missed sprint deadlines, boardroom pushback | `templates/dialogue-script-builder.md` |

---

## Repository Structure

```text
mba-mis-behavioral-skills/
├── README.md
└── skills/
    ├── rock-change-architect/
    │   ├── SKILL.md
    │   └── templates/
    │       └── scarf-change-audit.md
    ├── kahneman-decision-auditor/
    │   ├── SKILL.md
    │   └── templates/
    │       └── premortem-bias-audit.md
    ├── cialdini-pitch-optimizer/
    │   ├── SKILL.md
    │   └── templates/
    │       └── persuasion-matrix.md
    └── crucial-dialogue-coach/
        ├── SKILL.md
        └── templates/
            └── dialogue-script-builder.md
```

---

## Installation & Usage in Claude

### Option A: Claude Code / Project Skills Directory
1. Unzip `mba-mis-behavioral-skills.zip` or clone this repository from GitHub.
2. Copy the folders inside `skills/` into your Claude skills directory:
   * **Global (all projects):** `~/.claude/skills/`
   * **Project-specific (MBA/MIS workspace):** `.claude/skills/`
3. Verify that each folder contains `SKILL.md` at its root (`~/.claude/skills/rock-change-architect/SKILL.md`).

### Option B: Claude.ai (Web / Desktop Custom Skills Upload)
1. Zip any individual skill folder (e.g., `rock-change-architect/`) so that `SKILL.md` sits at the top level of the archive.
2. Open **Claude Settings → Capabilities → Skills → Upload Skill** and upload the archive.

---

## Example Prompts to Trigger Each Skill

* **Triggering David Rock (`rock-change-architect`):**
  > *"We are rolling out an AI-assisted ticketing workflow to 120 IT support analysts next month, and senior engineers are pushing back. Run a SCARF change audit and give me a mitigation plan."*
* **Triggering Daniel Kahneman (`kahneman-decision-auditor`):**
  > *"Audit our MBA case competition recommendation to acquire a regional logistics firm for $45M. Identify System 1 cognitive biases and run a Pre-Mortem."*
* **Triggering Robert Cialdini (`cialdini-pitch-optimizer`):**
  > *"Rewrite this cold outreach email to VPs of Supply Chain pitching our predictive inventory SaaS using Cialdini's persuasion levers."*
* **Triggering Crucial Conversations (`crucial-dialogue-coach`):**
  > *"Help me script a 1-on-1 with our lead data engineer who keeps bypassing QA protocols before production releases, without triggering defensiveness."*

---

## Combining with Other GitHub MBA & Consulting Skills

Most public MBA and consulting skill repositories focus on **analytical rigor** (strategy frameworks, financial modeling, issue trees). This repository complements them by adding the **Human Execution & Behavioral Layer**—ensuring your recommendations survive cognitive biases, stakeholder resistance, and high-stakes conversations.

### Recommended Ecosystem Stack

| Layer | Recommended GitHub Repositories | Role in Daily Consulting |
| :--- | :--- | :--- |
| **1. Problem Framing & Structure** | `yoichiojima-2/consultant`, `andreworia/claude-consulting-skills` | MECE, SCQ, Issue Trees, Pyramid Principle, executive storytelling |
| **2. Domain & Quantitative Analysis** | `deepmehtaji/mba-skills`, `abinauv/business-consulting`, `fzfclee/consulting-skills` | Strategy, finance (DCF/ROI), market sizing, SWOT, Porter's 5 Forces |
| **3. Multi-Agent Orchestration** | `averma416/consulting-gauntlet` | Parallel specialist agents + Critical Review + Senior Consultant synthesis |
| **4. Behavioral & Human Execution** | **`mba-mis-behavioral-skills` (This Repo)** | Pre-Mortem bias audit, SCARF change management, Cialdini persuasion, Crucial Conversations |

### Daily Business & IS/IT Consulting Workflow

```mermaid
flowchart TD
    A["Client / Business Problem"] --> B["1. Problem Framing<br/>(yoichiojima-2/consultant &<br/>andreworia/claude-consulting-skills)"]
    B --> C["2. Quantitative & Strategy Analysis<br/>(deepmehtaji/mba-skills &<br/>abinauv/business-consulting)"]
    C --> D{"3. Behavioral Stress-Test<br/>(mba-mis-behavioral-skills)"}

    D -->|"Stress-test ROI & timeline"| E["kahneman-decision-auditor<br/>(Pre-Mortem & Bias Audit)"]
    E -->|"Map stakeholder & IT resistance"| F["rock-change-architect<br/>(SCARF Change Audit)"]
    F -->|"Craft sponsor & user buy-in"| G["cialdini-pitch-optimizer<br/>(7 Persuasion Levers)"]
    G -->|"Script difficult 1-on-1s"| H["crucial-dialogue-coach<br/>(STATE Dialogue Script)"]

    H --> I["4. Executive Delivery<br/>(Pyramid Principle + Actionable Roadmap)"]
```

### Quick Mix-and-Match Playbooks

* **ERP / AI System Rollout (IS/IT):** Start with `abinauv/business-consulting` (Digital Transformation) + `fzfclee/consulting-skills` (RACI Matrix) → run `kahneman-decision-auditor` on timeline estimates → run `rock-change-architect` for user adoption → use `crucial-dialogue-coach` for resistant department heads.
* **M&A or Cap-Ex Business Case (MBA/Finance):** Build the model with `deepmehtaji/mba-skills` (MBA Finance) → stress-test assumptions with `kahneman-decision-auditor` → structure the board deck with `yoichiojima-2/consultant` (Pyramid Principle) + `cialdini-pitch-optimizer`.
* **Client Pitch / SaaS Proposal:** Frame the problem with `andreworia/claude-consulting-skills` (SCQ) → quantify value with `fzfclee/consulting-skills` (Cost-Benefit / Break-even) → optimize the pitch with `cialdini-pitch-optimizer`.

---

## License
MIT License — Free for academic, consulting, and commercial use.
