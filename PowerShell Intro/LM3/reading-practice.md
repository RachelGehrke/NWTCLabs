# LM3 Reading Practice: Working with PowerShell Providers

[Return to LM3](README.md)

## Overview

PowerShell providers make different types of data accessible through a consistent navigation model. In this activity, you will explore providers and drives, compare familiar navigation commands across resources, and verify an AI-generated explanation using documentation and direct observation.

**Estimated time:** 40–55 minutes, excluding assigned reading and Notion reflection.

## Learning Objectives

- Identify available PowerShell providers and drives.
- Explain the relationship between a provider and a PowerShell drive.
- Use familiar navigation commands across different providers.
- Store and reuse location information using a variable.
- Investigate a provider using PowerShell Help and official documentation.
- Evaluate AI-generated information using technical evidence.

## Before You Begin

- Complete LM3 guided practice and the operational lab.
- Read Chapter 5, *Working with Providers*, in *Learn PowerShell in a Month of Lunches, Fourth Edition*.
- Connect to your assigned Windows development VM and open your existing student repository in VS Code.
- Verify that the terminal is running PowerShell 7 using `$PSVersionTable`.
- Review the reading assignment and AI usage expectations in Canvas.

> [!IMPORTANT]
> Perform read-only exploration. `Set-Location` changes your shell's current location, not the underlying resource. Do not create, modify, or remove registry entries, aliases, environment variables, or other provider items. Never publish secrets, raw environment variable values, account information, or sensitive paths. Do not send such information to AI tools.

## Activity 1: Discover PowerShell Providers

Run:

```powershell
Get-PSProvider
```

Identify at least three available providers. Record their names and investigate what kind of information each makes accessible. Note that provider availability depends on the operating system and installed modules.

**Checkpoint:** Explain why the FileSystem provider is not the only provider available in your environment.

## Activity 2: Investigate PowerShell Drives

Run:

```powershell
Get-PSDrive
```

Identify at least three drives associated with different providers. Record the drive name and provider name for each. Do not copy complete output containing sensitive roots or network paths.

Compare the output with `Get-PSProvider`. Explain the difference between a provider and a drive. Is every PowerShell drive a physical disk?

**Checkpoint:** Identify a drive that does not represent a physical disk.

## Activity 3: Explore the FileSystem Provider

From your repository root, run:

```powershell
Get-Location
Get-ChildItem
$currentLocation = Get-Location
$currentLocation
```

Record the commands, a sanitized current location, and up to three non-sensitive items returned by `Get-ChildItem`. Explain why storing the current location might be useful before navigating elsewhere.

Keep the same PowerShell terminal open for the remaining activities so the variable remains available.

**Checkpoint:** Verify that `$currentLocation` contains the original location.

## Activity 4: Explore Other Providers

Verify that the `Alias:` and `Env:` drives exist using the results from Activity 2. If either is unavailable, consult your instructor or choose another available non-filesystem provider with a safe read-only example.

Explore the Alias provider:

```powershell
Set-Location Alias:
Get-Location
Get-ChildItem
```

Record up to three non-sensitive alias names and describe the type of information returned.

Explore the Environment provider using a specific, generally non-sensitive item rather than listing every environment variable:

```powershell
Set-Location Env:
Get-Location
Get-ChildItem -Path Env:OS
```

If `Env:OS` is unavailable, record that observation and consult Help or your instructor for a safe alternative. Record the item name and describe its purpose; do not record environment variable values.

Return to your original location:

```powershell
Set-Location -Path $currentLocation.Path
Get-Location
```

Compare FileSystem, Alias, and Environment (or your approved alternatives). Explain what stayed consistent about the commands and what changed about the information returned.

> [!NOTE]
> `.Path` retrieves the path stored in the location result. You will explore object properties in LM4. For now, use this example to return to your original location.

**Checkpoint:** Verify that you are back in your original repository location before using Git.

## Activity 5: Independently Investigate a Provider

Choose an available provider not already explored in Activity 4 or the FileSystem activity. On Windows, the Registry provider is one possible choice. Develop a question about what information the provider exposes and how an administrator might inspect it safely.

Investigate Help:

```powershell
Get-Help Get-PSProvider
Get-Help Get-ChildItem -Examples
Get-Help Get-ChildItem -Parameter Path
```

Consult the [official PowerShell provider documentation](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_providers) and relevant provider-specific documentation. Record one useful finding from Help and the documentation URL.

Select a safe, read-only command using an explicit provider drive path. For example, if you choose Registry and `HKCU:` is available, you may inspect the names of top-level keys:

```powershell
Get-ChildItem -Path HKCU:\
```

This is an optional example, not a required provider selection. Do not inspect or publish registry values. Avoid unfamiliar commands that change data, require elevation, or expose sensitive information.

Predict the type of information returned, run the command, and record up to three sanitized item names or a general description of the output. Compare the result with your prediction and explain one realistic administrative use.

**Checkpoint:** Explain how the selected provider differs from FileSystem while supporting familiar navigation commands.

## Activity 6: Evaluate an AI Explanation

Use an approved AI tool and ask:

> What is a PowerShell provider? Explain the difference between a provider and a PowerShell drive, and how Get-ChildItem can work with different providers. Include official Microsoft documentation links and read-only examples appropriate for PowerShell 7 on Windows.

Record the tool and prompt. Identify at least two distinct technical claims from the response. For each claim, compare it with the assigned reading, PowerShell Help, official documentation, or your actual observations. Verify that any cited documentation exists and supports the claim.

Classify each claim as **Supported**, **Incomplete**, **Incorrect**, or **Not yet verified**, and explain why. An accurate AI response is acceptable; do not invent errors.

Explain whether the response was useful, whether it matched the reading, and what you would still want to verify. Distinguish AI-generated claims from your own observations and conclusions.

## Activity 7: Document Your Technical Findings

Create `LM3/reading-assignment-3.md` in your student repository using the following headings:

```markdown
# LM3 Reading Assignment
## Reading Completed
## Provider and Drive Discovery
## FileSystem Exploration
## Non-FileSystem Exploration
## Independent Provider Investigation
## AI Investigation and Verification
## Connection to the Reading
## Sources
```

Include the commands, representative sanitized results, explanations, predictions, comparisons, AI prompt and claim evaluations, and sources from the preceding activities. In Connection to the Reading, explain one concept from Chapter 5 and how your technical evidence illustrates it.

Use fenced code blocks for commands and distinguish commands from output. Save your documentation, then from the repository root review and commit the specific file:

```powershell
git status
git add LM3/reading-assignment-3.md
git diff --cached
git commit -m "Document LM3 provider exploration"
git push
```

Review staged changes before committing. If unrelated changes are staged, stop and resolve them before committing. Verify that the file is available on GitHub.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested approach |
|---|---|
| Provider or drive is unavailable | Check `Get-PSProvider` and `Get-PSDrive`; select an available alternative. |
| Navigation command returns unexpected information | Check `Get-Location` and identify the current provider. |
| Original location variable is missing | Return to the repository using its known filesystem path; do not guess or recreate the repository. |
| Help is incomplete | Consult official Microsoft documentation and record the source. |
| Git reports an invalid repository location | Return to the repository root and run `git status`. |
| AI provides an unfamiliar or modifying command | Do not execute it; investigate documentation and choose a safe read-only alternative. |

## Completion Checklist

- [ ] Chapter 5 completed.
- [ ] Providers and drives identified and compared.
- [ ] FileSystem and two non-filesystem providers explored.
- [ ] Original location stored and restored.
- [ ] An additional provider independently investigated.
- [ ] At least two AI claims evaluated using evidence.
- [ ] Technical documentation sanitized, committed, pushed, and verified.

## Next Steps

Return to Canvas for the GitHub submission and separate Notion reading reflection requirements. Follow the AI usage designation for each assignment. When finished working in Azure, save and push your work and follow the course-approved VM deallocation procedure.

## Key Takeaway

PowerShell providers offer a consistent way to navigate different kinds of resources. Familiar commands can work across providers, but the meaning of their output and the operations they support depend on the resource being accessed.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-11 | Rachel Gehrke | Initial Markdown release. Retained location, variable, Help, and AI exploration activities; added provider and drive discovery, cross-provider navigation, independent investigation, structured AI verification, and safe documentation practices. |
