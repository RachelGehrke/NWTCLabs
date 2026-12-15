# LM1 Reading Practice: Discovering PowerShell

## Overview

IT professionals regularly encounter unfamiliar commands and technologies. This activity gives you an opportunity to use your textbook and PowerShell's discovery tools to investigate a command independently.

Unlike guided practice, you will choose what to investigate rather than follow a prescribed set of commands.

## Learning Objectives

- Connect concepts from the assigned reading to practical PowerShell use.
- Discover an unfamiliar cmdlet using `Get-Command`.
- Investigate command documentation using `Get-Help`.
- Safely execute a read-only command and interpret its output.
- Document your findings in GitHub.

## Before You Begin

- Complete LM1 guided practice and the operational lab.
- Verify access to Azure Cloud Shell in PowerShell mode and your course GitHub repository.
- Read Chapters 1, 2, and 3 of *Learn PowerShell in a Month of Lunches, Fourth Edition*.
- Review the assignment requirements and AI usage expectations in Canvas.

## Activity 1: Choose a Topic

Choose a topic that interests you, such as files, locations, dates, or PowerShell commands themselves. Avoid repeating the commands investigated during guided practice or the operational lab.

Write down one question you would like PowerShell to help you answer about your current environment.

## Activity 2: Discover a Command

Use `Get-Command` to search for commands related to your topic. You may search by noun or use a wildcard pattern.

The following is a syntax example, not a required search:

```powershell
Get-Command -Verb Get -Noun '*Topic*'
```

Replace `Topic` with a relevant search term. If no results appear, try a broader or different term.

Select one unfamiliar command whose CommandType is `Cmdlet`. Choose a read-only command that can run in your current environment without creating, modifying, or deleting resources. A `Get` verb is a useful starting point, but it does not replace reviewing documentation.

Record your search command, selected cmdlet, and why you selected it.

## Activity 3: Investigate the Help Documentation

Use `Get-Help` to investigate your selected cmdlet. Replace `CommandName` with its actual name.

```powershell
Get-Help CommandName
Get-Help CommandName -Examples
```

Identify:

- The purpose of the cmdlet.
- One parameter and what it controls.
- One example from the documentation and what it demonstrates.

If local Help is incomplete, consult the [official PowerShell documentation](https://learn.microsoft.com/powershell/) and record the source URL. Do not execute an example until you understand its purpose.

## Activity 4: Test Your Discovery

Choose a simple, read-only invocation of your selected cmdlet based on the documentation. Execute it in Azure Cloud Shell.

Record the exact command you executed and summarize the output in your own words. Explain whether it helped answer your original question.

If the command requires unavailable resources, additional permissions, or a different operating system, document the limitation and select another suitable cmdlet. Do not create Azure resources, change permissions, or install software for this activity.

## Activity 5: Document Your Investigation

Create the following file in your student GitHub repository:

```text
LM1/reading-assignment-1.md
```

Use this structure:

```markdown
# LM1 Reading Assignment

## Chapters Read

## Investigation Question

## Command Discovery

## Help Investigation

## Command Test and Results

## Connection to the Reading

## Sources
```

Under Connection to the Reading, identify one concept from Chapters 1–3 that helped you complete this investigation. Explain the connection in your own words.

Include the search command, selected cmdlet, reason for selecting it, Help findings, exact test command, and a short sanitized summary of the results in the appropriate sections. Cite any documentation consulted. Commit your completed file to GitHub.

Do not include credentials, tokens, subscription or tenant IDs, personal information, or other sensitive environment details. Do not copy entire command outputs or Help pages.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| Search returns no commands | Try a different noun or broader wildcard. |
| Help examples are missing | Consult official Microsoft documentation. |
| Command is unavailable on Linux | Choose a cmdlet supported by your Cloud Shell environment. |
| Command requires permissions or resources | Choose a different read-only cmdlet. |
| Output is confusing | Review the Help description and identify what you can explain. |

## Completion Checklist

- [ ] Read Chapters 1–3.
- [ ] Formulate an investigation question.
- [ ] Discover an unfamiliar cmdlet.
- [ ] Investigate its purpose, one parameter, and one Help example.
- [ ] Safely execute the command and interpret the results.
- [ ] Connect the investigation to the reading.
- [ ] Document and commit the completed Markdown file.
- [ ] Verify that no sensitive information is included.

## Next Steps

Return to Canvas to complete the LM1 Reading Assignment: GitHub and LM1 Reading Assignment: Notion Reflection. Canvas contains the grading criteria, reflection questions, and submission requirements.

## Key Takeaway

The goal is not to memorize a new command. The goal is to become comfortable finding, understanding, and responsibly using commands you have never encountered before.
