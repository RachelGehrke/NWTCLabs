# LM5 Lab: Creating an Azure VM Inventory Report

[Return to LM5 overview](README.md)

## Overview

Develop a reusable, read-only Azure virtual machine inventory report using PowerShell pipelines, variables, property selection, and incremental script development.

**Estimated time:** 75–100 minutes of active technical work and documentation, excluding unexpected access issues.

## Lab Scenario

Your cloud team needs a reusable reporting tool that retrieves virtual machine information without requiring administrators to manually inspect each VM in the Azure Portal. Create the first version of this tool, select information relevant to inventory, and improve the report through tested revisions.

## Learning Objectives

- Discover Azure VM properties using PowerShell Help and Get-Member.
- Construct pipelines that select useful information.
- Compare original objects with selected report objects.
- Store and reuse VM information in variables.
- Develop, test, and improve a reusable inventory script.
- Preserve meaningful revisions using Git and evaluate AI recommendations responsibly.

## Before You Begin

- Complete LM5 guided practice.
- Start and connect to your assigned Windows development VM using the approved Canvas procedure.
- Open your existing cloned repository in VS Code and select PowerShell 7.
- Verify `$PSVersionTable`, `Get-Location`, and `git status`. Preserve outstanding work before synchronizing; run `git pull` if the working tree is clean. Stop and seek assistance if conflicts occur.
- Create `LM5/lm5-lab.md` with a heading for each of the seven tasks. Preserve `pipeline-demo.ps1` from guided practice.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> [!WARNING]
> Use read-only Azure commands. Do not create, modify, restart, or delete resources for this report. Never commit credentials, tokens, account details, tenant or subscription identifiers, confidential resource names, or sensitive output. Sanitize evidence before committing or sharing it, including with AI tools. Follow the AI usage designation in Canvas.

## Task 1: Discover VM Information

### Objective

Investigate the information available from Azure VM objects and identify useful inventory properties.

### Instructions

1. Verify the required commands are available:

   ```powershell
   Get-Command Connect-AzAccount, Get-AzContext, Get-AzVM
   ```

2. If commands are missing, follow the approved environment setup documentation rather than reinstalling the entire Az module unnecessarily.
3. Authenticate using the approved procedure if needed. Verify your active context privately with `Get-AzContext` and confirm it matches your assigned subscription before continuing.
4. Investigate the command and its output:

   ```powershell
   Get-Help Get-AzVM -Examples
   Get-AzVM
   Get-AzVM | Get-Member
   ```

5. Identify the returned object type and at least three useful inventory properties. Explain why each would be useful.
6. If no VM objects are returned, verify context and assigned access. Contact your instructor if necessary; do not create resources or invent results.

### Documentation

Under `## Task 1: Discover VM Information`, record command availability, context verification without identifiers, commands used, object type, three properties and their administrative uses, and a useful Help finding. Use official Microsoft documentation if local Help is incomplete.

### Validation Checkpoint

- [ ] I verified my Azure context and investigated actual VM objects before selecting properties.

Complete worksheet Question 1 in Canvas.

## Task 2: Build Your First VM Report

### Objective

Create and preserve a working baseline report.

### Instructions

1. Create `LM5/vm-report.ps1` in VS Code.
2. Add the original baseline pipeline:

   ```powershell
   Get-AzVM | Select-Object Name, ResourceGroupName
   ```

3. Predict the report output. Save and execute the script from the repository root:

   ```powershell
   .\LM5\vm-report.ps1
   ```

4. Compare the actual output with your prediction and the default Get-AzVM display. Verify that the report contains the requested properties.
5. Investigate the selected objects by running the pipeline followed by `Get-Member` in the terminal. Do not include Get-Member in the final report output.
6. Preserve the working baseline using the Git workflow below.

### Documentation

Under `## Task 2: Build Your First VM Report`, record the pipeline, prediction, representative sanitized output, selected object type, and comparison with the original VM object.

### Git Checkpoint — Version 1

```powershell
git status
git add LM5/vm-report.ps1
git diff --cached
git commit -m "Create initial Azure VM inventory report"
git push
```

Review the staged changes before committing. Stop if unexpected files or sensitive information are present.

### Validation Checkpoint

- [ ] My baseline script executes successfully and its first working version is preserved in GitHub.

Complete worksheet Question 2 in Canvas.

## Task 3: Improve the Report

### Objective

Independently select additional information relevant to VM inventory.

### Instructions

1. Review the properties discovered in Task 1.
2. Select at least one additional property not included in the baseline report. Verify its availability and inspect a representative value privately.
3. Explain why the property is relevant to the cloud team's inventory needs.
4. Modify the script to include the additional property while retaining the original two properties.
5. Predict, execute, and verify the revised report. Investigate empty or unexpected values rather than assuming the property is useful.
6. Stage only the intended script, review the staged diff, commit with a meaningful message, and push.

> [!NOTE]
> The Azure Portal may show information that is not returned directly by Get-AzVM. Current VM power state, for example, requires additional investigation of status information. Choose properties supported by the objects you actually retrieve. Advanced calculated properties and status reporting are not required in this lab.

### Documentation

Under `## Task 3: Improve the Report`, record the additional property, discovery evidence, administrative justification, revised pipeline, and test results.

### Validation Checkpoint — Version 2

- [ ] My report includes an independently selected useful property, and the tested revision is committed and pushed.

Complete worksheet Question 3 in Canvas.

## Task 4: Store VM Data in a Variable

### Objective

Compare storing original VM objects with storing selected report information.

### Instructions

1. In the terminal, retrieve VM objects into a descriptive variable, such as `$vms`.
2. Use the stored objects to produce your selected report and store that result in a second descriptive variable, such as `$vmReport`.
3. Investigate both variables using Get-Member. Compare their types and available properties.
4. Use the original stored objects to retrieve a different useful property or property combination without issuing another Get-AzVM command.
5. Modify your script to store the original VM objects and generate selected report objects from them. Store the selected results separately and display them.
6. Execute the script and verify that it still returns the expected report information.
7. Stage, review, commit, and push the tested revision.

### Documentation

Under `## Task 4: Store VM Data in a Variable`, record the variable assignments, type and property comparison, alternative selection, and why retaining original objects may be useful. Include the script test result.

### Validation Checkpoint — Version 3

- [ ] My script stores original VM objects and selected report information separately and displays the intended report.

Complete worksheet Question 4 in Canvas.

## Task 5: Create a Professional Report

### Objective

Improve the usability and clarity of the inventory report.

### Instructions

1. Add a brief comment explaining the purpose of the script.
2. Store the report generation date and time using Get-Date.
3. Add a descriptive report title and a clearly labeled generation date and time using simple output statements.
4. Retain the original VM retrieval, selected report properties, and report output.
5. Execute the script. Verify the title, timestamp, and selected information are present and understandable.
6. Make any necessary improvements and retest.
7. Stage, review, commit, and push the tested revision.

> [!TIP]
> Refer to your guided practice process inventory script for ideas about report headers and variable names. Your Azure report must reflect your own investigation and selected properties. Do not introduce loops, conditionals, calculated properties, or advanced formatting for this task.

### Documentation

Under `## Task 5: Create a Professional Report`, record the improvements, their purpose, and representative sanitized output demonstrating the title, generation time, and selected information.

### Validation Checkpoint — Version 4

- [ ] My report includes a meaningful title, generation timestamp, and verified VM information.

Complete worksheet Question 5 in Canvas.

## Task 6: Use Your Professional Workspace

### Objective

Verify that Git preserves meaningful stages of script development.

### Instructions

1. Save your lab documentation and commit and push it after reviewing the staged changes.
2. Open your repository in GitHub and verify that `LM5/vm-report.ps1` and `LM5/lm5-lab.md` are present.
3. Open the script and select its History view. Alternatively, inspect file-specific history locally:

   ```powershell
   git log --oneline -- LM5/vm-report.ps1
   ```

4. Identify the four development stages from Tasks 2–5. Compare at least two revisions and explain what changed and why.
5. Verify that the latest remote script matches your intended working version.

### Documentation

Under `## Task 6: Use Your Professional Workspace`, record representative commit messages or hashes, a comparison of two revisions, and how version control supports administrative scripting and collaboration.

### Validation Checkpoint

- [ ] I can identify meaningful script revisions and verify that my work is available in GitHub.

Complete worksheet Question 6 in Canvas.

## Task 7: Improve Your Script with AI

### Objective

Evaluate a technical recommendation and implement a verified, appropriate improvement.

### Instructions

1. Use an approved AI tool and a focused prompt such as:

   > Suggest improvements to a beginner-level PowerShell Azure VM inventory report. Use only read-only commands, variables, basic pipelines, Select-Object, and simple output statements. Do not use loops, conditionals, custom objects, calculated properties, or commands that modify Azure resources.

2. Review the recommendations. Do not share actual sensitive resource information or unredacted output.
3. Choose one meaningful recommendation and explain its potential benefit. If the first suggestion is unsafe, unsuitable, or beyond the module scope, reject it and request an alternative.
4. Verify any unfamiliar commands or properties using Get-Command, Get-Help, Get-Member, official Microsoft documentation, or safe testing as appropriate.
5. Classify the technical claim as Supported, Incomplete, Incorrect, or Not yet verified. Explain the evidence. Do not implement an unverified or unsafe recommendation.
6. Implement a verified, appropriate improvement. Predict the expected behavior, execute the script, and compare the result with the previous version.
7. Verify that the report still includes the required VM properties, title, and generation timestamp. Correct and retest if necessary.
8. Stage, review, commit, and push the tested revision.

### Documentation

Under `## Task 7: Improve Your Script with AI`, record:

- AI tool and prompt used.
- Recommendation received and any rejected alternatives.
- Verification commands, sources, classification, and reasoning.
- Improvement implemented and why it was appropriate.
- Expected and actual results, including whether the change improved the report.
- Final script link: `[Azure VM Inventory Script](vm-report.ps1)`.

### Validation Checkpoint — Version 5

- [ ] I evaluated, verified, implemented, and tested a suitable improvement and preserved the final script revision.

Complete worksheet Question 7 in Canvas.

## Finalize Your Technical Documentation

1. Review all seven task sections in `LM5/lm5-lab.md`. Include fenced PowerShell code blocks, representative sanitized results, explanations, and sources where applicable.
2. Verify that the relative link to `vm-report.ps1` works.
3. Update your student repository's root README.md with a brief LM5 summary and preserve earlier module entries.
4. Review and preserve your final work:

   ```powershell
   git status
   git add LM5/vm-report.ps1 LM5/lm5-lab.md README.md
   git diff --cached
   git commit -m "Complete LM5 inventory report documentation"
   git push
   git status
   ```

   If there are no new staged changes, no additional commit is necessary. Do not force push to resolve conflicts.
5. Verify the final files, script history, and instructor access in GitHub.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Recommended investigation |
|---|---|
| Azure command not recognized | Verify PowerShell environment and approved Az module setup. |
| Authentication or access failure | Follow approved sign-in instructions and verify assigned context; contact instructor if unresolved. |
| No VM objects returned | Verify context and assigned access; do not create a VM to obtain results. |
| Selected property is blank | Check Get-Member and inspect a representative original object; select an appropriate populated property. |
| Report does not display after assignment | Verify that the stored report variable is explicitly output. |
| Script fails to execute | Check repository location, file path, PowerShell version, and approved execution policy guidance. |
| Git push fails | Review status, branch, authentication, and remote changes; seek assistance before resolving unfamiliar conflicts. |
| AI suggests advanced or modifying commands | Reject the suggestion and request a read-only alternative within LM5 scope. |

## Completion Checklist

- [ ] All seven tasks documented and worksheet checkpoints completed.
- [ ] Azure context verified and VM properties investigated.
- [ ] Original and selected objects compared and stored separately.
- [ ] Reusable report includes title, generation time, and useful selected properties.
- [ ] Five meaningful tested script versions preserved in Git history.
- [ ] AI recommendation evaluated and verified.
- [ ] Final script and documentation linked and available in GitHub.
- [ ] Root README updated and sensitive information removed from evidence.

## Next Steps

Return to Canvas for the worksheet, GitHub submission, and Notion lab reflection requirements. Maintain your conceptual notes and command references in Notion. When finished, follow the approved VM shutdown and deallocation procedure and verify that the VM is Stopped (deallocated). Do not delete resources unless instructed.

## Key Takeaway

A useful inventory report is built around an administrative need. PowerShell pipelines, variables, and property selection allow you to transform retrieved objects into focused information, while testing and version control help you maintain a reliable reporting tool.

**Retrieve → Select → Organize**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained seven original tasks and worksheet checkpoints; added context verification, original versus selected object comparisons, five tested script revisions, constrained AI verification, and safe documentation practices. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
