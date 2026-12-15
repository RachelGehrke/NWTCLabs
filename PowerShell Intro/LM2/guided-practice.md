# LM2 Guided Practice: PowerShell Variables and Storing Information

## Overview

In LM1, you learned to discover commands, use PowerShell Help, and retrieve information. In LM2, you will learn to store that information in variables and reuse it without running the original command again.

Follow along with your instructor or complete these activities independently if you are learning asynchronously.

**Estimated time:** 45 minutes, excluding access troubleshooting.

## Learning Objectives

- Create, display, and modify variables.
- Distinguish text, numbers, and command results stored in variables.
- Store and reuse PowerShell command output.
- Compare stored information with newly retrieved information.
- Use PowerShell Help to investigate commands.
- Document technical work in GitHub and conceptual understanding in Notion.

## Before You Begin

- Complete LM1 guided practice and review command discovery and Help.
- Open PowerShell in your assigned Azure Cloud Shell environment using the Canvas environment instructions.
- Verify access to your existing course GitHub repository and Notion knowledge base.
- Keep the same PowerShell session open throughout these activities.

> [!WARNING]
> Do not publish passwords, authentication codes, access tokens, tenant IDs, subscription IDs, or unredacted account information. Use fictional values for personal information in public documentation.

## Activity 1: Revisit Command Discovery

Run:

```powershell
Get-Command *process*
Get-Help Get-Process
```

Examine the results. Identify a command you recognize and consider how `Get-Command` and `Get-Help` serve different purposes. You do not need to execute the other commands returned by the search.

### Checkpoint

- [ ] I can discover commands and locate Help for a selected command.

## Activity 2: Create Variables

A variable is a named location used to store information. In PowerShell, a variable reference begins with a dollar sign (`$`). The assignment operator (`=`) assigns a value.

1. Create a variable using a fictional name or nickname:

   ```powershell
   $studentName = "PowerShell Student"
   ```

2. Display its value:

   ```powershell
   $studentName
   ```

3. Identify the variable name, assignment operator, and stored value in the first command.

Notice that assigning a value normally produces no displayed output. Referencing the variable displays its value.

### Checkpoint

- [ ] I can assign a value and retrieve it by referencing the variable.

## Activity 3: Modify Stored Values

1. Predict what the final line of this example will display.
2. Run each line individually:

   ```powershell
   $name = "Anakin"
   $name
   $name = "PowerShell Student"
   $name
   ```

3. Compare the two displayed values. Explain what happened to the original value when you assigned a new one.

### Checkpoint

- [ ] I can change a variable's value and verify the change.

## Activity 4: Explore Different Values

Variables can store different kinds of information.

1. Create these variables:

   ```powershell
   $school = "NWTC"
   $year = 2027
   $date = Get-Date
   $commandText = "Get-Date"
   ```

2. Display each variable individually:

   ```powershell
   $school
   $year
   $date
   $commandText
   ```

3. Compare `$date` and `$commandText`. Which assignment executes a command? Which stores its name as text?

> [!NOTE]
> Quoting `Get-Date` stores text rather than executing the cmdlet. The unquoted command in the assignment retrieves a date and time value. You will explore objects in more detail in a later module.

### Checkpoint

- [ ] I can distinguish literal text, numbers, and command results.

## Activity 5: Store Command Output

1. Run the following commands to collect information:

   ```powershell
   $myDate = Get-Date
   $myProcesses = Get-Process
   $myFiles = Get-ChildItem
   ```

2. Display the stored results:

   ```powershell
   $myDate
   $myProcesses
   $myFiles
   ```

3. Examine each result. Identify what kind of information each variable contains and one reason an administrator might want to reuse it.
4. Investigate the Help documentation for the following commands:

   ```powershell
   Get-Help Get-Date -Examples
   Get-Help Get-Process -Examples
   ```

   Identify one useful example and explain its purpose. If local Help is incomplete, consult [Microsoft PowerShell documentation](https://learn.microsoft.com/powershell/). Do not execute unfamiliar examples without understanding them.

> [!NOTE]
> `Get-Process` retrieves processes in the Cloud Shell environment, and `Get-ChildItem` retrieves items at the current PowerShell location. An empty directory can produce no displayed items without an error.

### Checkpoint

- [ ] I can store and display command results without rerunning the original commands.
- [ ] I can use Help to investigate a command example.

## Activity 6: Compare Stored and Current Information

1. Store the current date and time:

   ```powershell
   $savedDate = Get-Date
   ```

2. Wait at least five seconds.
3. Display the stored value, then retrieve the current date and time:

   ```powershell
   $savedDate
   Get-Date
   ```

4. Compare the displayed times. Did referencing `$savedDate` run `Get-Date` again?
5. Refresh the stored value and display it:

   ```powershell
   $savedDate = Get-Date
   $savedDate
   ```

Consider when an administrator might need to refresh previously collected information.

> [!IMPORTANT]
> Ordinary variables are not permanent file storage. If your PowerShell session ends, you normally need to recreate your variables. In LM3, you will begin saving commands in scripts so you can repeat your work.

### Checkpoint

- [ ] I can explain the difference between a stored result and a newly retrieved result.
- [ ] I can refresh a variable by assigning new command output.

## Activity 7: Document Your Learning

### GitHub: Technical Documentation

In your existing student repository, create `LM2/guided-practice.md`. Use the following headings to organize your work:

```markdown
# LM2 Guided Practice — Variables

## Variables Created

## Commands Used

## Stored and Current Information

## What I Learned
```

Record the variable assignments you practiced, representative commands, and a short comparison of your stored and current date results. Include your own observations rather than copying the instructions. Use fenced PowerShell code blocks and avoid pasting entire process listings or sensitive output.

Commit your changes and verify that the file is accessible to your instructor.

### Notion: Knowledge Development

Create an LM2 page in your existing PowerShell Intro knowledge base using the same structure as LM1:

```text
PowerShell Intro
└── LM2
    ├── Notes
    ├── Commands
    └── Reflections
```

- **Notes:** Explain what a variable is and why administrators use variables.
- **Commands:** Record one thing you learned from Help and one useful example from Activity 5, with an explanation.
- **Reflections:** Explain how an administrator might reuse stored information and identify one concept or question you still want to investigate.

### Checkpoint

- [ ] My guided practice file is committed to GitHub.
- [ ] My LM2 Notion pages contain my own explanations and observations.

## Troubleshooting

**Table: Troubleshooting**

| Issue | What to check |
| --- | --- |
| Assignment displays nothing | This is normal. Enter the variable name to display its value. |
| Variable displays nothing | Check spelling and confirm the assignment ran successfully in the current session. A command can also return no results. |
| Command name displays as text | Check whether you enclosed the command in quotation marks. |
| Stored date does not update | Run the assignment again to retrieve a new value. |
| Variables disappeared | Recreate them if the PowerShell session restarted. |
| Help examples are missing | Consult official Microsoft documentation. |
| GitHub file is missing | Verify the directory, filename, branch, and commit. |

## Completion Checklist

- [ ] Practiced command discovery and Help.
- [ ] Created, displayed, and modified variables.
- [ ] Stored text, numbers, and command output.
- [ ] Compared stored and newly retrieved information.
- [ ] Refreshed a stored value.
- [ ] Completed and committed GitHub documentation.
- [ ] Updated LM2 Notion pages.
- [ ] Removed sensitive information from documentation.

## Next Steps

Continue to the [LM2 operational lab](pi-lm2-lab.md) to apply these skills in an administrative scenario. Refer to Canvas for academic requirements and submission instructions.

## Key Takeaway

A variable lets you store information and reuse it. Retrieving a stored value is not the same as running the original command again.
