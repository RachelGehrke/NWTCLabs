# LM6 — Filtering and Comparison Operations

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1–LM5, you learned to discover commands, retrieve information, store objects, develop scripts, investigate properties, and organize information using pipelines.

In this module, you will evaluate conditions and identify objects that satisfy specific administrative requirements. You will use comparison operators, Where-Object, compound conditions, and property selection to develop focused administrative reports. You will also verify filtering results and investigate unexpected or empty output.

You will apply these skills to local Windows objects, Azure virtual machine inventory and power state information, and independent administrative investigations.

**Retrieve → Filter → Refine**

## Technical Skills

- Distinguish object filtering from property selection.
- Evaluate Boolean expressions and comparison operators.
- Distinguish inclusive and exclusive comparison boundaries.
- Construct filters using simplified and script block syntax.
- Access properties of the current pipeline object using `$_`.
- Combine conditions using `-and` and `-or`.
- Combine filtering and property selection in a pipeline.
- Investigate how pipeline order affects property availability.
- Store original and filtered objects separately.
- Verify matching property values and object counts.
- Investigate unexpected or empty results.
- Retrieve Azure VM power state information and recognize its limitations.
- Develop, test, and maintain reusable administrative reports.
- Preserve meaningful script revisions using Git.
- Evaluate and verify AI-generated technical recommendations.

## Module Activities

Complete guided practice before beginning the operational lab. Review lecture materials and assigned reading in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Evaluate comparisons, filter local and Azure objects, investigate compound conditions and pipeline order, verify stored results, and develop a regional VM inventory report. |
| [Operational Lab](pi-lm6-lab.md) | Develop an Azure VM status report, investigate status-enabled objects, create complementary filters, verify results, and preserve four meaningful script revisions. |
| [Reading Practice](reading-practice.md) | Investigate local file objects, numeric comparison boundaries, compound conditions, stored results, independent administrative filtering, and AI-generated technical claims. |

## Before You Begin

- Complete LM1–LM5 and review variables, object properties, pipelines, and property selection.
- Verify access to your assigned Windows development VM, student GitHub repository, and Notion knowledge base.
- Review the Lab Environment Configuration & Credentials page in Canvas.
- Use PowerShell 7 and Visual Studio Code in your assigned development environment.
- Verify your repository location and synchronize existing work before making changes.
- Preserve your LM5 `vm-report.ps1` script.
- Verify Azure PowerShell command availability and follow the approved authentication procedure when necessary.
- Verify your assigned Azure context before retrieving VM information.
- Complete Chapter 8 — *Objects, Properties, Methods, and More* — before beginning reading practice.
- Review the course AI Usage Guide in Canvas.

> [!NOTE]
> Reading practice uses local objects and does not require Azure authentication or an additional PowerShell script.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `$PSVersionTable` | Displays PowerShell version and environment information. |
| `Get-Command` | Discovers available commands. |
| `Get-Help Where-Object -Examples` | Retrieves filtering examples. |
| `Get-Member` | Investigates object types, properties, and methods. |
| `Get-Service` | Retrieves Windows service objects. |
| `Get-Process` | Retrieves process objects. |
| `Get-ChildItem -File` | Retrieves files in the specified or current FileSystem location. |
| `Where-Object` | Returns objects that satisfy a condition. |
| `Select-Object` | Selects objects or specific properties. |
| `$_` | Represents the current object in a Where-Object script block. |
| `@(...)` | Collects output into an array, including zero or one result. |
| `$objects.Count` | Returns the number of elements when `$objects` is an array. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Command Get-AzVM` | Verifies availability of the Azure VM retrieval command. |
| `Connect-AzAccount` | Authenticates to Azure when required by the approved course procedure. |
| `Get-AzContext` | Retrieves the current Azure PowerShell context. |
| `Get-AzVM` | Retrieves Azure VM inventory information within the current context and permissions. |
| `Get-AzVM -Status` | Retrieves VM instance status information, including available power state information. |
| `Get-AzVM -Status \| Get-Member` | Investigates members of status-enabled VM objects. |
| `Write-Output` | Sends information to the success output stream. |
| `.\LM6\vm-filter-report.ps1` | Executes the guided practice script from the repository root on Windows. |
| `.\LM6\vm-status-report.ps1` | Executes the operational lab script from the repository root on Windows. |

### Comparison Operators

The following examples compare individual numeric values and return Boolean results.

**Table: Comparison Operators**

| Operator | Meaning | Example | Result |
| --- | --- | --- | --- |
| `-eq` | Equal to | `10 -eq 10` | True |
| `-ne` | Not equal to | `10 -ne 10` | False |
| `-gt` | Greater than | `10 -gt 5` | True |
| `-lt` | Less than | `10 -lt 5` | False |
| `-ge` | Greater than or equal to | `10 -ge 10` | True |
| `-le` | Less than or equal to | `10 -le 10` | True |

### Logical Operators

**Table: Logical Operators**

| Operator | Meaning | Example | Result |
| --- | --- | --- | --- |
| `-and` | Both conditions must be true | `$true -and $false` | False |
| `-or` | At least one condition must be true | `$true -or $false` | True |

### Filtering Syntax

Simplified syntax:

```powershell
Get-Service | Where-Object Status -eq 'Running'
```

Equivalent script block syntax:

```powershell
Get-Service | Where-Object { $_.Status -eq 'Running' }
```

Combine filtering and property selection:

```powershell
Get-Service |
    Where-Object Status -eq 'Running' |
    Select-Object Name, Status
```

Combine conditions using properties verified in your environment:

```powershell
Get-Service | Where-Object {
    $_.Status -eq 'Running' -and
    $_.StartType -eq 'Automatic'
}
```

> [!TIP]
> Begin with an administrative question. Retrieve objects, investigate available properties and actual values, construct a condition, and verify that the results answer your question.

> [!IMPORTANT]
> Filtering determines which objects are returned. Property selection determines which properties are included in the selected output. Preserve properties required by later pipeline stages.

### Verify Your Results

```powershell
$services = @(Get-Service)
$runningServices = @($services | Where-Object Status -eq 'Running')
$services.Count
$runningServices.Count
$runningServices | Select-Object Name, Status
```

If a filter returns no objects, investigate whether retrieval succeeded, whether the original collection contains objects, whether the required property exists, and whether the condition uses appropriate values and operators. Verify both counts and actual property values. An empty result is not automatically an error.

> [!NOTE]
> VM power state does not establish application health. A non-running VM may be intentionally stopped or deallocated. Missing status information also requires investigation. Use observed values rather than assuming that example regions or status groups exist in your environment.

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git status` | Displays working tree and staging status. |
| `git pull` | Retrieves and integrates remote changes into the local branch. |
| `git add` | Stages selected changes for the next commit. |
| `git diff --cached` | Displays staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git log --oneline` | Displays a concise commit history. |
| `git log --oneline -- LM6/vm-status-report.ps1` | Displays commit history for the lab script. |
| `git push` | Sends local commits to the remote repository. |

Develop scripts through small, meaningful changes. Test each revision, review staged changes, use descriptive commit messages, and verify your files in GitHub.

## Documentation and Submission

Use your student GitHub repository to preserve technical investigations, representative results, scripts, testing evidence, AI verification evidence, and revision history.

Your LM6 student repository will contain:

```text
LM6/
├── guided-practice.md
├── vm-filter-report.ps1
├── lm6-lab.md
├── vm-status-report.ps1
└── reading-assignment-6.md
```

These are student-created deliverables, not files to download from the instructor repository. Update your student repository's root README to reflect your LM6 work.

Use your Notion knowledge base to develop conceptual understanding, maintain command references, and reflect on troubleshooting and professional applications. Keep Lab Reflection and Reading Notes separate.

Refer to Canvas for assignment requirements, submission instructions, grading criteria, due dates, and assignment-specific AI usage expectations.

> [!WARNING]
> Use read-only commands for technical investigations. Do not modify services, files, or Azure resources to manufacture filtering results. Never publish credentials, tokens, tenant IDs, subscription IDs, sensitive filenames, paths, or protected environment information in documentation or AI prompts.

> [!IMPORTANT]
> When finished working in Azure, save and push your work, follow the approved course shutdown and deallocation procedure, and verify your VM status in the Azure portal. Do not delete resources unless instructed.

## Key Takeaway

Effective administrative filtering requires more than constructing a command that executes successfully. Investigate available information, evaluate meaningful conditions, and verify that the returned objects satisfy your requirements.

In LM5, you answered **What information do I want?** In LM6, you answer **Which objects meet my requirements?** In LM7, you will begin answering **What should my script do when a condition is satisfied?**
