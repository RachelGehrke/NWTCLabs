# LM6 Lab: Creating an Azure VM Status Report

[Return to LM6](README.md)

## Overview

**Retrieve → Filter → Refine**

Cloud administrators need to understand the operational status of virtual machines, not just their inventory. In this lab, you will build a reusable, read-only Azure VM status report that identifies machines matching specific conditions.

## Scenario

Your manager needs a report showing which accessible virtual machines are running and which may require further investigation. A non-running VM is not necessarily unhealthy: it may have been intentionally stopped or deallocated. Your report should provide evidence for investigation, not automatically diagnose or change resources.

## Learning Objectives

- Investigate VM status properties using PowerShell Help and Get-Member.
- Compare inventory objects with status-enabled objects.
- Filter objects using comparison operators and Where-Object.
- Store original and filtered objects separately and verify results.
- Develop, test, and maintain a reusable report using Git.
- Evaluate and verify an AI-assisted improvement.

## Before You Begin

- Complete [LM6 Guided Practice](guided-practice.md).
- Start and access your assigned Windows development VM using the approved Canvas instructions.
- Open your personal course repository in VS Code and use a PowerShell terminal at its root.
- Review your LM5 `vm-report.ps1` and LM6 `vm-filter-report.ps1`.
- Create `LM6/lm6-lab.md` for technical evidence. Create a separate `LM6/vm-status-report.ps1` during Task 3.
- Review the lab worksheet and assignment-specific AI expectations in Canvas.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> [!IMPORTANT]
> Use read-only commands throughout this lab. Do not start, stop, restart, resize, or create Azure resources to manufacture report results. Use the approved procedure for managing your own development VM only. Keep credentials, tenant/subscription identifiers, and confidential resource information out of GitHub and AI prompts. Use consistent fictional labels in representative output when needed.

## Task 1: Review Your Existing VM Report

### Objective

Identify the limitations of an inventory report when investigating operational status.

### Instructions

1. Check your workspace and synchronize your repository if it is safe to do so.

   ```powershell
   git status
   ```

   If your working tree is clean, run `git pull`. Resolve or seek help with existing changes before pulling if needed.
2. Open your LM5 inventory script. Identify the retrieval command, variables, and selected properties. Preserve the original file.
3. Verify Azure command availability and context privately.

   ```powershell
   Get-Command Get-AzVM, Get-AzContext, Connect-AzAccount
   Get-AzContext
   ```

   If commands are missing, follow the approved environment setup instructions. Authenticate using the approved procedure if needed; confirm the intended subscription privately.
4. Run your LM5 script and investigate the inventory returned by `Get-AzVM`.
5. Identify information that would be needed to determine current VM power state. Do not assume the default inventory display provides current power state.

### Documentation

Under `## Task 1: Review Your Existing VM Report`, record the existing report's purpose, selected properties, representative results, and at least one limitation for operational monitoring.

### Validation Checkpoint

- [ ] LM5 script remains unchanged.
- [ ] Azure access and context are verified, or an access blocker is documented.
- [ ] Inventory and operational status requirements are distinguished.

Complete worksheet Question 1 in Canvas.

## Task 2: Investigate VM Status Information

### Objective

Discover the properties and values available when retrieving VM status information.

### Instructions

1. Investigate the command and its Status parameter.

   ```powershell
   Get-Help Get-AzVM -Parameter Status
   Get-Help Get-AzVM -Examples
   ```

   If local Help is incomplete, consult official Microsoft documentation and record your source.
2. Retrieve and inspect inventory and status-enabled objects.

   ```powershell
   $inventory = Get-AzVM
   $vms = Get-AzVM -Status
   $inventory | Get-Member
   $vms | Get-Member
   ```

3. Compare the object types and available properties. Identify three useful properties of the status-enabled objects and explain their administrative value.
4. Verify that `PowerState` is available and examine actual values.

   ```powershell
   $vms | Select-Object Name, ResourceGroupName, PowerState
   ```

5. Identify which property is most directly useful for determining VM power state. Explain why power state alone does not establish application health.

> [!NOTE]
> If no accessible VM objects are returned, investigate authentication, context, permissions, and resource availability. Document the blocker and contact your instructor. Do not create resources or fabricate evidence. If some status values are missing, record that uncertainty rather than assuming those machines are stopped.

### Documentation

Under `## Task 2: Investigate VM Status Information`, record your Help finding, observed object types, differences in available information, three useful properties, actual observed power state values, and your reasoning. Include sanitized representative evidence.

### Validation Checkpoint

- [ ] Status-enabled objects, not just inventory objects, were investigated.
- [ ] Three useful properties were identified from actual evidence.
- [ ] Comparison values were investigated before filtering.

Complete worksheet Question 2 in Canvas.

## Task 3: Develop a VM Status Report

### Objective

Create a working baseline report before adding filtering.

### Instructions

1. Create `LM6/vm-status-report.ps1`.
2. Using your LM5 experience, develop a script that retrieves status-enabled VM objects, stores them in a descriptive variable, and displays `Name`, `ResourceGroupName`, and `PowerState` using Select-Object.
3. Predict the information your script should return.
4. Save and execute the script from the repository root.

   ```powershell
   .\LM6\vm-status-report.ps1
   ```

5. Compare the report with the status-enabled objects investigated in Task 2. Correct and retest any issues.
6. Preserve the working baseline in Git.

   ```powershell
   git add LM6/vm-status-report.ps1
   git diff --staged
   git commit -m "Create baseline VM status report"
   ```

### Documentation

Under `## Task 3: Develop a VM Status Report`, record your prediction, representative output, verification, differences from LM5, and baseline commit message or identifier.

### Validation Checkpoint

- [ ] A separate script retrieves status-enabled objects.
- [ ] All three required properties are displayed.
- [ ] The baseline has been executed, verified, and committed.

Complete worksheet Question 3 in Canvas.

## Task 4: Filter and Verify VM Status Information

### Objective

Use conditions to create focused reports and verify that the results meet their requirements.

### Instructions

1. Use your original status-enabled collection from Task 2 or retrieve it again if needed. Investigate the exact running-state value. Azure commonly returns `VM running` for running VMs.
2. Construct a filter using Where-Object and `-eq` to identify running VMs. Store the matching objects in a separate descriptive variable before selecting report properties.
3. Construct a complementary filter using `-ne` to identify objects whose power state does not equal the running-state value. Store these separately. This group may include unknown or missing status values; do not label every member as stopped.
4. Compare original and filtered object counts. For example, if your original collection is named `$vms` and your matching collection is `$runningVMs`:

   ```powershell
   @($vms).Count
   @($runningVMs).Count
   ```

   Adapt variable names to your work. Verify that complementary counts sum to the original count when both filters use the same original collection and comparison value. Inspect representative power state values in each group.
5. Investigate an intentionally nonmatching value using a read-only filter. Verify why no objects match. If a genuine status filter returns zero matches, investigate the original objects, property names, values, and context before drawing conclusions.
6. Update your script to retain the original objects and display two clearly labeled sections: running VMs and VMs not matching the running state. Each section must display the three required properties. Include counts so a section with zero matches is understandable.
7. Predict, execute, verify, and preserve the filtered version in Git. Stage only intended files and review staged changes before committing.

### Documentation

Under `## Task 4: Filter and Verify VM Status Information`, record both filters, predictions, original and matching counts, representative results, empty-result investigation, interpretation of missing or non-running states, and the filtered-version commit.

### Validation Checkpoint

- [ ] Original objects remain available for reuse.
- [ ] Both filters use verified property names and comparison values.
- [ ] Counts and representative values support the reported results.
- [ ] Empty results are investigated rather than treated automatically as errors.
- [ ] The filtered script has been tested and committed.

Complete worksheet Question 4 in Canvas.

## Task 5: Improve and Maintain Your Report

### Objective

Improve report usability and preserve meaningful development history.

### Instructions

1. Add a purpose comment, report title, and generation date/time. Use a descriptive variable for the timestamp.
2. Independently identify one useful improvement based on the administrative scenario, such as an additional verified property or clearer report labels. Retain both status groups, counts, and required properties.
3. Predict the effect of your changes. Execute the script and compare it with the previous working version.
4. Commit the tested improvement with a meaningful message.
5. Review your script history.

   ```powershell
   git log --oneline -- LM6/vm-status-report.ps1
   ```

6. Push your changes and verify the script is available in GitHub. If push fails, investigate the error; do not force push.

### Documentation

Under `## Task 5: Improve and Maintain Your Report`, explain your independent improvement, its administrative value, expected and actual results, and the meaningful revisions preserved so far. Record commit messages or identifiers and compare two versions.

### Validation Checkpoint

- [ ] Report purpose, title, and generation time are present.
- [ ] Independent improvement is tested and justified.
- [ ] At least three meaningful script versions are preserved: baseline, filtering, and professional improvement.
- [ ] GitHub contains the current script.

Complete worksheet Question 5 in Canvas.

## Task 6: Evaluate an AI-Assisted Improvement

### Objective

Evaluate an AI recommendation without replacing independent technical work.

### Instructions

1. Use an approved AI tool and a sanitized description of your report. Example prompt:

   > Suggest one meaningful improvement to a beginner PowerShell Azure VM status report that separates running VMs from VMs not matching the running state. Use only read-only commands, variables, basic pipelines, comparison operators, Where-Object, Select-Object, and simple output statements. Do not introduce loops, if statements, calculated properties, custom objects, or Azure resource modifications. Explain why the improvement is useful rather than writing the complete script.

2. Identify a specific recommendation and investigate it using Get-Command, Get-Help, Get-Member, official documentation, or a safe test as appropriate.
3. Classify the recommendation as Supported, Incomplete, Incorrect, or Not yet verified. Explain the evidence. Reject unsafe, unsuitable, or unverified suggestions and investigate another if needed.
4. Independently implement an appropriate verified improvement. Predict its effect, execute the script, compare actual results with expectations, and confirm all previous requirements still work.
5. Commit the tested AI-assisted revision. Review the script history and push the changes.

### Documentation

Under `## Task 6: Evaluate an AI-Assisted Improvement`, record the AI tool, sanitized prompt, recommendation, verification sources and evidence, classification, acceptance or rejection reasoning, implemented change, expected and actual results, and whether the change was beneficial. Include the commit message or identifier.

### Validation Checkpoint

- [ ] Recommendation was evaluated and independently verified.
- [ ] The student developed and tested the change.
- [ ] Previous report functionality is retained.
- [ ] Four meaningful script versions are preserved, including the AI-assisted revision.

Complete worksheet Question 6 in Canvas.

## Troubleshooting

| Issue | Investigation |
|---|---|
| Azure commands unavailable | Verify command availability and follow approved setup instructions. |
| No original VM objects | Check context, permissions, and resource availability privately. |
| PowerState unavailable | Confirm retrieval used Get-AzVM -Status and investigate those objects with Get-Member. |
| No matching objects | Inspect original values, property names, operator, and comparison value. |
| Counts do not reconcile | Confirm both filters use the same original collection and complementary comparisons. |
| Property disappears | Filter before selecting away properties needed by the condition. |
| Script stops working | Compare with the last working revision and test individual commands. |
| AI suggests advanced or unsafe changes | Reject the suggestion and request a focused, read-only alternative. |

## Completion Checklist

- [ ] `LM6/lm6-lab.md` contains all six task headings and a Sources section.
- [ ] Technical evidence includes actual commands, predictions, observations, and verification.
- [ ] Documentation links to `[Azure VM Status Report](vm-status-report.ps1)` using a relative link.
- [ ] `LM6/vm-status-report.ps1` includes a purpose comment, title, timestamp, original and filtered variables, two labeled status sections, counts, required properties, and verified improvements.
- [ ] Four meaningful tested script versions are preserved in Git history.
- [ ] Previous LM5 and LM6 guided practice scripts are preserved.
- [ ] Root README.md is updated with LM6 learning.
- [ ] Documentation and script contain no credentials or confidential information.
- [ ] Final changes are staged, reviewed, committed, pushed, and verified in GitHub.
- [ ] Instructor access to the submitted repository is available.

## Next Steps

Return to Canvas to complete the worksheet, submit the GitHub lab documentation link, and complete the separate Notion Lab Reflection according to its assignment instructions. Follow the approved VM shutdown and deallocation procedure when finished.

## Key Takeaway

A useful operational report does more than retrieve information. It applies meaningful conditions, verifies matching objects, and communicates results without overstating what the evidence establishes.

**Retrieve → Filter → Refine**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained six lab tasks; corrected status object investigation, added complementary filters, count verification, empty-result troubleshooting, incremental Git revisions, and AI verification. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
