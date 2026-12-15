# LM5 Reading Practice: Connecting Commands with the PowerShell Pipeline

[Return to LM5](README.md)

## Overview

Administrators use pipelines to answer specific questions about systems. In this practice, you will turn the Windows service report plan from guided practice into a working pipeline, investigate how command order affects results, and independently design another read-only administrative report.

**Estimated time:** 40–55 minutes, excluding textbook reading and Notion reflection.

## Learning Objectives

- Connect compatible PowerShell commands using the pipeline.
- Discover and select properties relevant to an administrative question.
- Compare original and selected objects and explain the effect of pipeline order.
- Store and reuse original objects and selected report information.
- Independently construct and verify an administrative pipeline.
- Evaluate AI-generated explanations using technical evidence.

## Before You Begin

- Complete LM5 guided practice and the operational lab.
- Read Chapter 7 of *Learn PowerShell in a Month of Lunches, Fourth Edition* (Adding Commands to the Pipeline).
- Open your existing student repository in VS Code on your assigned Windows development VM.
- Verify PowerShell 7 using `$PSVersionTable`.
- Review the reading assignment and AI expectations in Canvas.
- Review your service report plan from guided practice.

Azure PowerShell authentication is not required for these exercises.

> [!IMPORTANT]
> Use read-only commands. Do not start, stop, restart, or modify services or other resources. Do not publish credentials, sensitive paths, account details, or complete system inventories. Do not provide sensitive information to AI tools.

## Activity 1: Discover Windows Service Objects

Run:

```powershell
Get-Command Get-Service
Get-Help Get-Service -Examples
Get-Service
Get-Service | Get-Member
```

Revisit your guided practice service report plan. Identify the returned object type and at least three useful properties. Compare the default display with the available properties. Record one useful Help finding (consult official Microsoft Learn documentation if local Help is incomplete).

**Checkpoint:** Explain what objects `Get-Service` returns and why the default display does not necessarily show all available information.

## Activity 2: Select Useful Service Properties

Run:

```powershell
Get-Service | Select-Object Name, Status
```

Identify one additional useful property using your Activity 1 findings. Predict the results of adding it to the pipeline, then construct and execute your own three-property pipeline. Record representative results for no more than three non-sensitive services, your prediction, and the administrative purpose of each selected property.

**Checkpoint:** Explain why the selected information is useful for your service inventory question. Selecting properties does not change service configuration.

## Activity 3: Investigate Pipeline Order

Predict what each of these pipelines will return before running it:

```powershell
Get-Service | Select-Object Name, Status | Get-Member
Get-Service | Get-Member | Select-Object Name, MemberType
```

Compare the results with `Get-Service | Get-Member` from Activity 1. Record the selected service object type from the first pipeline and explain what the rows of the second pipeline describe. In the second pipeline, `Select-Object` receives member-description objects, not the original service objects. If useful, investigate the output of `Get-Service | Get-Member` with another `Get-Member` stage.

Explain why the two pipelines answer different questions. Identify which pipeline investigates the structure of a selected service report and which produces a focused list of member descriptions. Neither is the final service inventory itself.

**Checkpoint:** Explain why command order matters and what each stage receives and returns.

## Activity 4: Store and Reuse Service Information

Run:

```powershell
$services = Get-Service
$serviceReport = $services | Select-Object Name, Status
$services | Get-Member
$serviceReport | Get-Member
$serviceReport
```

Using `$services`, construct a different selection that answers another service inventory question. Do not retrieve the services again for this alternative selection.

Record the two stored object types, the properties available in each, your alternative pipeline, and representative sanitized results. Explain which variable you would retain if you expected to create several reports and why. Storing objects does not guarantee that every original property is an immutable snapshot of system state.

**Checkpoint:** Explain why selecting a property from stored objects does not remove it from the original objects.

## Activity 5: Independent Administrative Investigation

Choose a realistic administrative question that can be answered with a local, read-only PowerShell command not already investigated in LM5. Possible topics include installed PowerShell modules, time zone information, or files in a non-sensitive directory. Do not use Azure VMs, processes, dates, or services for this activity.

1. State your administrative question.
2. Discover a suitable command using `Get-Command` and investigate its functionality using `Get-Help` or official documentation.
3. Retrieve objects and investigate their members using `Get-Member`.
4. Identify at least two useful properties and explain their relevance.
5. Predict the output of a pipeline that selects those properties.
6. Construct and execute the pipeline, storing its results in a descriptive variable.
7. Investigate the selected objects using `Get-Member` and display the stored report.
8. Compare predicted and actual results. Correct or refine your pipeline if necessary and retest.

Record your question, discovery evidence, commands, representative sanitized results, and whether the report answers your question. A simple, well-justified pipeline is sufficient; no additional script file is required.

**Checkpoint:** Explain how you verified that your pipeline answers the original administrative question.

## Activity 6: AI Investigation and Verification

Ask an AI tool:

> Explain the PowerShell pipeline to a beginner. Explain how Select-Object changes resulting objects, why pipeline order matters, and how storing original objects differs from storing selected objects. Include safe read-only examples and links to official Microsoft documentation. Use only techniques appropriate for a beginner.

Identify at least two distinct technical claims. For each claim:

- Record the claim in your own words.
- Compare it with the assigned reading and your observations.
- Verify it using PowerShell Help, official Microsoft documentation, or a safe read-only test. Check any AI-provided links before relying on them.
- Classify the claim as Supported, Incomplete, Incorrect, or Not yet verified, and explain your evidence and reasoning.

If a proposed command is unfamiliar or modifies system state, do not execute it. Choose a safe verification approach instead.

Reflect on whether the explanation made sense, whether it matched the reading, and what you would still want to verify before relying on it professionally.

**Checkpoint:** Explain why a plausible AI explanation is not sufficient evidence of command behavior.

## Activity 7: Document and Preserve Your Findings

Create `LM5/reading-assignment-5.md` in your student repository. Use the following headings:

```markdown
# LM5 Reading Assignment

## Reading Completed
## Key Takeaways
## Windows Service Object Investigation
## Property Selection
## Pipeline Order Investigation
## Stored Pipeline Results
## Independent Administrative Investigation
## AI Investigation and Verification
## Connection to the Reading
## Sources
```

Record Chapter 7 and three meaningful takeaways. Include evidence and explanations from Activities 1–6 under the corresponding headings. In Connection to the Reading, explain how at least one concept from the chapter helped you understand your results, how pipelines could help you as an administrator, and one question you still have.

Use fenced PowerShell code blocks, concise representative sanitized output, and source links. Record the AI tool, prompt, claims, verification evidence, and assistance used. Do not fabricate results or reproduce full inventories.

From the repository root, review and preserve your work:

```powershell
git status
git add LM5/reading-assignment-5.md
git diff --staged
git commit -m "Document LM5 pipeline reading investigation"
git push
git status
```

Review the staged changes before committing. If unrelated changes are staged, resolve them before committing. Verify that the intended file is available in GitHub and that your instructor has access.

**Checkpoint:** Your documentation shows actual technical evidence, independent reasoning, and verified claims rather than only copied commands.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Recommended action |
|---|---|
| Get-Service is unavailable | Verify that you are using the assigned Windows VM and PowerShell 7. |
| A service property is blank or unavailable | Investigate the object with Get-Member and choose another useful readable property. Do not change permissions or service configuration. |
| Selected output is unexpected | Verify property names and investigate the objects received at each pipeline stage. |
| Help is incomplete | Consult official Microsoft Learn documentation and record the source. |
| AI recommends advanced or modifying commands | Do not execute them; use a safe read-only verification approach. |
| Git cannot find the repository | Return to the known repository root and run git status. |
| Git push fails | Review the error and approved Git troubleshooting guidance; do not force push. |

## Completion Checklist

- [ ] Chapter 7 completed and three key takeaways recorded.
- [ ] Service objects investigated and useful properties identified.
- [ ] Independent service property selection tested.
- [ ] Pipeline order compared and explained.
- [ ] Original and selected stored objects compared and reused.
- [ ] Independent administrative question answered using a tested pipeline.
- [ ] At least two AI claims evaluated using evidence.
- [ ] Connection to the reading and remaining question documented.
- [ ] Technical documentation sanitized, committed, pushed, and verified.

## Next Steps

Return to Canvas for the GitHub submission and separate Notion reading reflection requirements. Follow each assignment's AI designation. Save and push your work and follow the approved Azure VM shutdown and deallocation procedure when finished.

## Key Takeaway

A useful pipeline begins with an administrative question. Discover the available information, select what is relevant, and verify that the resulting objects answer your question. In LM6, you will build on these skills by filtering objects according to specific requirements.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Retained Chapter 7, pipeline practice, reading takeaways, and AI reflection; replaced repeated Azure and date examples with service reporting, pipeline order comparisons, stored results, independent investigation, and structured AI verification. |
