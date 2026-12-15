# LM4 Lab: Investigating PowerShell Objects

[Return to LM4 overview](README.md)

## Overview

You have learned to discover commands, store information in variables, and develop reusable scripts. In this lab, you will investigate the objects returned by PowerShell and determine which properties provide useful administrative information.

**Estimated time:** 60–90 minutes of active technical work and documentation, excluding unexpected access issues.

## Lab Scenario

Your manager has asked you to begin documenting the information returned by common PowerShell commands before the team starts building automation solutions. Investigate several objects, identify useful properties, and develop a reusable script that retrieves selected information.

## Learning Objectives

- Investigate object types, properties, and methods using `Get-Member`.
- Compare displayed output with available object properties.
- Retrieve and store property values using dot notation.
- Investigate local and Azure objects using read-only commands.
- Independently develop and test an object investigation script.
- Preserve technical findings and script revisions using Git.

## Before You Begin

- Complete LM4 guided practice.
- Start your assigned Windows development VM using the approved procedure in Canvas.
- Open your existing cloned repository in VS Code and select PowerShell 7.
- Verify your environment with `$PSVersionTable`, `Get-Location`, and `git status`.
- Preserve outstanding work before synchronizing. If the working tree is clean, run `git pull`. Stop and request assistance if conflicts occur.
- Create `LM4/lm4-lab.md` in your student repository. Use a heading for each task and include commands, representative results, explanations, and sources where applicable.
- Preserve your guided practice files; create a separate lab script in Task 5.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> [!WARNING]
> Use read-only investigation commands. Do not invoke unfamiliar methods, stop processes, or modify Azure resources. Never publish credentials, tokens, account details, subscription or tenant IDs, confidential resource names, or sensitive paths. Sanitize evidence before sharing or committing it. Follow the AI usage designation in Canvas.

## Task 1: Investigate a Date Object

### Objective

Discover the information available within a date object and retrieve useful property values.

### Instructions

1. Run `Get-Date` and observe its default displayed output.
2. Store the result in a descriptive variable.
3. Use `Get-Member` to investigate the stored object.
4. Identify its object type, three properties, and one method. Do not invoke the method.
5. Retrieve the values of your three selected properties using dot notation.
6. Identify at least one property that is not separately displayed in the default output. Explain a realistic administrative use for it.

### Documentation

Under `## Task 1: Investigate a Date Object`, record the commands, object type, three property names and values, one method name, and your explanation of displayed versus available information.

### Validation Checkpoint

- [ ] I can distinguish a property name from its value and retrieve three values from the stored object.

Complete worksheet Question 1 in Canvas.

## Task 2: Investigate a Process Object

### Objective

Investigate information returned by a local system command and identify useful troubleshooting properties.

### Instructions

1. Run `Get-Process` and observe the default columns. Do not publish the full process listing.
2. Use `Get-Member` to investigate the returned objects. Identify their type and three useful properties.
3. Investigate `Get-Help Get-Process -Parameter Id` to learn how to retrieve a particular process.
4. Retrieve and store the current PowerShell process using the following command:

```powershell
$process = Get-Process -Id $PID
```

`$PID` is an automatic variable containing the process ID of the current PowerShell session.

5. Retrieve the values of three properties you discovered. Choose readable, non-sensitive properties; if a value is unavailable, investigate or select another property.
6. Compare the retrieved values with the default displayed columns. Explain which property would help troubleshoot an application and why.

### Documentation

Under `## Task 2: Investigate a Process Object`, record the object type, Help finding, selected commands, three property names and representative values, and troubleshooting explanation.

### Validation Checkpoint

- [ ] I can investigate a process object and retrieve useful information without changing or stopping the process.

Complete worksheet Question 2 in Canvas.

## Task 3: Investigate an Azure Object

### Objective

Apply object investigation skills to cloud-based information.

### Instructions

1. Use the approved Azure PowerShell authentication procedure from LM3. Verify your assigned context with `Get-AzContext`. If the context is incorrect or authentication fails, stop and consult the course instructions or instructor.
2. Run `Get-AzSubscription` and observe the results privately. This command may return more than one subscription.
3. Investigate the returned objects:

```powershell
Get-AzSubscription | Get-Member
```

4. Identify the object type and three useful properties.
5. Store the returned subscription information in `$subscriptions`.
6. Retrieve three selected property values using dot notation. Choose properties based on your investigation. PowerShell can return values from multiple objects when you access a shared property on a collection.
7. Explain how the selected properties could help an administrator understand or document an Azure environment. Explain why available subscriptions are not necessarily the same as the active context.

> [!IMPORTANT]
> Inspect results privately. Document property names and sanitized descriptions or redacted examples rather than raw subscription records. Do not access resources outside your assigned environment or change your Azure configuration.

### Documentation

Under `## Task 3: Investigate an Azure Object`, record context verification (without identifiers), object type, three property names, sanitized values or descriptions, commands, and administrative usefulness.

### Validation Checkpoint

- [ ] I verified my assigned context and investigated subscription properties without modifying resources or exposing sensitive information.

Complete worksheet Question 3 in Canvas.

## Task 4: Investigate Objects Stored in Variables

### Objective

Determine whether storing command output changes the underlying object and compare an entire object with an individual property value.

### Instructions

1. Compare the type and members reported by these commands:

```powershell
Get-AzSubscription | Get-Member
$subscriptions | Get-Member
```

2. Explain whether assigning the returned subscription objects to a variable changed their available members. Remember that the pipeline examines the objects within a collection, not necessarily the collection container itself.
3. Create a new date variable and retrieve one property value into a second variable. Choose a property that returns a non-null value.
4. Predict whether both variables contain the same type of object.
5. Investigate both variables using `Get-Member` and compare their types and available members.
6. Explain why an administrator might preserve an entire object in one situation and only a particular property value in another.

### Documentation

Under `## Task 4: Investigate Objects Stored in Variables`, record the Azure comparison, one useful subscription property, date and property-value commands, prediction, actual object types, and explanation.

### Validation Checkpoint

- [ ] I can explain the difference between storing a returned object and storing one of its property values.

Complete worksheet Question 4 in Canvas.

## Task 5: Develop an Object Investigation Script

### Objective

Apply object investigation skills independently in a reusable PowerShell script.

### Instructions

Create `LM4/object-investigation.ps1`. Do not overwrite `lm4-lecture.ps1`.

Your script must:

- Include a brief purpose comment and descriptive variable names.
- Retrieve and store a date object and a process object (the current PowerShell process is appropriate).
- Use `Get-Member` to investigate both objects, preserving the original lab's object-discovery requirement.
- Independently discover a third object using a safe, read-only local cmdlet not used in your guided practice script. Use `Get-Command`, `Get-Help`, and `Get-Member` to investigate it.
- Store the third object and retrieve at least two useful property values from each of the three objects using dot notation.
- Store at least one individual property value in its own variable and display it.
- Include clear labels so the reader can distinguish the information returned for each object.
- Run without requiring Azure authentication or changing system configuration.

Use your previous investigations as references. Choose your own properties and explain their administrative relevance. Do not use `Select-Object`, `Where-Object`, loops, or conditionals for this activity; those concepts will be introduced later.

### Test and Verify

1. Predict what information your script should return.
2. Save the script and run it from the repository root:

```powershell
.\LM4\object-investigation.ps1
```

3. Compare the actual output with your prediction. Verify that all three objects and their selected properties are represented and that the separately stored value is displayed.
4. Correct any issues and rerun the script. If no correction is needed, make a small meaningful improvement, such as adding a useful property or improving an output label, and test again.
5. Record what changed and how you verified the final result.

### Documentation

Under `## Task 5: Develop an Object Investigation Script`, include:

- Script purpose and a relative link: `[Object Investigation Script](object-investigation.ps1)`.
- Third cmdlet selected, discovery and Help findings, and relevant sources.
- Object types and selected properties, with reasons for your choices.
- Predicted and representative actual results, sanitized as necessary.
- Testing observations, improvement or correction, and final verification.
- An explanation of how VS Code and Git support reusable scripting work.

### Validation Checkpoint

- [ ] My script retrieves three objects, investigates the date and process objects, retrieves at least two properties from each object, and displays a separately stored property value.
- [ ] I can explain every executable statement and have tested the final script.

Complete worksheet Question 5 in Canvas.

## Finalize Your Technical Documentation

1. Review `LM4/lm4-lab.md` for all five task headings, commands, representative results, explanations, and sources. Use fenced code blocks to distinguish commands from output.
2. Update the root `README.md` with a short summary of what you learned in LM4. Preserve previous module entries.
3. From the repository root, review and preserve your changes:

```powershell
git status
git add LM4/object-investigation.ps1 LM4/lm4-lab.md README.md
git diff --cached
git commit -m "Complete LM4 object investigation lab"
git push
git status
```

If unrelated files are staged, stop and review before committing. If a push fails, investigate the error; do not force push or discard work.

4. Verify the script, documentation, relative script link, and updated README in GitHub. Ensure your instructor can access the required files if your repository is private.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested investigation |
|---|---|
| Get-Member receives no input | Verify the command returned an object and the variable was assigned in the current session. |
| Property value is blank | Check the spelling and available members; some valid properties can contain null values. |
| Multiple values are displayed | Determine whether the command returned multiple objects. |
| Process information is unavailable | Use the current PowerShell process and choose another readable property if necessary. |
| Azure command is unavailable | Review LM3 Az.Accounts setup and approved authentication instructions. |
| Azure context is incorrect | Stop and verify the assigned tenant and subscription using course instructions. |
| Script cannot be located | Verify the repository root, filename, extension, and saved file. |
| Script execution is restricted | Investigate the applicable execution policy and approved course configuration; do not bypass security controls. |
| Git push fails | Review status, authentication, and remote changes before requesting assistance. |

## Completion Checklist

- [ ] All five object investigation tasks documented.
- [ ] Five worksheet checkpoints completed in Canvas.
- [ ] Independent third object investigated using discovery and Help.
- [ ] Object investigation script created, tested, and verified.
- [ ] Root README updated.
- [ ] Technical files committed, pushed, and verified in GitHub.
- [ ] Documentation reviewed for sensitive information.

## Next Steps

Return to Canvas for the worksheet, GitHub submission, and Notion lab reflection requirements. Preserve useful conceptual notes in your knowledge base. When finished, follow the approved VM shutdown and deallocation procedure and verify that the VM is Stopped (deallocated). Do not delete resources unless instructed.

## Key Takeaway

PowerShell objects contain structured information beyond their default displayed output. Discovering and retrieving useful properties enables administrators to develop scripts based on actual information rather than assumptions.

**Retrieve → Examine → Understand**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained five original tasks and worksheet checkpoints; standardized the Windows development workflow, added property retrieval, object type comparisons, independent script development and testing, and safe documentation practices. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
