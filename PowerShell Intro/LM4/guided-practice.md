# LM4 Guided Practice: Understanding PowerShell Objects and Properties

[Return to LM4 overview](README.md)

## Overview

In LM1 you discovered commands, in LM2 you stored their results, and in LM3 you developed reusable scripts. In LM4 you will investigate what those commands actually return.

Follow along with your instructor or complete these activities independently. Predict results before running commands and compare your predictions with actual observations.

**Estimated time:** 75–100 minutes of active practice, integrated with the lecture; excludes unexpected access troubleshooting.

## Learning Objectives

- Distinguish objects, properties, property values, and methods.
- Explain the difference between displayed output and underlying objects.
- Use `Get-Member` to discover object types and members.
- Retrieve and store property values using dot notation.
- Investigate single objects and collections of local and Azure objects.
- Verify AI-generated technical information.
- Develop, test, and preserve a reusable object investigation script.

## Before You Begin

- Complete LM3 guided practice and use your existing assigned Windows development VM.
- Open your cloned course repository in VS Code with a PowerShell 7 terminal.
- Review the approved Azure authentication and VM management procedures in Canvas.
- Use read-only commands throughout this practice. Do not invoke unfamiliar methods or modify Azure resources.

> [!WARNING]
> Do not publish credentials, tokens, tenant or subscription IDs, account details, sensitive paths, or confidential resource names. Sanitize command output before committing it or sharing it with an AI tool.

## Activity 1: Verify Your Environment and Review Variables

From the repository root, run:

```powershell
$PSVersionTable
Get-Location
git status
```

Confirm PowerShell 7 and the correct repository. Preserve any outstanding work before synchronizing. If the working tree is clean, run `git pull`. If conflicts occur, stop and consult your instructor; do not force push or reset your work.

Create and display a variable:

```powershell
$currentDate = Get-Date
$currentDate
```

Consider what is stored: a text string, a date object, or something else? Record your prediction before investigating it.

### Checkpoint

- [ ] I am working in the correct environment and have predicted what the variable contains.

## Activity 2: Explore Displayed Output and Objects

Run:

```powershell
Get-Date
Get-Location
```

Compare the displayed results. Identify information that each command appears to provide. Consider what additional information might be available but not displayed.

An object groups related information and associated operations. A property describes information associated with an object; a property value is the specific information returned by that property. A method represents an operation associated with an object.

For example, a student record might have a `Program` property with a value of `Cybersecurity`. This is an analogy, not an actual PowerShell object you need to create.

### Checkpoint

- [ ] I can distinguish an object, a property, and a property value, and explain why displayed output might not show every property.

## Activity 3: Investigate Objects Using Get-Member

Review the command using familiar discovery tools:

```powershell
Get-Command Get-Member
Get-Help Get-Member -Examples
Get-Date | Get-Member
```

The pipe passes the returned object to `Get-Member`. We will investigate pipelines in more depth in LM5.

Examine the output columns: `TypeName`, `Name`, `MemberType`, and `Definition`. Identify the object type, three properties, and one method. Do not invoke the method.

Now compare the members of another object:

```powershell
Get-Location | Get-Member
```

Identify its type and two useful properties. Explain why its members differ from those of the date object.

If local Help is incomplete, consult [Get-Member documentation](https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/get-member).

### Checkpoint

- [ ] I can identify object types, properties, and methods using Get-Member.

## Activity 4: Retrieve and Store Property Values

Use the date object stored earlier (recreate it if you opened a new terminal):

```powershell
$currentDate = Get-Date
$currentDate | Get-Member
$currentDate.DayOfWeek
$currentDate.Year
$currentDate.Month
```

The dot separates the stored object from the property name. Choose another property discovered using `Get-Member`, predict its value, and retrieve it.

Store a single property value:

```powershell
$currentYear = $currentDate.Year
$currentYear
$currentDate | Get-Member
$currentYear | Get-Member
```

Compare the two object types. Explain what information each variable contains and why the year value has different members from the original date object.

Connect this to LM3:

```powershell
$currentLocation = Get-Location
$currentLocation.Path
```

Record the meaning of `.Path`, using a sanitized location in your documentation.

### Checkpoint

- [ ] I can retrieve property values and distinguish storing an entire object from storing a specific property value.

## Activity 5: Investigate Azure Objects and Collections

First investigate local process objects:

```powershell
$processes = Get-Process
$processes | Get-Member
$processes.ProcessName
```

Observe that `Get-Process` normally returns multiple objects. `Get-Member` describes the members of each distinct object type rather than repeating the same member list for every process. Accessing a property on a collection can return values from its individual objects.

Record up to three non-sensitive example process names, the object type, and one useful property not obvious in the default display. Do not stop or modify processes.

Next verify Azure module availability:

```powershell
Get-Command Get-AzContext, Get-AzSubscription
```

If a command is unavailable, follow the LM3 approved module installation procedure. Authenticate using the approved course procedure if necessary.

```powershell
Get-AzContext
```

Privately verify your assigned tenant and subscription. Stop and contact your instructor if the context is missing or incorrect.

```powershell
Get-AzSubscription
Get-AzSubscription | Get-Member
$subscriptions = Get-AzSubscription
$subscriptions | Get-Member
$subscriptions.Name
$subscriptions.State
```

Compare default output with discovered members. Identify the subscription object type and three useful properties. Retrieve one additional non-sensitive property value if appropriate. Record property names and sanitized observations, not raw subscription output.

You may receive one or several subscriptions. Explain how this differs from the single date object. Available subscriptions are not necessarily the same as the active Azure context.

> [!NOTE]
> Collections are introduced here for awareness. You do not need to use loops, filtering, or Select-Object in this activity.

### Checkpoint

- [ ] I can investigate local and Azure objects and explain the difference between a single object and multiple returned objects.

## Activity 6: Investigate and Verify AI-Generated Information

Use an instructor-approved AI tool to investigate these prompts:

1. Explain a PowerShell object like I am a beginner.
2. Explain the difference between a PowerShell object and a property. Include a read-only PowerShell example demonstrating how to retrieve a property value.

Apply the LM3 workflow: Ask → Examine → Verify → Test → Evaluate → Document.

- Identify at least one specific technical claim from the responses.
- Compare it with your lecture notes, PowerShell Help, and official documentation such as [about_Objects](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_objects).
- Test an appropriate read-only example in PowerShell. Review it before running it; do not execute unfamiliar methods or commands that change system state.
- Classify the claim as Supported, Incomplete, Incorrect, or Not yet verified. Explain your evidence.
- Record the tool, prompts, relevant claim, sources, actual observation, and your conclusion. Explain whether the explanation improved your understanding.

An accurate AI response is a valid outcome. You do not need to find a mistake.

### Checkpoint

- [ ] I can evaluate an AI-generated technical claim using evidence rather than accepting it automatically.

## Activity 7: Complete the Object Challenge and Develop a Script

Review your findings for `Get-Date`, `Get-Process`, and `Get-AzSubscription`. For each, identify its returned object type, three interesting properties, at least one retrieved property value, and a realistic administrative use. Reuse evidence from earlier activities rather than repeating all commands unnecessarily.

From the repository root, create the `LM4` folder if needed. In VS Code, create `LM4/lm4-lecture.ps1` with the following starter script:

```powershell
# Investigating PowerShell objects
$currentDate = Get-Date
$currentLocation = Get-Location

# Retrieve useful property values
$currentDate.DayOfWeek
$currentDate.Year
$currentLocation.Path
```

Save and run from the repository root:

```powershell
.\LM4\lm4-lecture.ps1
```

Now independently discover another local, read-only object using `Get-Command`, `Get-Help`, and `Get-Member` as needed. Choose a useful property, store the returned object in a descriptive variable, and add property retrieval to your script. Predict the result, save, execute again, and verify that the original and new output are present. Correct and retest if necessary.

Keep the script independent of Azure authentication so it can be rerun locally. Do not hardcode credentials or private paths.

Preserve your working script:

```powershell
git status
git add LM4/lm4-lecture.ps1
git diff --cached
git commit -m "Create LM4 object investigation practice script"
git push
```

Review the staged changes before committing. If unrelated changes are staged, resolve them safely before proceeding. Verify the script on GitHub.

### Checkpoint

- [ ] I have developed, extended, tested, and committed a working script that retrieves useful property values.

## Activity 8: Document Technical Findings and Reflections

### GitHub Documentation

Create `LM4/guided-practice.md` in your student repository using these headings:

```markdown
# LM4 Guided Practice

## Objects Investigated

## Object Types

## Properties and Property Values

## Stored Objects

## Azure Object Exploration

## AI Investigation

## Object Investigation Script

## What I Learned
```

Include representative commands, sanitized results, predictions, comparisons, and explanations from the activities. Include your AI investigation and sources. Link to your script using `[Object investigation script](lm4-lecture.ps1)`. Use fenced code blocks and distinguish commands from output. Explain one concept you understand better and one remaining question.

From the repository root:

```powershell
git status
git add LM4/guided-practice.md
git diff --cached
git commit -m "Document LM4 guided practice"
git push
git status
```

Verify that both files are available on GitHub and the relative script link works.

### Notion Documentation

Maintain your existing knowledge base structure:

```text
PowerShell Intro
└── LM4
    ├── Notes
    ├── Commands
    └── Reflections
```

Record your understanding of objects, properties, methods, default output, Get-Member, and dot notation. Include useful command examples, troubleshooting observations, and questions in your own words. Consider how property values could support administrative scripts. These notes prepare you for the separate lab reflection.

### End Your Azure Session

Save and push your work. When finished, follow the course-approved VM shutdown and deallocation procedure. Verify **Stopped (deallocated)** in Azure. Other resources may still incur charges. Do not delete course resources unless instructed.

### Checkpoint

- [ ] My technical findings and script are available in GitHub, my conceptual notes are in Notion, and I have followed the VM shutdown instructions when finished.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| Get-Member receives no input | Verify the command or variable actually returned an object. |
| Property returns no value | Check spelling and available members; some properties may legitimately be empty. |
| Property values appear as multiple lines | Check whether the command returned multiple objects. |
| Get-Method is not recognized | Use Get-Member to discover methods and properties. |
| Azure cmdlet unavailable | Check Az.Accounts and follow approved LM3 setup. |
| Azure context incorrect | Stop and verify assigned tenant and subscription before continuing. |
| Script not found | Check repository location, filename, and extension. |
| Script execution blocked | Inspect execution policy and consult approved course guidance; do not bypass security controls. |
| Git synchronization fails | Check git status and the exact error; preserve local work and seek assistance if needed. |
| AI claim cannot be verified | Document uncertainty and consult authoritative sources. |

## Completion Checklist

- [ ] Development environment and repository verified.
- [ ] Displayed output compared with underlying objects.
- [ ] Object types, properties, and methods investigated.
- [ ] Individual property values retrieved and stored.
- [ ] Local and Azure objects and collections investigated.
- [ ] AI claim evaluated using technical evidence.
- [ ] Object investigation script developed, tested, and pushed.
- [ ] GitHub documentation and Notion notes completed.
- [ ] VM deallocated when finished.

## Next Steps

Return to Canvas for the LM4 operational lab and assessment requirements. You will apply these skills more independently. In LM5, you will learn to connect commands and select useful information from objects.

## Key Takeaway

PowerShell returns structured objects, not merely displayed text. Retrieve objects, examine their members, and understand their property values before using them in scripts and automation.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained date, process, Azure, and AI investigations; added explicit property access, object type comparisons, collection awareness, reusable script development, and documentation checkpoints. |
