# LM2 Reading Practice: Running Commands

[Return to LM2](README.md)

## Overview

IT administrators often need to adjust how a command runs to retrieve information relevant to a particular task. In this activity, you will independently investigate a PowerShell parameter and use variables to compare the results of two command invocations.

## Learning Objectives

- Connect concepts from the assigned reading to practical PowerShell use.
- Discover a read-only cmdlet and investigate its parameters using PowerShell Help.
- Predict and test how a parameter affects command behavior.
- Store and retrieve command output using variables.
- Document and interpret technical results.

## Before You Begin

- Complete LM2 guided practice and the operational lab.
- Verify access to Azure Cloud Shell in PowerShell mode and your student GitHub repository.
- Read Chapter 4, *Running Commands*, in *Learn PowerShell in a Month of Lunches, Fourth Edition*.
- Review the assignment requirements and AI usage expectations in Canvas.

## Activity 1: Develop an Investigation Question

Choose a topic related to your PowerShell environment, such as files, commands, or system information. Develop a question about how changing a command parameter might affect the information returned.

Choose an investigation different from the `Get-Date` parameter experiment in the operational lab. You may refine your question after reviewing Help.

## Activity 2: Discover a Command

Use `Get-Command` to find a cmdlet related to your question. The following is a syntax example; replace `Topic` with a relevant search term.

```powershell
Get-Command -Verb Get -Noun '*Topic*'
```

Select a read-only cmdlet that works in your current environment and can be run both with and without your chosen parameter. Keep any other required arguments the same in both tests. Prefer a command with manageable, non-sensitive output.

Record your search command, selected cmdlet, and reason for selecting it.

## Activity 3: Investigate a Parameter

Replace `CommandName` and `ParameterName` with the actual names in these syntax examples.

```powershell
Get-Help CommandName
Get-Help CommandName -Examples
Get-Help CommandName -Parameter ParameterName
```

Identify the purpose of the cmdlet, one optional parameter that changes its output or selection of information, whether that parameter requires a value, and one relevant documentation example. Predict what will change when you use the parameter.

If local Help is incomplete, consult the [official PowerShell documentation](https://learn.microsoft.com/powershell/) and record the source URL.

> [!IMPORTANT]
> Choose a parameter that returns information rather than modifying resources or only changing display formatting. Do not use `-WhatIf`, `-Confirm`, or a parameter that requires elevated permissions for this experiment. Review the command's behavior before executing it.

## Activity 4: Execute and Store Results

Run your selected cmdlet without the chosen parameter and assign its output to a variable. Run it again with the parameter and assign the output to a different variable.

The following is a syntax pattern, not executable code. Replace the placeholder command and parameter with your own selection, include a parameter value if required, and retain any other necessary arguments in both invocations.

```powershell
$baseline = CommandName
$modified = CommandName -ParameterName
```

Display the stored results:

```powershell
$baseline
$modified
```

Record both exact command assignments and sanitized summaries of the results. Assignment normally does not display the captured output; referencing the variables lets you inspect it.

## Activity 5: Compare and Interpret

Compare the stored results without rerunning the original commands.

- What changed when you included the parameter?
- What stayed the same?
- Did the observed behavior match your prediction? Explain any difference.
- How might this parameter help an administrator retrieve more relevant information?

If the outputs are identical, investigate whether the parameter was effective for your environment. Record your observation and adjust your test or select another suitable parameter if necessary. Preserve evidence of your investigation rather than inventing a difference.

> [!NOTE]
> Some information changes naturally between command executions. Consider whether an observed difference is caused by the parameter or by a change in the environment. You do not need to use comparison operators, pipelines, or object methods for this activity.

## Activity 6: Document Your Investigation

Create the following file in your student GitHub repository:

```text
LM2/reading-assignment-2.md
```

Use this structure:

```markdown
# LM2 Reading Assignment

## Chapter Read

## Investigation Question

## Command Discovery

## Parameter and Help Investigation

## Prediction

## Command Tests and Stored Results

## Comparison and Interpretation

## Connection to the Reading

## Sources
```

Include your search command, selected cmdlet, parameter findings, documentation example, prediction, both command assignments, sanitized results, and comparison in the appropriate sections.

Under Connection to the Reading, identify one concept from Chapter 4 that helped you complete your investigation. Explain the connection in your own words.

Use fenced PowerShell code blocks for commands and distinguish commands from output. Cite documentation consulted and commit your completed file to GitHub.

> [!WARNING]
> Do not publish credentials, access tokens, tenant IDs, subscription IDs, account identifiers, or sensitive environment details. Summarize or redact output as needed. Do not copy entire Help pages.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| No matching commands | Try a broader search term. |
| Help is incomplete | Consult official Microsoft documentation. |
| Command prompts for input | Review required parameters or choose a different cmdlet. |
| Parameter is not recognized | Verify spelling and availability in your installed PowerShell version. |
| Parameter produces no visible difference | Review Help and choose a suitable value or another parameter. |
| Variable appears empty | Review command errors and whether the command returned any matching information. |
| Cloud Shell session restarted | Recreate your variables by rerunning the original read-only assignments. |
| Command requires unavailable resources or permissions | Select a different read-only cmdlet; do not create resources or change permissions. |

## Completion Checklist

- [ ] Read Chapter 4.
- [ ] Develop an investigation question.
- [ ] Discover a suitable read-only cmdlet.
- [ ] Investigate an optional parameter and predict its behavior.
- [ ] Execute both command variations and store their output separately.
- [ ] Display and compare the stored results.
- [ ] Explain the connection to the reading.
- [ ] Cite documentation sources.
- [ ] Review documentation for sensitive information and commit the file.

## Next Steps

Return to Canvas for the LM2 Reading Assignment GitHub and Notion submission requirements, reflection questions, and grading criteria.

## Key Takeaway

Understanding parameters helps you control the information a command retrieves. Variables let you retain that information and examine it again without repeatedly executing the original command.
