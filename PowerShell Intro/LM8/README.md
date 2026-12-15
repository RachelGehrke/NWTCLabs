# LM8 — Final Capstone: Integrate and Automate

[← Return to PowerShell Intro](../README.md) | [Review LM7](../LM7/README.md)

## Overview

Throughout PowerShell Intro, you have progressed from discovering individual commands to developing administrative automation. During LM7, you established a working Azure VM monitoring solution using variables, objects, pipelines, filtering, loops, and conditional logic.

In LM8, you will independently extend, refine, test, document, and deliver that solution. Your completed project should provide meaningful administrative information and be understandable to another authorized administrator.

**Integrate → Validate → Deliver**

This module is an independent capstone work period. There are no new lecture materials, guided practice activities, or reading assignments. Use previous course resources, PowerShell Help, and official technical documentation to support your development.

## Technical Skills

- Independently discover commands and investigate parameters and object properties.
- Retrieve and interpret authorized Azure VM information.
- Store and reuse original collections, filtered results, and summary values.
- Integrate pipelines, property selection, filtering, loops, and conditional logic.
- Expand administrative metadata and verify its accuracy.
- Communicate power state classifications through readable, color-coded output.
- Develop accurate monitoring summaries and reconcile classification counts.
- Perform controlled, live, regression, and acceptance testing.
- Independently evaluate and verify AI-assisted improvements.
- Preserve meaningful Git revision history and deliver maintainable documentation.

## Module Activities

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Final Capstone: Azure VM Health Monitoring Solution](pi-lm8-capstone.md) | Complete the seven development phases, verify requirements R1–R9, and deliver your completed project. |
| [LM7 Capstone Sprint](../LM7/pi-lm7-sprint.md) | Reference your existing development baseline, previous requirements, and testing approach. |

Review the Final Capstone Overview, submission assignments, and Course Completion Checklist in Canvas. The technical instructions are the primary reference for implementation and testing requirements.

## Before You Begin

- Review your LM7 sprint solution and Capstone Preparation readiness checkpoint.
- Identify your final LM7 script commit and preserve your existing development history.
- Verify access to your approved Windows development environment, PowerShell 7, VS Code, Git, GitHub, and Notion.
- Review the Lab Environment Configuration & Credentials page in Canvas.
- Verify Azure PowerShell command availability and authorized Azure context.
- Review your project plan, existing testing evidence, and remaining requirements.
- Review the complete capstone instructions and applicable Canvas AI expectations.

> [!IMPORTANT]
> Continue developing your existing LM7 solution. Do not discard your previous work or rewrite your Git history. If access is blocked, document the issue, continue appropriate local investigations, and contact your instructor.

## Capstone Development Roadmap

**Table: Development Roadmap**

| Phase | Focus | Validation goal |
| --- | --- | --- |
| 1. Review and Validate the Existing Solution | Baseline, plan, existing tests | Establish a traceable working starting point. |
| 2. Expand Administrative Information | Resource group, creation time, provisioning state | Verify metadata or document unavailable information. |
| 3. Improve Report Presentation | Heading, date, sections, labels, colors | Communicate results clearly without unsupported health claims. |
| 4. Develop the Monitoring Summary | Total and classification counts | Verify each classification and reconcile totals. |
| 5. Perform Final Testing and Verification | Controlled, live, regression, acceptance tests | Document evidence for R1–R9. |
| 6. Finalize Professional Documentation | Plan, notes, project README, AI documentation | Make the solution understandable and maintainable. |
| 7. Deliver the Completed Solution | Git history, remote files, accessibility | Establish a verified final project version. |

Complete meaningful improvements incrementally. Test and document throughout development rather than postponing verification until the end.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `Get-Command` | Discovers available commands. |
| `Get-Help` | Investigates command syntax, parameters, and examples. |
| `Get-Help about_If` | Reviews conditional statements. |
| `Get-Help about_Foreach` | Reviews collection processing. |
| `Get-Member` | Investigates actual object types, properties, and methods. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-AzContext` | Verifies the current Azure context privately. |
| `Get-AzVM -Status` | Retrieves Azure VM information including status information. |
| `Get-AzVM` | Retrieves VM information for additional metadata investigation. |
| `Select-Object` | Selects relevant properties or objects. |
| `Where-Object` | Filters objects using a condition. |
| `if`, `elseif`, `else` | Determines which instructions execute. |
| `foreach` | Processes individual items in a collection. |
| `@(...)` and `.Count` | Support consistent array handling and item counts. |
| `Write-Output` | Writes objects or messages to the success output stream. |
| `Write-Host` | Displays host-oriented messages; investigate color parameters and terminal behavior. |

These commands are reference points, not a complete implementation. Investigate actual command behavior and object properties before choosing an approach. If local Help is incomplete, consult official technical documentation.

### Review Previous Technical Skills

**Table: Technical Skills**

| Module | Development focus | Reference |
| --- | --- | --- |
| LM1 | Discover and Retrieve | [PowerShell foundations](../LM1/README.md) |
| LM2 | Store and Reuse | [Variables](../LM2/README.md) |
| LM3 | Build and Maintain | [Professional workflow](../LM3/README.md) |
| LM4 | Understand and Examine | [Objects and properties](../LM4/README.md) |
| LM5 | Transform and Organize | [Pipeline and selection](../LM5/README.md) |
| LM6 | Filter and Refine | [Filtering and comparisons](../LM6/README.md) |
| LM7 | Decide and Repeat | [Logic, conditionals, and loops](../LM7/README.md) |
| LM8 | Integrate and Automate | [Final capstone instructions](pi-lm8-capstone.md) |

## Monitoring Scope and Limitations

The project retains the name Azure VM Health Monitoring Solution, but it monitors power state and administrative metadata rather than overall system health.

**Table: Capstone Scope**

| Classification | Interpretation |
| --- | --- |
| Running | VM is reported as running; this does not establish application or operating system health. |
| Stopped | VM is reported as stopped; review if unexpected. |
| Deallocated | VM is reported as deallocated; review if unexpected. |
| Missing or unrecognized | Available information does not support a known classification; investigate further. |

Provisioning state is distinct from power state. Investigate actual metadata availability and report unavailable information honestly.

> [!WARNING]
> Keep the monitoring script read-only. Never start, stop, restart, deallocate, or delete Azure resources to produce particular test conditions.

### Summary Verification

The overall monitoring summary must represent the original VM collection, not just the filtered subset. Each VM must receive exactly one appropriate classification. The sum of the four classification counts must equal the number of evaluated VMs.

Matching totals alone do not prove that individual classifications are correct. Verify both. Distinguish a successful empty retrieval from an unsuccessful retrieval; do not present a retrieval failure as a valid zero-VM report.

## Testing and Verification

**Table: Capstone Testing**

| Testing approach | Purpose |
| --- | --- |
| Controlled testing | Evaluate the same classification and counting logic with known inputs, including missing states and different collection sizes. |
| Live testing | Verify the completed solution against actual authorized Azure information. |
| Regression testing | Repeat relevant previous tests after meaningful changes. |
| Final acceptance testing | Document evidence against all nine functional requirements. |

Record actual inputs, expected behavior, observed results, pass/fail/blocked status, corrections, and retesting. Clearly distinguish controlled inputs from live data. Consult the capstone instructions for the complete required test coverage.

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git status` | Reviews working tree and staging status. |
| `git diff` | Reviews unstaged tracked changes. |
| `git add` | Stages selected changes. |
| `git diff --staged` | Reviews staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git log --oneline` | Displays concise commit history. |
| `git log --oneline -- LM8/vm-health-monitor.ps1` | Reviews capstone script history from the repository root. |
| `git push` | Sends local commits to the remote repository. |

**Develop → Test → Review → Stage → Commit → Push → Verify**

Preserve the LM7 baseline and meaningful LM8 revisions. Record the final script commit identifier in your development notes and verify the remote repository after pushing.

## Documentation and Submission

Your personal course repository should contain the following completed project files:

```text
LM8/
├── vm-health-monitor.ps1
├── capstone-plan.md
├── capstone-notes.md
├── README.md
└── ai-usage.md
```

| File | Purpose |
| --- | --- |
| `vm-health-monitor.ps1` | Completed, verified monitoring solution. |
| `capstone-plan.md` | Updated project purpose, scope, functionality, and testing approach. |
| `capstone-notes.md` | Preserved LM7 evidence and LM8 development, testing, and delivery documentation. |
| `README.md` | Project-specific documentation for another administrator. |
| `ai-usage.md` | Consolidated AI investigations, verification, implementation decisions, and testing. |

The first three files continue from LM7; the final two are created during LM8. These are student-created deliverables, not downloadable instructor files. Your project README is separate from this instructor module README and your personal course repository's root README.

Update your personal root README to describe your completed capstone and link to `LM8/README.md`.

Maintain your personal Notion knowledge base:

```text
PowerShell Intro/
└── LM8/
    ├── Notes
    ├── Commands
    └── Reflections/
        └── Capstone Reflection
```

Use Notes and Commands for technical references and the reflection for cumulative learning. Refer to Canvas for submission URLs, grading criteria, deadlines, assignment-specific AI permissions, and course completion requirements.

### Responsible Technical Development

**Ask → Examine → Verify → Test → Evaluate → Document**

Independently verify AI-assisted recommendations for color-coded reporting and monitoring summaries. Document actual prompts, recommendations, evidence, decisions, and testing in your AI usage documentation. Do not publish credentials, tokens, tenant or subscription identifiers, resource identifiers, or confidential environment information in project files or AI prompts.

> [!IMPORTANT]
> Before finishing, verify that your work is saved and pushed, instructor access is available, and important documentation remains accessible outside your development VM. Follow approved shutdown and deallocation procedures separately from your read-only monitoring script. Do not delete course infrastructure without authorization.

## Key Takeaway

In LM1, you began by asking **What can this command do?** In LM8, you answer **How can I combine what I know to develop, verify, and deliver a useful administrative solution?**

Professional automation is not simply a script that executes. It is a solution with a meaningful purpose, accurate results, verified behavior, clear limitations, and maintainable documentation.

Preserve your portfolio and knowledge base as a foundation for PowerShell Intermediate and continued technical learning.

**Integrate → Validate → Deliver**
