# LM7 Guided Practice: Building a Windows Service Monitoring Solution

[Return to LM7 overview](README.md)

## Overview

In LM6, you evaluated conditions to filter administrative information. In LM7, you will use conditions to control script behavior and loops to process collections. Develop a small, read-only Windows service monitoring report, test its decisions, and preserve meaningful revisions. You will transfer these skills independently to the Azure Capstone Sprint.

**Estimated time:** 90–120 minutes of active practice integrated with lecture; excludes unexpected environment troubleshooting.

## Learning Objectives

- Predict and evaluate Boolean expressions.
- Construct `if`, `elseif`, and `else` statements.
- Process collections using `foreach` and access current object properties.
- Combine retrieval, filtering, selection, loops, and conditional execution.
- Test multiple branches using controlled inputs and live information.
- Review and preserve meaningful script changes using Git.
- Independently verify AI-generated technical claims and recommendations.

## Before You Begin

- Complete LM6 and access your assigned Windows development VM.
- Open your existing course repository in VS Code using a PowerShell 7 terminal.
- Create an `LM7` directory in your personal repository if it does not exist.
- Create `LM7/guided-practice.md` and document findings as you work.
- Keep your previous scripts intact. No Azure authentication is required for this practice.

> [!WARNING]
> Use read-only commands. Do not start, stop, restart, or reconfigure services or Azure resources to produce test results. Never publish credentials, tokens, confidential service names, sensitive paths, or other protected information. Sanitize information before sharing it with AI tools or committing it.

## Activity 1: Prepare Your Workspace

From the repository root, run:

```powershell
$PSVersionTable
Get-Location
git status
```

Verify your environment and repository. Preserve outstanding work before synchronizing. If the working tree is clean, run `git pull`. If conflicts occur, ask your instructor for assistance; do not discard work or force push.

Review `LM6/vm-status-report.ps1`. Identify the retrieval command, stored collections, comparison conditions, and property selection. Do not overwrite the script.

Investigate local services:

```powershell
Get-Command Get-Service
Get-Help Get-Service -Examples
$services = @(Get-Service)
$services | Get-Member
$services | Select-Object -First 5 Name, Status, StartType
$services.Count
```

If Help is incomplete, consult official PowerShell documentation. If no service objects are returned, investigate the environment before proceeding.

### Document

Record your environment verification, one useful Help finding, the object type, observed property values, and how your LM6 script relates to this activity.

### Checkpoint

- [ ] I can retrieve service objects and identify properties suitable for monitoring.

## Activity 2: Evaluate Conditions

Predict each result before executing:

```powershell
10 -gt 5
10 -gt 10
10 -ge 10
'Running' -eq 'Stopped'
$true -and $false
$true -or $false
```

Store and evaluate a comparison:

```powershell
$serviceState = 'Running'
$result = $serviceState -eq 'Running'
$result
$result.GetType().Name
```

Change the state to `Stopped` and evaluate the comparison again. Independently construct a compound Boolean expression using `-and` or `-or` and predict its result.

### Document

Record predictions, actual results, any corrections to your reasoning, and the difference between a Boolean expression and a filtering pipeline.

### Checkpoint

- [ ] I can explain how a comparison produces a Boolean result.

## Activity 3: Develop Conditional Statements

Investigate conditional syntax:

```powershell
Get-Help about_If
```

Run the following block together:

```powershell
$serviceState = 'Running'
if ($serviceState -eq 'Running') {
    Write-Output 'Service is running.'
}
```

Change the value to `Stopped` and rerun the entire block. Explain why the message is absent.

Add an alternative branch:

```powershell
if ($serviceState -eq 'Running') {
    Write-Output 'Service is running.'
}
else {
    Write-Output 'Service is not running.'
}
```

Expand the decision structure:

```powershell
if ($serviceState -eq 'Running') {
    Write-Output 'Service is running.'
}
elseif ($serviceState -eq 'Stopped') {
    Write-Output 'Service is stopped.'
}
else {
    Write-Output "Other state: $serviceState"
}
```

Test Running, Stopped, and Paused by assigning each value and rerunning the entire structure. Predict the output first.

Investigate condition order:

```powershell
$value = 20
if ($value -gt 10) {
    Write-Output 'Greater than 10'
}
elseif ($value -gt 5) {
    Write-Output 'Greater than 5'
}
else {
    Write-Output 'Other value'
}
```

Explain why only one branch executes even though both comparisons are true. Reverse the order of the two comparisons and predict and test the difference.

### Document

Record your conditional examples, predicted and actual results, and explanation of branch order and fallback behavior.

### Checkpoint

- [ ] I can construct and explain an if/elseif/else structure.

## Activity 4: Process Collections

Investigate `Get-Help about_Foreach`. Begin with a predictable collection:

```powershell
$numbers = 2, 5, 8
foreach ($number in $numbers) {
    Write-Output $number
}
```

Predict the number of iterations. Add a condition to display only numbers greater than 5 and test your solution.

Apply the same concept to live service objects:

```powershell
$sampleServices = @(Get-Service | Select-Object -First 5)
foreach ($service in $sampleServices) {
    Write-Output "$($service.Name): $($service.Status)"
}
```

Explain the collection variable, loop variable, property access, and `$()` subexpression. Compare `$service.Name` with `$sampleServices.Name` inside the loop and explain the difference. Restore the correct current-object expression afterward.

Independently add another observed property to each message and verify the output.

### Document

Record your numeric loop, service loop, representative results, and explanation of the current object and string interpolation.

### Checkpoint

- [ ] I can process individual objects without confusing the collection and loop variables.

## Activity 5: Build a Monitoring Solution

Create `LM7/automation-practice.ps1` in your personal repository. Begin with the following reporting foundation:

```powershell
# Read-only Windows service state report
$reportDate = Get-Date
$services = @(Get-Service)
$sampleServices = @($services | Select-Object -First 5)

Write-Output 'Windows Service Monitoring Report'
Write-Output $reportDate
Write-Output "Services retrieved: $($services.Count)"
Write-Output "Services sampled: $($sampleServices.Count)"

$sampleServices | Select-Object Name, Status, StartType
```

Run from the repository root:

```powershell
./LM7/automation-practice.ps1
```

Verify the report and preserve this working baseline:

```powershell
git status
git add LM7/automation-practice.ps1
git diff --staged
git commit -m "Add service report foundation"
```

Use your own descriptive commit messages throughout the practice.

Expand the script using a single `foreach` loop over `$sampleServices`. Add an `if/elseif/else` structure to produce one classification message per service. Distinguish Running, Stopped, and other observed or unexpected states. Include the actual service name and state in each message.

Use your Activity 3 and 4 examples as references. Independently combine them rather than requesting a complete solution from AI.

Add a separate filtered summary using `Where-Object` to identify running services within the same sample. Store the matching objects and display their count. Verify that the summary agrees with the individual classifications.

> [!NOTE]
> A stopped service may be intentionally stopped. A running service is not necessarily healthy. Report observed states without claiming overall system health. The five-service sample is a limited investigation, not a complete system inventory.

Run and verify the expanded script. Review and preserve the second working version:

```powershell
git diff -- LM7/automation-practice.ps1
git add LM7/automation-practice.ps1
git diff --staged
git commit -m "Add service classification and filtered summary"
```

### Document

Record the report purpose, sample scope, logic design, filtering operation, representative output, verification evidence, and two meaningful revisions.

### Checkpoint

- [ ] My script retrieves real service objects, processes each sampled object, classifies its state, and verifies a filtered summary.

## Activity 6: Test and Improve Your Solution

### Controlled branch testing

Your live sample may not contain every possible state. Test the same decision logic separately using temporary scalar values in the terminal or an unsaved scratch editor. Do not replace live retrieval in the saved report.

Adapt your classification conditions to evaluate `$serviceState` instead of `$service.Status`. Keep the same comparisons and branch order. Test these values individually:

```powershell
$serviceState = 'Running'
$serviceState = 'Stopped'
$serviceState = 'Paused'
$serviceState = 'Unknown'
$serviceState = $null
```

Assign only one value at a time, then execute the decision structure. Predict each outcome. For missing state, the fallback should clearly indicate that the state is unavailable or requires investigation. If your current message is unclear, improve it and retest.

**Table: Test Table**

| Test input | Expected result | Actual result | Pass/Fail | Evidence or correction |
|---|---|---|---|---|
| Running | | | | |
| Stopped | | | | |
| Paused | | | | |
| Unknown | | | | |
| Missing (`$null`) | | | | |

Controlled tests verify the decision expressions; they do not replace testing the complete script with actual objects.

### Live testing and improvement

Run the saved report again. Verify the number of classification messages matches the sample count, and the running count matches the filtered objects. Compare representative states against the original sample. If a result is empty, investigate retrieval and conditions rather than assuming failure.

Independently improve one aspect of the report, such as clearer fallback messages, labels, or additional relevant property information. Keep the script read-only. Test the improvement and confirm previous requirements still work.

```powershell
git status
git diff -- LM7/automation-practice.ps1
git add LM7/automation-practice.ps1
git diff --staged
git commit -m "Improve report messages and verify behavior"
git log --oneline -- LM7/automation-practice.ps1
```

### Document

Complete the test table with actual results, distinguish controlled from live tests, explain corrections, and record your third meaningful revision.

### Checkpoint

- [ ] I have tested every conditional branch without changing actual services.
- [ ] I have verified the complete script using live service information.

## Activity 7: Investigate AI Recommendations

Use an approved AI tool to investigate a focused technical question, for example:

> Explain how PowerShell evaluates an if/elseif/else structure when more than one condition is true. Explain how I can verify this with a small example.

Identify one technical claim. Verify it independently using PowerShell Help, official documentation, and a small test. Classify it as Supported, Incomplete, Incorrect, or Not yet verified.

Request one focused improvement to your existing report. Describe its purpose and current behavior without sharing sensitive information. Ask for an explanation or suggestion rather than a replacement script. Keep recommendations within variables, pipelines, filtering, selection, foreach, conditional branches, and simple output. Do not implement resource modifications, functions, advanced error handling, or unfamiliar advanced syntax.

Evaluate the recommendation, verify its technical basis, and explain whether it is appropriate. If unsuitable, investigate another recommendation. Independently implement a suitable verified improvement, repeat affected controlled tests and live tests, and preserve a fourth meaningful revision.

```powershell
git diff -- LM7/automation-practice.ps1
git add LM7/automation-practice.ps1
git diff --staged
git commit -m "Apply verified report improvement"
git log --oneline -- LM7/automation-practice.ps1
```

### Document

Record the tool, sanitized prompts, claim and recommendation, verification sources, test evidence, classifications, your implementation decision, and final revision. Do not invent evidence or mark an unverified claim as supported.

### Checkpoint

- [ ] I can explain why an AI recommendation is appropriate and demonstrate that it works.

## Activity 8: Document and Preserve Your Work

Organize `LM7/guided-practice.md` using these headings:

- Workspace and LM6 Review
- Comparison Predictions
- Conditional Statements
- Foreach and Current Objects
- Service Monitoring Solution
- Controlled and Live Testing
- AI Investigation and Verification
- What I Learned
- Sources

Include representative sanitized results, code blocks, predictions, explanations, the completed testing table, and meaningful revision evidence. Link your script using `[Windows Service Monitoring Solution](automation-practice.ps1)`.

Update your personal repository's root README to link to LM7 practice resources. Maintain `PowerShell Intro/LM7/Notes` and `PowerShell Intro/LM7/Commands` in Notion. Record concepts and command references in your own words; keep the graded Capstone Reflection separate.

From the repository root:

```powershell
git status
git add LM7/guided-practice.md README.md
git diff --staged
git commit -m "Document LM7 automation practice and testing"
git push
git status
```

If a file has no changes, no additional commit is necessary. Verify the files and revision history on GitHub. Follow the approved VM shutdown and deallocation procedure in Canvas when finished.

## Troubleshooting

**Table: Troubleshooting**

| Symptom | Investigation |
|---|---|
| No conditional message | Evaluate the condition separately and inspect the actual input |
| Unexpected branch | Check comparison values and condition order |
| Parser error | Check parentheses, braces, and quotation marks; run the full block |
| Repeated collection output | Use the current loop variable rather than the collection variable |
| Incorrect message interpolation | Use `$($service.Name)` for property expressions |
| No matching services | Verify retrieval, sample scope, properties, and filter values |
| Missing state | Preserve the uncertainty; do not assume the service is stopped |
| Git diff is empty | Check whether changes are staged, committed, or in an untracked file |
| Git push fails | Verify authentication and synchronization; seek help rather than force pushing |

## Completion Checklist

- [ ] Comparison predictions and conditional examples are documented.
- [ ] Foreach practice and current-object explanations are complete.
- [ ] The service monitoring script runs against live local information.
- [ ] The report includes filtering and a verified count.
- [ ] Controlled tests cover all branches and missing information.
- [ ] Four meaningful working script revisions are preserved.
- [ ] AI claim and recommendation verification are documented.
- [ ] Guided practice documentation, script link, and sources are complete.
- [ ] GitHub files and instructor access are verified.

## Next Steps

Return to Canvas for the Capstone Sprint. Independently transfer your decision-making, loop, reporting, testing, and Git skills to Azure VM power state monitoring. Preserve your Windows service report as a separate learning example.

## Key Takeaway

Automation combines reliable information retrieval with decisions and repetition. A professional solution must be tested against multiple possible outcomes, not merely executed once.

**Evaluate → Decide → Repeat**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Added conditional branches, foreach practice, local service monitoring, controlled and live testing, staged Git review, and AI verification. |
