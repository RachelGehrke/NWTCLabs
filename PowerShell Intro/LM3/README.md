# LM3 — Professional PowerShell Workflow: VS Code, Azure, and AI

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1, you learned to discover commands and retrieve information. In LM2, you learned to store and reuse information using variables. In this module, you will combine those skills to develop, test, and maintain reusable PowerShell scripts.

You will establish a professional development environment using Visual Studio Code, PowerShell 7, Git, GitHub, and Azure PowerShell. You will also investigate PowerShell providers and practice verifying AI-generated technical information.

The development environment and workflow established in this module will support your work throughout the remainder of the course.

## Technical Skills

- Configure and verify a PowerShell development environment.
- Create, save, execute, modify, and test PowerShell scripts.
- Apply cmdlets and variables within reusable scripts.
- Use Git to maintain meaningful revision history and synchronize repository changes.
- Distinguish local PowerShell execution from authenticated Azure context.
- Retrieve and store Azure subscription and context information.
- Investigate and verify AI-generated technical claims using Help, official documentation, and safe testing.
- Discover PowerShell providers and drives and navigate different types of resources.
- Document technical activities using GitHub and develop conceptual understanding in Notion.

## Module Activities

Complete the following activities in order. Review the associated lecture materials and assigned reading in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Establish your development environment, create and revise your first script, practice Git workflows, connect to Azure, and investigate AI-generated information. |
| [Operational Lab](pi-lm3-lab.md) | Independently develop an information collection script, maintain working revisions, synchronize repository changes, and verify AI-generated technical claims. |
| [Reading Practice](reading-practice.md) | Discover providers and drives, explore different resources using familiar navigation commands, and independently investigate and verify provider-related information. |

## Before You Begin

- Complete LM1 and LM2 and review command discovery, PowerShell Help, and variables.
- Verify access to your assigned Azure environment, existing student GitHub repository, and Notion knowledge base.
- Review the Lab Environment Configuration & Credentials page in Canvas and follow the approved VM deployment instructions.
- Complete the guided practice to establish your Windows development VM and development tools before beginning the operational lab.
- Use PowerShell 7 within your assigned Windows development VM for the technical lab and reading practice.
- Review the course AI Usage Guide and complete the assigned reading before beginning the reading practice.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `$PSVersionTable` | Displays PowerShell version and environment information. |
| `Get-Command` | Discovers available commands. |
| `Get-Help` | Retrieves documentation about commands and parameters. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Location` | Retrieves the current PowerShell location. |
| `Set-Location` | Changes the current PowerShell location. |
| `Get-ChildItem` | Retrieves child items at a specified or current location. |
| `Get-Module -ListAvailable Az.Accounts` | Checks whether the Az.Accounts module is available. |
| `Connect-AzAccount` | Authenticates to Azure using the approved course procedure. |
| `Get-AzContext` | Retrieves the current Azure PowerShell context. |
| `Get-AzSubscription` | Retrieves Azure subscriptions accessible to the signed-in account. |
| `Get-PSProvider` | Lists available PowerShell providers. |
| `Get-PSDrive` | Lists available PowerShell drives. |
| `.\LM3\lm3-lecture.ps1` | Executes the guided practice script from the repository root in PowerShell on Windows. |

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git clone` | Creates a local copy of an existing remote repository. |
| `git config` | Configures Git settings, including commit author identity. |
| `git status` | Displays the current working tree and staging status. |
| `git add` | Stages selected changes for the next commit. |
| `git diff --cached` | Displays staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git push` | Sends local commits to the remote repository. |
| `git pull` | Retrieves and integrates remote changes into the local branch. |
| `git log --oneline` | Displays a condensed commit history. |

> [!NOTE]
> Saving a file, staging a change, committing a revision, and pushing to GitHub are separate actions. Check repository status and review your changes before committing or synchronizing your work.

> [!IMPORTANT]
> PowerShell running on your Windows VM is a different execution environment from Azure Cloud Shell. Verify your PowerShell version, installed modules, and assigned Azure context before working with Azure resources.

## Documentation and Submission

Use your student GitHub repository to preserve scripts, technical documentation, testing evidence, and revision history. Use your Notion knowledge base to develop conceptual understanding, maintain your course-level Git Commands reference, and reflect on your learning.

Refer to Canvas for assignment requirements, submission instructions, grading criteria, due dates, and assignment-specific AI usage expectations.

> [!WARNING]
> Never publish passwords, authentication tokens, tenant IDs, subscription IDs, account identifiers, or sensitive environment information in your documentation or AI prompts. Review and sanitize your work before committing it. Provider exploration in this module is read-only.

> [!IMPORTANT]
> When finished working in Azure, save and push your work, follow the approved course shutdown and deallocation procedure, and verify your VM status in the Azure portal. Do not delete resources unless instructed.

## Key Takeaway

Professional scripting is more than writing commands. Building reusable scripts, testing their behavior, preserving meaningful revisions, and verifying technical information are essential habits for reliable automation.
