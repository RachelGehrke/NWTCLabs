# LM4 Reading Practice: Connecting Commands and Investigating Objects

[Return to LM4](README.md)

## Overview

PowerShell commands can pass structured objects to other commands through the pipeline. In this practice, you will investigate unfamiliar objects, compare direct and stored command results, and explore how `Get-Member` receives objects through the pipeline.

**Estimated time:** 35–50 minutes, excluding textbook reading and Notion reflection.

## Learning Objectives

- Explain how objects move between commands through a pipeline.
- Distinguish displayed output from underlying object information.
- Independently discover object types and retrieve useful property values.
- Compare direct and stored object investigations.
- Evaluate AI-generated technical explanations using evidence.

## Before You Begin

- Complete LM4 guided practice and the operational lab.
- Read Chapter 6 of *Learn PowerShell in a Month of Lunches, Fourth Edition*.
- Open your existing student repository in VS Code on your assigned Windows development VM.
- Verify that your terminal is running PowerShell 7 using `$PSVersionTable`.
- Review the reading assignment and AI usage expectations in Canvas.

> [!IMPORTANT]
> Use read-only commands. Do not invoke unfamiliar methods or modify services, files, or Azure resources. Do not publish credentials, sensitive paths, account details, or complete system inventories. Do not provide sensitive information to AI tools.

## Activity 1: Observe Objects Moving Through the Pipeline

Run the following commands separately:

```powershell
Get-Culture
Get-Culture | Get-Member
```

Compare the results. Identify the object type, three available properties, and one method without invoking it. Explain what the command on the left of the pipe returns and what the command on the right does with that information.

Investigate `Get-Help Get-Member` and record one useful finding. If local Help is incomplete, consult the official Microsoft Learn documentation.

**Checkpoint:** Explain why the second command displays member information rather than the default culture display.

## Activity 2: Compare Direct and Stored Objects

Run:

```powershell
$culture = Get-Culture
$culture | Get-Member
$culture.Name
$culture.DisplayName
```

Compare the member information with Activity 1. Store one property value in a new variable and investigate that variable using `Get-Member`.

Record the original object type, the property selected, its representative value, and the type of the stored property value. Explain whether storing the original object changed its available members.

**Checkpoint:** Explain the difference between passing an object to `Get-Member` and retrieving a property value with dot notation.

## Activity 3: Investigate Multiple Objects

From your repository root, run:

```powershell
Get-ChildItem
Get-ChildItem | Get-Member
```

If your repository contains no items, use another approved, nonempty filesystem directory. Do not create or modify files for this activity.

Identify the distinct object types reported by `Get-Member`. Depending on the contents, you may see file objects, directory objects, or both. Record up to three non-sensitive item names or general descriptions and two useful properties of one returned type.

Explain why the member listing is not necessarily repeated for every item returned by `Get-ChildItem`. Compare this investigation with the single culture object in Activity 1.

**Checkpoint:** Explain how one pipeline can pass multiple objects to another command.

## Activity 4: Independently Investigate an Unfamiliar Object

Choose a safe, read-only cmdlet that you have not already investigated in LM4 guided practice, the lab, or this reading practice. For example, investigate an appropriate command related to time zones or installed PowerShell modules. Choose a command that returns an object with useful properties.

1. Formulate a question about information an administrator might need.
2. Use `Get-Command` to discover an appropriate cmdlet.
3. Use `Get-Help` or official documentation to investigate its purpose and safe usage.
4. Predict what kind of information the command will return.
5. Run the command and use a pipeline to `Get-Member` to identify its object type and available members.
6. Store the returned object or objects in a descriptive variable.
7. Retrieve at least two useful property values using dot notation.
8. Compare your prediction with your actual observations and explain a realistic administrative use for the selected properties.

Record your question, discovery commands, Help finding and source, prediction, commands, object type, selected properties, representative sanitized values, and conclusions. If a property is unavailable or empty, investigate why or choose another appropriate property.

**Checkpoint:** Explain how you discovered useful information without being given the property names in advance.

## Activity 5: Evaluate an AI Explanation

Using an approved AI tool, ask:

> Explain the difference between a PowerShell object and a PowerShell property. Explain how the pipeline passes objects to Get-Member, including when a command returns multiple objects. Include safe read-only examples and official Microsoft documentation links.

Record the AI tool, prompt, and at least two distinct technical claims. Compare each claim with Chapter 6, PowerShell Help, official documentation, and your actual observations. Verify that any cited links support the claims. Safely test claims where practical; do not execute unfamiliar modifying commands.

Classify each claim as **Supported**, **Incomplete**, **Incorrect**, or **Not yet verified**, and explain your reasoning. An accurate AI response is acceptable; you do not need to find an error.

Explain whether the response helped, whether it matched your reading, and what you would still want to verify. Distinguish AI explanations from your own observations and conclusions.

**Checkpoint:** Identify evidence that supports or challenges each claim.

## Activity 6: Document Your Technical Findings

Create `LM4/reading-assignment-4.md` in your student repository using these headings:

```markdown
# LM4 Reading Assignment

## Reading Completed
## Key Takeaways
## Objects and the Pipeline
## Direct and Stored Object Investigation
## Multiple Object Investigation
## Independent Object Investigation
## AI Investigation and Verification
## Connection to the Reading
## Sources
```

Record Chapter 6 under Reading Completed and three key takeaways from the chapter. Include the evidence requested in Activities 1–5 under the corresponding headings. Use fenced code blocks for commands and representative output. Under Connection to the Reading, explain how one concept from the chapter relates to your actual investigation and why it is useful to an administrator. Include relevant sources and AI assistance according to the Canvas assignment requirements.

From your repository root, review and preserve your work:

```powershell
git status
git add LM4/reading-assignment-4.md
git diff --cached
git commit -m "Document LM4 object and pipeline exploration"
git push
git status
```

Stop if unrelated changes are staged; resolve them before committing. Verify that your file is available on GitHub and accessible to your instructor.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested approach |
|---|---|
| Get-Member receives no objects | Run the source command separately and confirm that it returns information. |
| Property is missing or empty | Check the object type and member names; investigate or choose another property. |
| Get-Member lists more than one type | Check whether the source command returns different kinds of objects. |
| Help is incomplete | Consult official Microsoft Learn documentation and record the source. |
| AI suggests an unfamiliar or modifying command | Do not execute it; verify documentation and choose a safe read-only alternative. |
| Git cannot find the repository | Return to the known repository root and run `git status`. |

## Completion Checklist

- [ ] Chapter 6 completed and three key takeaways recorded.
- [ ] Direct pipeline and stored object investigations completed.
- [ ] Object and property value types compared.
- [ ] Multiple-object pipeline investigated.
- [ ] Additional unfamiliar object independently investigated.
- [ ] At least two AI claims evaluated using evidence.
- [ ] Connection to the reading explained.
- [ ] Technical documentation sanitized, committed, pushed, and verified.

## Next Steps

Return to Canvas for the GitHub submission and separate Notion reading reflection requirements. Follow each assignment's AI designation. Save and push your work and follow the approved Azure VM deallocation procedure when finished.

## Key Takeaway

PowerShell pipelines pass objects between commands. Understanding what those objects contain helps you choose useful information for future reporting and automation. In LM5, you will build on this foundation by selecting and organizing information from objects.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained object investigation, reading takeaways, and AI reflection; added direct and stored pipeline comparisons, multiple-object exploration, independent discovery, and structured AI verification. |
