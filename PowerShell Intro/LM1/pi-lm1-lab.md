# LM1 Lab: PowerShell Discovery and System Exploration

## Overview

IT professionals frequently encounter unfamiliar systems and tools. Knowing how to discover commands, investigate documentation, and interpret results is more valuable than memorizing hundreds of commands.

## Lab Scenario

You have joined an IT department that uses Microsoft Azure. As part of your onboarding, your supervisor has asked you to explore your assigned PowerShell environment and document your findings for future reference. You will investigate information without relying on graphical administration tools.

## Learning Objectives

- Verify a PowerShell environment.
- Discover cmdlets using `Get-Command`.
- Investigate unfamiliar cmdlets using `Get-Help`.
- Retrieve and interpret information using PowerShell cmdlets.
- Document technical findings in Markdown.

## Before You Begin

- Complete LM0 orientation.
- Complete the [LM1 guided practice](guided-practice.md).
- Verify access to your assigned Azure environment and student GitHub repository.
- Refer to the restricted Canvas Lab Environment Configuration & Credentials page for access instructions.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> Protect sensitive information. Do not publish credentials, tokens, subscription or tenant IDs, personal account details, or sensitive file paths. Summarize or redact output as needed.

## Task 1: Verify Your Environment

### Objective

Confirm that PowerShell 7 is functioning and identify its execution environment.

### Instructions

1. Open Azure Cloud Shell in your assigned Azure environment.
2. Verify that you are using PowerShell rather than Bash.
3. Execute:

   ```powershell
   $PSVersionTable
   ```

4. Examine the output.
5. In your student GitHub repository, create `LM1/lm1-lab.md`. Use this file for all technical findings in this lab.

### Documentation

Under a Task 1 heading, record:

- PowerShell version (`PSVersion`).
- Platform (`Platform`).
- Operating system (`OS`).
- Whether this information describes your personal computer or the Cloud Shell environment, and why.

### Validation Checkpoint

Confirm that your session is running PowerShell 7 and that your Markdown file contains the requested information. If the version or environment is unexpected, consult your instructor before continuing.

## Task 2: Discover PowerShell Commands

### Objective

Practice finding unfamiliar cmdlets without memorization.

### Instructions

Execute each search individually:

```powershell
Get-Command *process*
Get-Command *subscription*
Get-Command *network*
```

The asterisk (`*`) is a wildcard that matches zero or more characters. These searches locate available commands with names containing the specified terms.

1. Examine the results of all three searches.
2. Select three interesting commands from the combined results. Select entries identified as `Cmdlet` in the `CommandType` column.
3. Predict what each cmdlet does based on its name.

> Do not execute the selected cmdlets. Discovering a command does not establish that it is safe or appropriate to run.

### Documentation

Under a Task 2 heading, record each cmdlet name and your prediction in your own words. Your initial predictions do not need to be correct.

### Validation Checkpoint

Verify that you have recorded three distinct cmdlets and a prediction for each before consulting their Help documentation.

## Task 3: Use the PowerShell Help System

### Objective

Learn how to investigate an unfamiliar cmdlet independently.

### Instructions

1. Choose one of your three cmdlets from Task 2.
2. Investigate its documentation using the following syntax. Replace `CommandName` with your chosen cmdlet name.

   ```powershell
   Get-Help CommandName
   Get-Help CommandName -Examples
   ```

3. Examine the command description and available examples.
4. Compare the documented purpose with your original prediction.

If the local documentation is incomplete, try `Get-Help CommandName -Detailed` (replacing `CommandName`), or consult the [official Microsoft PowerShell documentation](https://learn.microsoft.com/powershell/). Record the source you used. Do not execute unfamiliar examples.

### Documentation

Under a Task 3 heading, record:

- The cmdlet investigated and its actual purpose in your own words.
- Whether your original prediction was accurate and what you learned from the comparison.
- One useful example from the documentation and why it was useful.
- The documentation source, including a link if you used an online source.

### Validation Checkpoint

Confirm that you can explain the selected cmdlet without relying solely on its name or copying its description.

## Task 4: Explore System Information

### Objective

Use cmdlets to gather and interpret information.

### Instructions

Execute each command individually and examine its output:

```powershell
Get-Process
Get-ChildItem
Get-AzSubscription
```

Consider what each command returns, how its output is organized, and what an IT administrator might find useful.

Remember:

- `Get-Process` examines processes in the current execution environment.
- `Get-ChildItem` examines items at the current PowerShell location.
- `Get-AzSubscription` retrieves Azure subscriptions accessible to your signed-in account.

### Documentation

Under a Task 4 heading, record:

- The general type of information returned by each command.
- One useful finding from each command (three findings total).
- One unfamiliar item from any of the three results.

Summarize findings rather than copying entire output. If a command returns no results, record that observation accurately. If an error or access issue prevents completion, record a sanitized description and contact your instructor; do not invent findings.

### Validation Checkpoint

Verify that you have examined all three commands and can distinguish information about Cloud Shell, the current PowerShell location, and Azure subscriptions.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| Cloud Shell opens in Bash | Switch to PowerShell using the shell selector. |
| A command is not found | Check spelling and use `Get-Command` to verify availability. |
| Help examples are missing | Consult official Microsoft documentation. |
| `Get-ChildItem` returns no items | Use `Get-Location` to identify the current location; an empty directory is not necessarily an error. |
| Azure subscription information is unavailable | Verify the assigned account and tenant using Canvas guidance; contact your instructor if access is missing. |
| GitHub changes are not visible | Verify that changes were committed and that you are viewing the correct repository and file. |

## Completion Checklist

- [ ] Recorded PowerShell version, platform, operating system, and execution environment.
- [ ] Recorded three discovered cmdlets and original predictions.
- [ ] Investigated one cmdlet using Help and compared its purpose with the prediction.
- [ ] Documented a useful Help example and its source.
- [ ] Examined all three system exploration commands and documented findings.
- [ ] Identified one unfamiliar item.
- [ ] Organized `LM1/lm1-lab.md` with readable Markdown headings and code formatting.
- [ ] Reviewed documentation for sensitive information.
- [ ] Committed changes to GitHub.

## Next Steps

Return to Canvas for reflection and submission requirements.

## Key Takeaway

You do not need to memorize every PowerShell command. You need to know how to discover commands, investigate their purpose, and use them responsibly.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-11 | Rachel Gehrke | Initial Markdown release. Standardized technical instructions, command discovery, Help investigation, documentation, and validation checkpoints. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
