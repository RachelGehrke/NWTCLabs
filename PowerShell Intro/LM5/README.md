# LM5 — PowerShell Pipeline and Information Selection

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1, you learned to discover commands and retrieve information. In LM2, you learned to store and reuse information using variables. In LM3, you developed, tested, and maintained reusable PowerShell scripts. In LM4, you investigated objects and their properties.

In this module, you will connect PowerShell commands using the pipeline, select useful properties, and organize information into administrative reports. You will compare original and selected objects, reuse stored information, and investigate how command order affects results.

You will apply these skills to local process and service information, Azure virtual machine inventory, and an independent administrative investigation.

**Retrieve → Select → Organize**

## Technical Skills

- Explain how objects move between compatible PowerShell commands.
- Construct pipelines containing multiple commands.
- Investigate available properties using Get-Member and PowerShell Help.
- Select relevant properties using Select-Object.
- Distinguish property selection from output formatting.
- Compare original objects with selected objects.
- Investigate how pipeline order affects results.
- Store original objects and selected report information separately.
- Reuse stored objects to create alternative reports.
- Retrieve and organize Azure virtual machine information.
- Develop, test, and maintain reusable administrative reporting scripts.
- Preserve meaningful script revisions using Git.
- Evaluate and verify AI-generated technical recommendations.
- Document technical findings in GitHub and develop conceptual understanding in Notion.

## Module Activities

Complete the following activities in order. Review the associated lecture materials and assigned reading in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Investigate pipeline behavior, select properties, compare stored objects, plan an administrative report, and develop a local process inventory script through incremental revisions. |
| [Operational Lab](pi-lm5-lab.md) | Independently develop an Azure VM inventory report, select useful properties, organize stored information, preserve five meaningful script revisions, and evaluate a verified improvement. |
| [Reading Practice](reading-practice.md) | Investigate Windows services, compare pipeline sequences, reuse stored objects, independently develop a pipeline to answer an administrative question, and verify AI-generated technical claims. |

## Before You Begin

- Complete LM1–LM4 and review command discovery, Help, variables, script development, and object investigation.
- Verify access to your assigned Windows development VM, existing student GitHub repository, and Notion knowledge base.
- Review the Lab Environment Configuration & Credentials page in Canvas.
- Use PowerShell 7 and Visual Studio Code within your assigned Windows development VM.
- Verify your repository location and synchronize existing work before making changes.
- Verify availability of the required Azure PowerShell commands and follow the approved authentication procedure when necessary.
- Verify your assigned Azure context before retrieving virtual machine information.
- Complete guided practice before beginning the operational lab.
- Complete the assigned Chapter 7 reading before beginning reading practice.
- Review the course AI Usage Guide in Canvas.

> [!NOTE]
> The reading practice uses local Windows objects and does not require Azure PowerShell authentication.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `$PSVersionTable` | Displays PowerShell version and environment information. |
| `Get-Command` | Discovers available commands. |
| `Get-Help Select-Object -Examples` | Retrieves examples of property selection. |
| `Get-Member` | Investigates object types and available members. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Process` | Retrieves process objects. |
| `Get-Service` | Retrieves Windows service objects. |
| `Select-Object` | Selects objects or specific properties; this module focuses on property selection. |
| `Get-Process \| Select-Object ProcessName, Id` | Creates objects containing selected process properties. |
| `Get-Date \| Select-Object Day, Month, Year \| Get-Member` | Investigates the members of selected date objects. |
| `$processes = Get-Process` | Stores original process objects for reuse. |
| `$processReport = $processes \| Select-Object ProcessName, Id` | Stores selected process information separately. |
| `$processes \| Select-Object ProcessName, CPU` | Creates an alternative report from stored original objects. |
| `Get-Command Get-AzVM` | Verifies availability of the Azure VM retrieval command. |
| `Connect-AzAccount` | Authenticates to Azure when required by the approved course procedure. |
| `Get-AzContext` | Retrieves the current Azure PowerShell context. |
| `Get-AzVM` | Retrieves Azure virtual machine inventory information within the current context and permissions. |
| `Get-AzVM \| Get-Member` | Investigates available Azure VM object members. |
| `Write-Output` | Sends information to the success output stream. |
| `.\LM5\pipeline-demo.ps1` | Executes the guided practice script from the repository root on Windows. |
| `.\LM5\vm-report.ps1` | Executes the operational lab script from the repository root on Windows. |

> [!TIP]
> Begin with an administrative question. Discover the retrieval command, investigate available properties, select relevant information, and verify that the results answer your question.

> [!IMPORTANT]
> Selecting specific properties creates new objects containing the selected information. It does not remove properties from the original objects. Retaining original objects allows you to create alternative reports without necessarily repeating the retrieval command. Stored objects are not guaranteed to be permanently frozen snapshots of system state.

> [!NOTE]
> Pipeline order matters. Each stage receives the output of the preceding stage. Get-Member produces descriptions of object members, not the original inventory objects. Standard Get-AzVM inventory output should not be assumed to provide current VM power state.

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git status` | Displays working tree and staging status. |
| `git pull` | Retrieves and integrates remote changes into the local branch. |
| `git add` | Stages selected changes for the next commit. |
| `git diff --cached` | Displays staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git log --oneline` | Displays a concise commit history. |
| `git push` | Sends local commits to the remote repository. |

Develop scripts through small, meaningful changes. Test each revision, review staged changes, use descriptive commit messages, and verify that your intended files are available in GitHub.

## Documentation and Submission

Use your student GitHub repository to preserve technical investigations, representative command results, scripts, testing evidence, AI verification evidence, and revision history.

Use your Notion knowledge base to develop conceptual understanding, maintain command references, and reflect on technical decisions, troubleshooting, and professional applications.

Refer to Canvas for assignment requirements, submission instructions, grading criteria, due dates, and assignment-specific AI usage expectations.

> [!WARNING]
> Use safe, read-only commands for these investigations. Do not modify Windows services or Azure resources. Never publish credentials, authentication tokens, tenant IDs, subscription IDs, account identifiers, or sensitive environment information in documentation or AI prompts.

> [!IMPORTANT]
> When finished working in Azure, save and push your work, follow the approved course shutdown and deallocation procedure, and verify your VM status in the Azure portal. Do not delete resources unless instructed.

## Key Takeaway

Effective PowerShell reporting begins with understanding what information is needed. Investigate available objects, select useful properties, organize results, and verify that the resulting information meets the administrative requirements.

In LM4, you answered **What information is available?** In LM5, you answer **What information do I want?** In LM6, you will begin answering **Which objects meet my requirements?**
