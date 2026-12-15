# LM7 — PowerShell Logic, Conditionals, and Loops

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1–LM6, you learned to discover commands, retrieve and store information, develop scripts, investigate objects, organize information, and filter administrative results.

In this module, you will use conditional statements to control script behavior and loops to process collections. You will combine these skills with your previous learning to develop reusable administrative automation, investigate multiple execution paths, and verify results.

You will first develop a local Windows Service Monitoring Solution through guided practice. You will then independently apply these concepts to an Azure VM Health Monitoring Solution during the Capstone Project Build Sprint. Your sprint solution will become the working foundation for LM8.

**Evaluate → Decide → Repeat**

## Technical Skills

- Evaluate comparison expressions and predict Boolean results.
- Construct conditional statements using `if`, `elseif`, and `else`.
- Explain condition order and mutually exclusive execution paths.
- Distinguish filtering from conditional execution.
- Process collections using `foreach` loops.
- Access properties of the current object and use string interpolation.
- Integrate variables, pipelines, property selection, filtering, and automated decisions.
- Retrieve and interpret Azure VM power state information.
- Recognize the limitations of power state monitoring.
- Perform controlled testing, live testing, and regression verification.
- Develop readable, reusable, read-only administrative reports.
- Review working and staged changes and preserve meaningful Git revisions.
- Independently verify and test AI-assisted recommendations.

## Module Activities

Complete guided practice before beginning the Capstone Sprint. Review lecture materials and assessment requirements in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Develop a Windows Service Monitoring Solution, investigate conditions and loops, test multiple execution paths, and preserve meaningful script revisions. |
| [Capstone Project Build Sprint](pi-lm7-sprint.md) | Independently develop a working Azure VM monitoring baseline, document technical decisions and testing, and implement a verified improvement. |

After completing the sprint, review the Capstone Preparation readiness checkpoint in Canvas before continuing development in LM8.

## Before You Begin

- Complete LM1–LM6 and review your previous technical documentation.
- Review your LM5 `vm-report.ps1` and LM6 `vm-status-report.ps1` scripts. Preserve both original files.
- Verify access to your assigned Windows development VM, personal GitHub repository, and Notion knowledge base.
- Use PowerShell 7 and Visual Studio Code in your approved development environment.
- Verify your repository location and synchronize existing work safely before making changes.
- Review the Lab Environment Configuration & Credentials page in Canvas.
- For the sprint, verify Azure PowerShell command availability and your authorized Azure context.

> [!NOTE]
> Guided practice uses local Windows services and does not require Azure authentication. The Capstone Sprint requires authorized Azure access for live testing. LM7 has no separate graded reading practice; use PowerShell Help and technical documentation throughout development.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `Get-Command` | Discovers available commands. |
| `Get-Help about_If` | Investigates conditional statement syntax and behavior. |
| `Get-Help about_Foreach` | Investigates foreach loop syntax and behavior. |
| `Get-Help about_Comparison_Operators` | Investigates comparison operators. |
| `Get-Member` | Investigates object types, properties, and methods. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Service` | Retrieves local Windows service objects. |
| `Get-AzContext` | Displays the current Azure context for private verification. |
| `Get-AzVM -Status` | Retrieves Azure VM information including status information. |
| `Select-Object` | Selects properties or a subset of objects. |
| `Where-Object` | Filters objects based on a condition. |
| `Write-Output` | Writes objects or messages to the success output stream. |
| `@(...)` | Collects results into an array for consistent collection handling. |
| `.Count` | Retrieves the number of items in an array. |
| `$($object.Property)` | Evaluates a property expression inside an expandable string. |

If local Help is incomplete, consult official PowerShell documentation.

### Comparison and Conditional Execution

**Table: Comparison Operators**

| Operator | Purpose |
| --- | --- |
| `-eq` | Equal to |
| `-ne` | Not equal to |
| `-gt` | Greater than |
| `-ge` | Greater than or equal to |
| `-lt` | Less than |
| `-le` | Less than or equal to |
| `-and` | Both conditions must be true |
| `-or` | At least one condition must be true |

A comparison expression evaluates a condition. A conditional statement determines which instructions execute.

```powershell
$value = 8
$value -gt 5

if ($value -gt 5) {
    Write-Output 'Above threshold'
}
elseif ($value -eq 5) {
    Write-Output 'At threshold'
}
else {
    Write-Output 'Below threshold'
}
```

Only the first matching branch of an `if`/`elseif`/`else` structure executes. The `else` branch handles remaining cases.

### Collection Processing

```powershell
$numbers = 2, 5, 8

foreach ($number in $numbers) {
    if ($number -gt 5) {
        Write-Output $number
    }
}
```

`$numbers` is the collection; `$number` represents the current item. Predict the number of iterations and the output before executing the example.

### Filtering Versus Decisions

`Where-Object` selects matching objects. Conditional statements determine which instructions execute. A `foreach` loop repeats instructions for individual collection items. These techniques can work together within a report, but they serve different purposes.

> [!TIP]
> Investigate actual object properties and values before developing conditions. Use your guided practice and previous scripts as references rather than copying a complete solution.

## Testing and Verification

A script that executes without errors may still produce incorrect results.

**Table: Test Table**

| Testing Approach | Purpose |
| --- | --- |
| Controlled testing | Evaluate logic using temporary sample inputs, including states not present in the environment. |
| Live testing | Verify the completed script against actual administrative information. |
| Regression verification | Repeat relevant tests after a change to confirm previous functionality still works. |

Document the input, expected result, actual result, pass/fail status, and relevant observations. Clearly distinguish controlled inputs from actual resource information.

> [!IMPORTANT]
> VM power state does not establish operating system health, application availability, or security posture. A stopped or deallocated VM may be intentionally unavailable. Missing or unrecognized information requires investigation. Never modify resources simply to produce a particular test result.

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git status` | Displays working tree and staging status. |
| `git pull` | Retrieves and integrates remote changes. |
| `git diff` | Reviews unstaged tracked changes. |
| `git add` | Stages selected changes. |
| `git diff --staged` | Reviews staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git log --oneline` | Displays concise commit history. |
| `git log --oneline -- LM8/vm-health-monitor.ps1` | Displays the capstone script history when run from the repository root. |
| `git push` | Sends local commits to the remote repository. |

**Develop → Test → Review → Stage → Commit → Push → Verify**

Preserve meaningful tested revisions. Record the working baseline and final sprint script commit identifiers in your capstone notes so that you can compare future improvements against your LM7 solution.

## Documentation and Submission

Use your personal GitHub repository to preserve scripts, technical investigations, planning, testing evidence, development decisions, and revision history.

Your student repository will contain the following new files:

```text
LM7/
├── guided-practice.md
└── automation-practice.ps1
LM8/
├── vm-health-monitor.ps1
├── capstone-plan.md
└── capstone-notes.md
```

These are student-created deliverables, not files to download from the instructor repository. Although the sprint takes place in LM7, the Azure capstone files belong in LM8 because development continues there. Keep your local Windows guided practice separate from the Azure project.

Update your personal repository's root README to describe your LM7 learning and link to your capstone development notes.

Use your Notion knowledge base to maintain conceptual notes, command references, and your Capstone Reflection:

```text
PowerShell Intro/
└── LM7/
    ├── Notes
    ├── Commands
    └── Reflections/
        └── Capstone Reflection
```

Refer to Canvas for the worksheet, submission instructions, grading criteria, deadlines, assignment-specific AI usage expectations, and readiness checkpoint.

> [!WARNING]
> Use read-only operations during monitoring and testing. Never publish credentials, tokens, tenant or subscription identifiers, confidential service names, or protected environment information in documentation or AI prompts. If access is blocked, document the issue and contact your instructor rather than fabricating results.

> [!IMPORTANT]
> When finished working in Azure, save and push your work, follow the approved course shutdown and deallocation procedure, and verify your VM status in the Azure portal. Do not incorporate resource modifications into your monitoring script.

## Key Takeaway

Professional automation combines reliable information retrieval, meaningful decisions, repetitive processing, verified functionality, and maintainable documentation.

In LM6, you answered **Which objects meet my requirements?** In LM7, you answer **What should my script do when a condition is satisfied, and how can I repeat that decision reliably?** In LM8, you will build upon your verified working baseline to integrate and refine your final automation solution.
