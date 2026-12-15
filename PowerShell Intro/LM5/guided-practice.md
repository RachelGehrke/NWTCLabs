# LM5 Guided Practice: PowerShell Pipeline and Information Selection

[Return to LM5 overview](README.md)

## Overview

In LM4, you investigated the information available within PowerShell objects. In LM5, you will connect commands, select useful properties, and organize information into reusable administrative reports.

Follow along with your instructor or complete these activities independently. Predict results before executing commands and compare your predictions with actual observations.

**Estimated time:** 75–100 minutes of active practice, integrated with the lecture; excludes unexpected access troubleshooting.

## Learning Objectives

- Explain how objects move through the PowerShell pipeline.
- Construct pipelines containing multiple commands.
- Discover and select useful properties with `Get-Member` and `Select-Object`.
- Compare original objects with selected objects.
- Store and reuse original objects and selected pipeline results.
- Investigate Azure VM information and plan an administrative report.
- Develop, test, improve, and preserve a reusable local inventory script.
- Evaluate AI-generated technical claims and recommendations using evidence.

## Before You Begin

- Complete LM4 and use your assigned Windows development VM.
- Open your existing cloned course repository in VS Code with a PowerShell 7 terminal.
- Review the approved Azure authentication and VM management procedures in Canvas.
- Use read-only commands for system and Azure investigations. Do not modify cloud resources.
- Create `LM5/guided-practice.md` in your personal repository and document findings as you work. Create the LM5 directory if needed.

> [!WARNING]
> Do not publish credentials, tokens, account details, tenant or subscription IDs, confidential resource names, or sensitive paths. Sanitize representative results before committing them or sharing information with AI tools.

## Activity 1: Prepare Your Workspace

From the repository root, run:

```powershell
$PSVersionTable
Get-Location
git status
```

Confirm PowerShell 7 and the correct repository. Preserve outstanding work before synchronizing. If your working tree is clean, run `git pull`. If conflicts occur, stop and consult your instructor; do not force push or discard work.

Review LM4:

```powershell
$currentDate = Get-Date
$currentDate | Get-Member
$currentDate.Year
```

Record the object type, the property accessed, and the difference between investigating a property and retrieving its value.

### Checkpoint

- [ ] I have verified my workspace and can explain the difference between an object and a property value.

## Activity 2: Investigate Pipeline Behavior

Run these commands separately:

```powershell
Get-Process
Get-Process | Get-Member
```

Identify the command that produces objects and the command that receives them. Record the object type and two useful properties discovered through `Get-Member`.

Investigate the next command before using it:

```powershell
Get-Command Select-Object
Get-Help Select-Object -Parameter Property
Get-Help Select-Object -Examples
```

If local Help is incomplete, consult the [official Select-Object documentation](https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/select-object).

Document one useful finding about property selection. Explain why commands must support the relevant pipeline input rather than assuming any two commands can be connected.

### Checkpoint

- [ ] I can identify the producer and receiver in a pipeline and use Help to investigate a receiving command.

## Activity 3: Select Useful Properties

Predict the difference between the following results, then execute them:

```powershell
Get-Process
Get-Process | Select-Object ProcessName
Get-Process | Select-Object ProcessName, Id
```

Compare the displayed information. Record a few representative rows, not the complete process inventory.

Use `Get-Process | Get-Member` to discover another useful property. Construct your own pipeline that selects `ProcessName`, `Id`, and your chosen property. Execute it and explain why the additional information might help an administrator.

> [!NOTE]
> Selecting properties creates new objects containing the requested information. It does not change the running processes or merely hide columns in the original objects.

### Checkpoint

- [ ] I can independently discover a property and construct a pipeline selecting multiple properties.

## Activity 4: Investigate Selected Objects

Predict whether the following commands will report the same object type and members:

```powershell
Get-Date | Get-Member
Get-Date | Select-Object Day, Month, Year | Get-Member
```

Run both commands. Record the original and selected type names, three selected properties, and one original property that is no longer available on the selected object.

Now execute:

```powershell
Get-Date | Select-Object Day, Month, Year
```

Discover two additional date properties using `Get-Member`. Construct and execute a pipeline selecting those two properties. Record your prediction, actual results, and one potential administrative use.

Explain the role of each stage in this pipeline:

```powershell
Get-Process |
    Select-Object ProcessName, Id |
    Get-Member
```

Why does the final command display member information instead of a process inventory? Why would you normally omit it from the finished report?

> [!TIP]
> `Select-Object` selects information; formatting commands such as `Format-Table` control presentation. Formatting commands are not required in this practice.

### Checkpoint

- [ ] I can explain how property selection changes resulting objects and why pipeline order matters.

## Activity 5: Store and Reuse Pipeline Results

Store original process objects:

```powershell
$processes = Get-Process
$processes | Select-Object ProcessName, Id
$processes | Select-Object ProcessName, CPU
```

Store a selected report using the same original objects:

```powershell
$processReport = $processes |
    Select-Object ProcessName, Id

$processReport
$processes | Get-Member
$processReport | Get-Member
```

Compare the object types and available properties. Identify one property retained in `$processes` but not in `$processReport`.

Create a second report variable from `$processes` using a different useful property combination. Display the result and investigate its members.

Document which approach you would use for several different reports and which you would use to retain a focused set of report values.

> [!NOTE]
> Storing original process objects retains access to their members, but some process properties can change or become unavailable as processes run or exit. Do not assume every stored object is a frozen snapshot.

### Checkpoint

- [ ] I can store original objects and selected results and explain the benefits of each approach.

## Activity 6: Investigate Azure Objects and Plan a Report

Verify command availability:

```powershell
Get-Command Get-AzVM
Get-Command Connect-AzAccount
Get-Command Get-AzContext
```

If a command is missing, follow the approved course environment instructions rather than reinstalling modules automatically.

Use the approved authentication procedure if needed. Verify your active context privately:

```powershell
Get-AzContext
```

Confirm that the context matches your assigned environment before continuing. If it does not, stop and follow course guidance.

Investigate VM objects:

```powershell
Get-AzVM | Get-Member
```

Identify three available properties that could be useful for inventory. Explain why each might be relevant. Record property names and descriptions, not confidential resource values.

If no VM objects are returned, verify context and assigned access. Document the issue and request assistance; do not create resources to obtain sample data.

### Plan a local administrative report

Imagine a manager requests an inventory of Windows services. Investigate the available command and members:

```powershell
Get-Command Get-Service
Get-Help Get-Service
Get-Service | Get-Member
```

Identify the administrative question, retrieval command, two or three useful properties, and a method for verifying the proposed report. Record your plan; you do not need to implement this service report here.

> [!IMPORTANT]
> The operational lab will require you to independently develop an Azure VM inventory report. This activity prepares you to plan it without providing the finished solution.

### Checkpoint

- [ ] I have investigated Azure VM properties (or documented an access blocker) and planned a report around an administrative need.

## Activity 7: Develop and Improve a Pipeline Script

Create `LM5/pipeline-demo.ps1` in your personal repository. Begin with:

```powershell
# Pipeline demonstration report

$reportDate = Get-Date
$processes = Get-Process

Write-Output "Process Inventory Report"
Write-Output $reportDate

$processes |
    Select-Object ProcessName, Id
```

Predict the output, save the script, and run it from the repository root:

```powershell
.\LM5\pipeline-demo.ps1
```

Verify that the report contains a heading, generation date, and selected process information. Record representative results. If execution fails, investigate the error and retest.

Preserve your working baseline:

```powershell
git add LM5/pipeline-demo.ps1
git diff --cached
git commit -m "Create initial pipeline demonstration script"
```

### Independently improve the report

Investigate process members in your terminal using `Get-Process | Get-Member`. Select an additional useful property, explain your choice, modify the script, and predict and test the revised output.

```powershell
git add LM5/pipeline-demo.ps1
git diff --cached
git commit -m "Add useful property to process inventory report"
```

### AI investigation: Understand the pipeline

Use an approved AI tool with a prompt such as:

> Explain the PowerShell pipeline to a beginner. Explain how objects move between commands and how Select-Object changes the resulting information. Include a safe, read-only example.

Identify one specific claim. Verify it using Help or official documentation and a safe PowerShell test. Classify it as Supported, Incomplete, Incorrect, or Not yet verified. Record the claim, evidence, classification, and reasoning.

### AI investigation: Improve the script

Use a prompt such as:

> Suggest one improvement to a beginner-level PowerShell process inventory report. Use only read-only commands, variables, basic pipelines, Select-Object, and simple output statements. Do not use loops, conditionals, custom objects, or calculated properties.

Evaluate the recommendation before implementing it:

1. Explain what the proposed improvement does and whether it meets the report's purpose.
2. Verify the functionality using Help, official documentation, or a safe test.
3. Implement a suitable improvement, predict its behavior, and test the script again.
4. If the recommendation is inappropriate, explain why and request a suitable alternative or develop your own improvement.
5. Document the recommendation, decision, evidence, and actual results. Do not invent errors or claim an improvement was successful without testing it.

Commit the tested improvement using a meaningful commit message. Review your history:

```powershell
git log --oneline -5
git push
```

Verify that the script and its meaningful revisions are visible on GitHub.

> [!WARNING]
> Never submit sensitive environment details to an AI tool. Do not execute unfamiliar commands simply because an AI tool recommends them.

### Checkpoint

- [ ] I have developed and tested a working local report, preserved meaningful revisions, and independently evaluated AI assistance.

## Activity 8: Document and Preserve Your Work

Organize `LM5/guided-practice.md` using these headings:

- Workspace and LM4 Review
- Pipeline Behavior and Help Investigation
- Property Selection
- Original and Selected Object Comparison
- Stored Pipeline Results
- Azure Object Investigation and Report Planning
- Pipeline Script Development and Testing
- AI Investigation and Verification
- What I Learned
- Sources

Include commands in fenced PowerShell code blocks, representative sanitized results, predictions and observations, and explanations in your own words. Link your script using `[Pipeline Demonstration Script](pipeline-demo.ps1)`. Record the AI tool, prompts, claims, recommendations, verification evidence, and sources used.

Review and preserve your documentation:

```powershell
git status
git add LM5/guided-practice.md
git diff --cached
git commit -m "Document LM5 guided pipeline investigations"
git push
git status
```

Verify the documentation and relative script link on GitHub.

Update your Notion knowledge base:

```text
PowerShell Intro
└── LM5
    ├── Notes
    ├── Commands
    └── Reflections
```

Record pipeline concepts, original versus selected objects, and useful command examples. Consider how property selection supports administrative reporting. A separate formal lab reflection is completed later.

When finished using your Azure VM, follow the approved shutdown and deallocation procedure in Canvas.

### Checkpoint

- [ ] My technical findings and script are available in GitHub, my conceptual notes are in Notion, and I have followed the VM shutdown instructions when finished.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| Pipeline produces no results | Test the first command independently and verify that it returns objects. |
| Selected property is blank | Verify the property name with Get-Member; determine whether the value is populated. |
| Expected original property is missing | Investigate whether the variable contains selected rather than original objects. |
| Report displays member definitions | Check whether Get-Member is the final pipeline stage. |
| Process property becomes unavailable | Retrieve current process objects and investigate again. |
| Azure cmdlet unavailable | Follow approved environment setup and module troubleshooting instructions. |
| Azure context incorrect or VM list empty | Verify assigned access privately and seek assistance if necessary. |
| Script not found or blocked | Check location, filename, and approved execution policy guidance; do not bypass controls. |
| Git synchronization fails | Review git status and the error; preserve local work and seek assistance. |
| AI suggestion exceeds current skills | Explain why it is unsuitable and request a constrained alternative. |

## Completion Checklist

- [ ] Workspace verified and previous concepts reviewed.
- [ ] Pipeline behavior and Select-Object investigated using Help.
- [ ] Useful properties independently selected.
- [ ] Original and selected object types compared.
- [ ] Multi-stage pipelines investigated.
- [ ] Original and selected results stored and reused.
- [ ] Azure VM properties investigated or access blocker documented.
- [ ] Local administrative report planned.
- [ ] Pipeline script developed, tested, improved, and committed in meaningful stages.
- [ ] AI claim and recommendation evaluated using evidence.
- [ ] GitHub documentation and Notion notes completed.
- [ ] VM deallocated when finished.

## Next Steps

Return to Canvas for the LM5 operational lab and assessment requirements. You will independently apply these techniques to an Azure VM inventory report. Review feedback from your Midterm Reality Check when available and follow through on your action plan.

## Key Takeaway

A useful administrative report begins with a question. Retrieve the relevant objects, investigate their available information, select useful properties, and organize the results into a tested, reusable solution.

**Retrieve → Select → Organize**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Added selected-object comparisons, multi-stage pipelines, stored report results, Azure context verification, incremental script development, and AI verification checkpoints. |
