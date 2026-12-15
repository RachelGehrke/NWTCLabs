# LM2 Lab: Working with Variables and Storing Information

## Overview

IT administrators frequently collect information, store it temporarily, and reuse it throughout their work. In this lab, you will use PowerShell variables to organize information and collect data from your assigned Azure environment.

## Lab Scenario

You have completed your first week as a junior cloud administrator. Your supervisor has asked you to practice collecting and storing information that could be reused during administrative tasks. You will document your commands, observations, and findings for future reference.

## Learning Objectives

- Create, display, and modify variables.
- Store and reuse command output.
- Distinguish stored information from newly retrieved information.
- Use PowerShell Help to investigate commands and parameters.
- Collect information about an Azure subscription and context.
- Document technical work in Markdown.

## Before You Begin

- Complete the [LM2 guided practice](guided-practice.md).
- Verify access to your assigned Azure environment and student GitHub repository.
- Open Azure Cloud Shell using PowerShell, not Bash.
- Refer to the restricted Canvas Lab Environment Configuration & Credentials page if you need access instructions.
- Create `LM2/lm2-lab.md` in your student GitHub repository. Use a separate heading for each task.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> [!IMPORTANT]
> Use only read-only commands for this lab. Do not publish credentials, tokens, subscription or tenant IDs, account identifiers, or sensitive resource names. Redact or summarize output, including subscription names when necessary. Use fictional personal information where appropriate.

> [!NOTE]
> Complete the tasks in the same PowerShell session. If your session closes, recreate the variables needed for your current task.

## Task 1: Create and Modify Variables

### Objective

Create variables containing simple values and demonstrate that their contents can change.

### Instructions

1. Create three variables using the following examples. Replace the example values with a fictional student name, your program, and the current semester.

   ```powershell
   $studentName = "Alex Example"
   $program = "Network Specialist"
   $semester = "Spring 2027"
   ```

2. Display each variable by entering its name.
3. Predict what will happen if you assign a different value to `$studentName`.
4. Assign a different fictional name to `$studentName`, then display it again.

### Documentation

Record the commands used, the values stored in each variable, your prediction, and the result of changing the name.

### Validation Checkpoint

Confirm that all three variables display their assigned values and that the updated name replaces the original value.

**Canvas checkpoint:** Answer Question 1 in the LM2 Lab Instructions worksheet.

## Task 2: Store Command Output

### Objective

Capture command results in variables and retrieve them without rerunning the original commands.

### Instructions

1. Execute the following commands:

   ```powershell
   $currentDate = Get-Date
   $subscription = Get-AzSubscription
   ```

2. Display both variables:

   ```powershell
   $currentDate
   $subscription
   ```

3. Display each variable again without repeating the assignments.
4. Examine the results. Note what kinds of information each command returned.

### Documentation

For each variable, record the assignment command, the kind of information stored, and a sanitized example or summary of its contents. Explain one potential administrative use for the stored information.

### Validation Checkpoint

Confirm that the date variable contains a date and time and that the subscription variable contains subscription information. If no subscriptions are returned, consult the troubleshooting section before continuing.

**Canvas checkpoint:** Answer Question 2 in the LM2 Lab Instructions worksheet.

## Task 3: Explore Stored Information

### Objective

Compare the information stored in different variables and investigate whether stored results change automatically.

### Instructions

1. Display the five variables created in Tasks 1 and 2:

   ```powershell
   $studentName
   $program
   $semester
   $currentDate
   $subscription
   ```

2. Compare the information displayed. Identify which variable appears to contain the most information and which appears to contain the least. Explain your criteria rather than counting characters.
3. Wait at least five seconds, then run:

   ```powershell
   $currentDate
   Get-Date
   ```

4. Compare the two results. Predict what will happen if you assign the result of `Get-Date` to `$currentDate` again.
5. Refresh the variable and display it:

   ```powershell
   $currentDate = Get-Date
   $currentDate
   ```

### Documentation

Record which variables contained the most and least information and why, the two date/time results before refreshing, your prediction, and the refreshed result. Explain the difference between retrieving a stored result and running a command again.

### Validation Checkpoint

Confirm that the original stored date did not automatically update and that reassignment captured a new date/time value.

**Canvas checkpoint:** Answer Question 3 in the LM2 Lab Instructions worksheet.

## Task 4: Use PowerShell Help

### Objective

Use documentation to investigate commands and independently apply a parameter.

### Instructions

1. Investigate both commands using PowerShell Help:

   ```powershell
   Get-Help Get-Date
   Get-Help Get-Date -Examples
   Get-Help Get-AzSubscription
   Get-Help Get-AzSubscription -Examples
   ```

2. Identify one useful example from the documentation for each command.
3. Select a parameter for `Get-Date` that changes its displayed output. Investigate the parameter using Help and predict its effect.
4. Run `Get-Date` with your selected parameter and compare the result with the default command output.

> [!TIP]
> If local Help is incomplete, use `Get-Help Get-Date -Online` or consult the official [Get-Date](https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/get-date) and [Get-AzSubscription](https://learn.microsoft.com/powershell/module/az.accounts/get-azsubscription) documentation.

### Documentation

Record one thing learned about each command, the most useful example and why, the selected parameter, your prediction, the command you tested, and the observed result. Identify your documentation source.

### Validation Checkpoint

Confirm that you can explain the purpose of your selected parameter and demonstrate its effect without modifying any Azure resources.

**Canvas checkpoint:** Answer Question 4 in the LM2 Lab Instructions worksheet.

## Task 5: Collect Azure Information

### Objective

Collect and store information about available Azure subscriptions and the current Azure context.

### Instructions

1. Retrieve current subscription and context information:

   ```powershell
   Get-AzSubscription
   Get-AzContext
   ```

2. Recall the variable assignment skills practiced earlier. Store the subscription output in `$subscription` again to refresh it.
3. Create a new variable named `$azureContext` containing the output of `Get-AzContext`.
4. Display both variables and examine the information returned.
5. Identify the subscription selected in your current context. If multiple subscriptions are listed, distinguish the current subscription from the other available subscriptions. Do not change your context for this lab.

### Documentation

Record the commands used to collect and store information, the subscription name (redacted or replaced with a consistent alias if sensitive), subscription state, and a sanitized description of the current Azure context. Indicate whether the current subscription matches your assigned environment. Do not record tenant IDs, subscription IDs, account names, or unredacted context output.

### Validation Checkpoint

Confirm that both variables contain the expected information and that you can identify the current subscription. If your context is missing or unexpected, contact your instructor before proceeding with Azure administration.

**Canvas checkpoint:** Answer Question 5 in the LM2 Lab Instructions worksheet.

## Task 6: Administrator Information Collection

### Objective

Independently apply command discovery, Help, variable assignment, and information reuse.

### Instructions

Your supervisor has requested a small collection of information for an administrative session.

1. Create a variable containing a short description of the session's purpose.
2. Create a variable containing the current date and time returned by a PowerShell command.
3. Select a different read-only PowerShell cmdlet that retrieves useful information about your environment. Use `Get-Command` and `Get-Help` as needed. Do not reuse `Get-Date`, `Get-AzSubscription`, or `Get-AzContext` for this third variable.
4. Store the selected command's output in a meaningfully named variable.
5. Display all three variables, then display the third variable again without rerunning its original command.

### Documentation

Record the three assignment commands, a sanitized summary of each stored value, why each piece of information could be useful, and one real-world IT task where reusing variables could reduce repetitive work or mistakes.

### Validation Checkpoint

Confirm that all three variables contain the intended information and that you can retrieve the stored command result without executing the original cmdlet again.

**Canvas checkpoint:** Answer Question 6 in the LM2 Lab Instructions worksheet.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
| --- | --- |
| Assignment displays no output | This is normal for a simple assignment. Enter the variable name to display its value. |
| Variable displays nothing | Check spelling, verify the assignment succeeded, and confirm that you are in the same session. |
| Command name displays as text | Check whether you accidentally enclosed the command in quotation marks. |
| Help examples are missing | Consult the official Microsoft Learn documentation linked in Task 4. |
| Azure commands are unavailable | Confirm you are using PowerShell in Azure Cloud Shell and contact your instructor if the commands remain unavailable. |
| No subscription or context is returned | Verify that you signed into the assigned Azure environment. Consult the Canvas environment instructions or your instructor. |
| Stored information is outdated | Rerun the assignment to refresh the variable. |

## Completion Checklist

- [ ] Created, displayed, and modified simple variables.
- [ ] Stored and reused command output.
- [ ] Compared variable contents and demonstrated refreshing stored information.
- [ ] Investigated both commands using Help and tested a parameter.
- [ ] Collected and stored Azure subscription and context information.
- [ ] Completed the independent administrator information collection challenge.
- [ ] Documented all six tasks in `LM2/lm2-lab.md`.
- [ ] Removed sensitive information from the Markdown file.
- [ ] Committed the completed documentation to your student GitHub repository.

## Next Steps

Return to Canvas to complete the associated worksheet, Notion reflection, and submission requirements.

## Key Takeaway

Variables allow administrators to store information and reuse it without repeatedly retrieving the same data. Understanding when stored information needs to be refreshed is an important foundation for scripting and automation.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-11 | Rachel Gehrke | Initial Markdown release. Standardized variable activities, Azure information collection, independent investigation, documentation, and validation checkpoints. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
