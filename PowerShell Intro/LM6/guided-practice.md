# LM6 Guided Practice: Filtering and Comparison Operations

[Return to LM6 overview](README.md)

## Overview

In LM5, you selected useful properties and organized objects into reports. In LM6, you will determine which objects meet specific administrative requirements. Predict, investigate, filter, and verify your results before developing a reusable regional Azure VM inventory report.

**Estimated time:** 90–120 minutes of active practice integrated with lecture; excludes unexpected access troubleshooting.

## Learning Objectives

- Evaluate comparison expressions and interpret Boolean results.
- Distinguish filtering objects from selecting properties.
- Construct filters using simplified and script block syntax.
- Combine conditions using `-and` and `-or`.
- Store and verify filtered results, including empty results.
- Develop, test, and preserve a regional VM report.
- Evaluate AI-generated claims and recommendations using evidence.

## Before You Begin

- Complete LM5 and start your assigned Windows development VM.
- Open your existing course repository in VS Code using a PowerShell 7 terminal.
- Review approved Azure authentication and VM management procedures in Canvas.
- Create `LM6/guided-practice.md` in your personal repository. Document findings as you work.
- Use read-only system and Azure commands. Do not create or modify Azure resources for this practice.

> [!WARNING]
> Never publish credentials, tokens, account details, tenant or subscription IDs, confidential resource names, or sensitive paths. Sanitize output before committing or sharing it with AI tools.

## Activity 1: Prepare Your Workspace and Review LM5

From the repository root, run:

```powershell
$PSVersionTable
Get-Location
git status
```

Verify PowerShell 7 and the correct repository. Preserve outstanding work before synchronizing. If the working tree is clean, run `git pull`. If conflicts occur, consult your instructor; do not discard work or force push.

Open `LM5/vm-report.ps1` and identify its retrieval command, variables, and property selection pipeline. Do not overwrite it.

Run:

```powershell
$services = Get-Service
$services | Get-Member
$services | Select-Object Name, Status
```

Explain which command retrieves objects, which investigates their members, and which selects properties. Predict whether selecting Name and Status reduces the number of service objects.

### Document

Record the workspace verification, LM5 script review, and your explanation of selection versus filtering.

### Checkpoint

- [ ] I can distinguish retrieving objects, investigating members, and selecting properties.

## Activity 2: Evaluate Comparison Expressions

Predict the result of each expression before executing it.

**Table: Evaluate Comparison Expressions**

| Expression | Prediction | Actual result |
|---|---|---|
| `25 -gt 10` | | |
| `25 -lt 10` | | |
| `10 -ge 10` | | |
| `10 -gt 10` | | |
| `'Running' -ne 'Stopped'` | | |
| `'eastus' -eq 'centralus'` | | |

Execute each expression individually. Investigate the comparison operators:

```powershell
Get-Help about_Comparison_Operators
```

If local conceptual help is unavailable, consult the corresponding official Microsoft Learn PowerShell documentation and record the source.

Create and test two additional expressions: one using `-le` and one using `-lt`, with equal numeric operands. Explain the difference. Store one scalar comparison result and investigate its type:

```powershell
$result = 10 -ge 10
$result
$result | Get-Member
```

### Document

Record predictions, actual results, your two additional expressions, the result type, and an explanation of inclusive versus exclusive boundaries. Explain any incorrect predictions.

### Checkpoint

- [ ] I can use all six comparison operators and explain a Boolean result for scalar comparisons.

## Activity 3: Filter Local Objects

Investigate the command and its input objects:

```powershell
Get-Help Where-Object -Examples
$services = Get-Service
$services | Get-Member
$services | Select-Object Name, Status
```

Predict and execute:

```powershell
$services | Where-Object Status -eq 'Running'
$services | Where-Object Status -ne 'Running'
```

Combine filtering and selection:

```powershell
$services |
    Where-Object Status -eq 'Running' |
    Select-Object Name, Status
```

Investigate the members of matching objects before and after property selection. If there are no matching objects, choose an observed status for this comparison.

Next, investigate a numeric process property:

```powershell
$processes = Get-Process
$processes | Get-Member
$processes | Select-Object ProcessName, Id, WorkingSet64
```

Choose a reasonable memory threshold based on observed values. Use `-gt`, `-lt`, `-ge`, or `-le` to construct your own filter on `WorkingSet64` (bytes). Select useful properties and verify that representative results satisfy your condition. PowerShell size literals such as `1MB` can express thresholds in bytes. Do not stop or modify processes.

### Document

Record the Help finding, service filters, original versus selected member comparison, independently chosen numeric condition, prediction, representative results, and verification.

### Checkpoint

- [ ] I can construct a filter using an observed property and comparison value, including a numeric comparison.

## Activity 4: Investigate Script Blocks and Compound Conditions

Compare these equivalent filters using the same stored service objects:

```powershell
$services | Where-Object Status -eq 'Running'
$services | Where-Object { $_.Status -eq 'Running' }
```

Explain what `{ }`, `$_`, `.Status`, and `-eq` represent. Compare the returned service names.

Predict and execute these Boolean expressions:

```powershell
$true -and $false
$true -or $false
$false -or $false
```

Verify that `StartType` is available using `Get-Member`, then examine actual values:

```powershell
$services | Select-Object Name, Status, StartType
```

Construct and test:

```powershell
$services |
    Where-Object {
        $_.Status -eq 'Running' -and
        $_.StartType -eq 'Automatic'
    } |
    Select-Object Name, Status, StartType
```

```powershell
$services |
    Where-Object {
        $_.Status -eq 'Stopped' -or
        $_.StartType -eq 'Manual'
    } |
    Select-Object Name, Status, StartType
```

If StartType is unavailable, use another verified service property and observed value for the second condition. Independently modify one compound filter and explain why you chose AND or OR. Verify representative results against both conditions. Zero matches may be valid.

### Document

Record the syntax comparison, Boolean predictions and results, compound filters, independent modification, and verification.

### Checkpoint

- [ ] I can explain the current pipeline object and distinguish AND from OR.

## Activity 5: Investigate Azure VM Filtering and Pipeline Order

Verify command availability:

```powershell
Get-Command Connect-AzAccount, Get-AzContext, Get-AzVM
Get-AzContext
```

Inspect context privately. Authenticate using the approved Canvas procedure if necessary. If commands are unavailable, follow approved setup instructions rather than reinstalling working modules. If access is blocked, document the sanitized issue, notify your instructor, and continue local activities. Do not create resources to obtain results.

Retrieve and investigate:

```powershell
$vms = Get-AzVM
$vms | Get-Member
$vms | Select-Object Name, Location, ResourceGroupName
```

If no VM objects are available, investigate context, permissions, and resource availability with your instructor before proceeding with Azure-dependent tasks.

Choose an observed region and assign it to `$region`. The following value is illustrative; replace it with your own observed value.

```powershell
$region = 'eastus'
```

Predict and execute both pipelines using the same original objects:

```powershell
$vms |
    Where-Object Location -eq $region |
    Select-Object Name, ResourceGroupName
```

```powershell
$vms |
    Select-Object Name, ResourceGroupName |
    Where-Object Location -eq $region
```

Investigate the selected objects using `Get-Member`. Explain why the second pipeline cannot reliably evaluate the intended location condition. Record actual output or errors; do not assume a particular failure behavior.

Independently construct another filter using an observed ResourceGroupName value. Select appropriate report properties and verify the results.

### Document

Record sanitized context verification, discovered properties, region choice, both pipeline predictions and actual results, member investigation, and independent resource group filter. Document any access blocker honestly.

### Checkpoint

- [ ] I can explain why filtering before removing a required property matters.

## Activity 6: Store and Verify Filtered Results

Using the original VM objects and verified region from Activity 5:

```powershell
$regionalVMs = $vms |
    Where-Object Location -eq $region

@($vms).Count
@($regionalVMs).Count

$regionalVMs | Select-Object Name, Location
```

The array subexpression `@()` lets you count zero, one, or many pipeline results consistently. Compare counts and inspect actual property values; counts alone do not prove that a filter is correct.

Create a complementary filter using `-ne` and store its results in a different variable. Compare both sets with the original collection. Explain whether the counts reconcile and why.

Investigate an intentionally nonmatching local service name. First confirm that the example name is absent from the stored services; choose another value if necessary.

```powershell
$services | Select-Object Name, Status
$noMatches = $services |
    Where-Object Name -eq 'ExampleServiceThatDoesNotExist'
@($noMatches).Count
```

Verify the original collection, property name, comparison operator, and comparison value. Then use an observed service name to construct a matching filter and compare results.

> [!TIP]
> An empty result is not automatically a failure. Verify retrieval, available properties, actual values, and the intended condition before changing your script.

If Azure access is blocked, practice the same counting and complementary-filter techniques using `$services` and Status, and document the remaining Azure work.

### Document

Record original and filtered counts, complementary filter, representative verification evidence, empty-result investigation, and corrected matching filter.

### Checkpoint

- [ ] I can investigate zero matches and distinguish a valid empty result from a retrieval or filtering problem.

## Activity 7: Develop, Test, and Improve a Regional VM Report

Create `LM6/vm-filter-report.ps1` in your personal repository. Preserve your LM5 script. Verify Azure context before running the new script.

Use this starter example, replacing the region with an observed value:

```powershell
# Regional VM inventory report
$reportDate = Get-Date
$vms = Get-AzVM
$region = 'eastus'

$regionalVMs = $vms |
    Where-Object Location -eq $region

Write-Output 'Regional VM Inventory Report'
Write-Output $reportDate
Write-Output "Region: $region"

$regionalVMs |
    Select-Object Name, ResourceGroupName, Location
```

### Stage 1: Working baseline

Predict the report contents. From the repository root, execute:

```powershell
.\LM6\vm-filter-report.ps1
```

Verify the title, timestamp, region, and representative matching objects. Compare the output with an independent investigation of the original VM objects. If the report is empty, investigate before treating it as successful.

Review and preserve the working baseline:

```powershell
git add LM6/vm-filter-report.ps1
git diff --cached
git commit -m "Create regional VM report baseline"
```

### Stage 2: Independent improvement

Choose a meaningful improvement using concepts from LM1–LM6, such as an independently discovered report property or a useful count. Explain the administrative benefit. Predict, implement, test, and verify that the original region filter still works. Review the staged changes and commit the tested revision with a descriptive message.

### AI Investigation 1: Verify a technical claim

Ask an approved AI tool:

> Explain Where-Object to a beginner, including comparison operators, simplified and script block syntax, and how objects are returned. Use safe, read-only examples.

Identify one specific technical claim. Investigate it using PowerShell Help, official documentation, or a safe reproducible test. Classify it as Supported, Incomplete, Incorrect, or Not yet verified, and explain your evidence.

### Stage 3: AI-assisted improvement

Ask:

> Suggest a meaningful improvement to a beginner PowerShell script that retrieves Azure virtual machines and filters them by location. Use only read-only commands, variables, basic pipelines, comparison operators, Where-Object, Select-Object, and simple output statements. Do not introduce loops, conditional statements, custom objects, calculated properties, or resource modifications.

Do not share confidential script values or output. Evaluate the recommendation for accuracy, usefulness, safety, and scope. Verify it using Help, official documentation, or a safe test. Reject unsuitable recommendations and request another if needed.

Implement an appropriate verified improvement, predict the result, execute the script, and compare it with the previous version. Verify that required report information and region filtering remain intact. Commit the tested revision with a descriptive message.

If Azure access prevents testing, do not claim a working Azure script or fabricate results. Document the blocker and consult your instructor; local filtering practice can continue while access is resolved.

Review your history:

```powershell
git log --oneline -- LM6/vm-filter-report.ps1
```

### Document

Record each development stage, expected and actual results, meaningful changes, test evidence, and commit messages or short hashes. Record the AI tool, prompts, claim, recommendation, verification evidence, classification, acceptance or rejection reasoning, and observed benefit. Include a relative link to your script: `[Regional VM Report](vm-filter-report.ps1)`.

### Checkpoint

- [ ] I can develop and verify a filtered report through meaningful tested revisions and evaluate AI assistance independently.

## Activity 8: Document and Preserve Your Work

Organize `LM6/guided-practice.md` using these headings:

- Workspace and LM5 Review
- Comparison Operator Predictions
- Local Object Filtering
- Script Block and Compound Conditions
- Azure VM Filtering and Pipeline Order
- Stored Results and Verification
- Script Development and Testing
- AI Investigation and Verification
- What I Learned
- Sources

Include commands, predictions, representative sanitized results, explanations, and source links. Explain the difference between filtering and selection, why pipeline order matters, and how you verified a filter. Do not invent results or troubleshooting experiences.

Maintain your Notion knowledge base:

```text
PowerShell Intro/
└── LM6/
    ├── Notes
    ├── Commands
    └── Reflections
```

Use Notes for comparison operators, Boolean expressions, script blocks, compound conditions, and empty-result investigation. Use Commands for purpose and examples of relevant cmdlets. Use Reflections for formative learning observations. The graded Lab Reflection and Reading Notes are separate assignments.

Review your GitHub documentation and script. Stage only intended files:

```powershell
git status
git add LM6/guided-practice.md
git diff --cached
git commit -m "Document LM6 guided filtering practice"
git push
git status
```

Verify both files and meaningful script history in GitHub. If synchronization fails, consult your instructor rather than force pushing. Follow the approved VM shutdown and deallocation procedure when finished.

## Completion Checklist

- [ ] Workspace verified and LM5 script preserved.
- [ ] Comparison predictions tested and explained.
- [ ] Local text and numeric filters investigated.
- [ ] Simplified, script block, AND, and OR filters tested.
- [ ] Azure location and resource group filters investigated or access blocker documented.
- [ ] Pipeline order, stored results, counts, and empty results verified.
- [ ] Regional VM report developed and tested through three meaningful revisions, or unresolved access blocker documented.
- [ ] AI claim and recommendation evaluated using evidence.
- [ ] GitHub documentation and Notion notes completed.
- [ ] VM deallocated when finished.

## Next Steps

Return to Canvas for the LM6 operational lab and assessment requirements. You will independently apply filtering to an Azure VM status report. Keep your regional report as a separate example of your learning.

## Key Takeaway

A useful filter begins with a clearly defined requirement. Investigate available objects and actual property values, construct a condition, and verify that the returned objects satisfy it.

**Retrieve → Filter → Refine**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Added comparison predictions, local numeric filters, script block and compound conditions, pipeline order, empty-result verification, regional VM report development, and AI verification checkpoints. |
