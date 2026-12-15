# LM4 — PowerShell Objects and Properties

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1, you learned to discover commands and retrieve information. In LM2, you learned to store and reuse information using variables. In LM3, you combined those skills to develop, test, and maintain reusable PowerShell scripts.

In this module, you will investigate the structured objects returned by PowerShell commands. You will discover object types, properties, and methods, retrieve useful property values, and apply your findings within reusable scripts.

You will also explore how objects pass between commands through the pipeline, preparing you for information selection and reporting in LM5.

**Retrieve → Examine → Understand**

## Technical Skills

- Distinguish objects, properties, property values, and methods.
- Explain the difference between default command output and underlying object information.
- Use Get-Member to identify object types and available members.
- Retrieve individual property values using dot notation.
- Store and compare complete objects and individual property values using variables.
- Investigate local system objects, Azure subscription objects, and collections.
- Recognize how objects pass between commands through the pipeline.
- Independently discover unfamiliar commands and useful properties.
- Develop, test, and maintain reusable object investigation scripts.
- Verify technical claims using PowerShell Help, official documentation, and safe testing.
- Preserve technical findings in GitHub and develop conceptual understanding in Notion.

## Module Activities

Complete the following activities in order. Review the associated lecture materials and assigned reading in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Investigate displayed output, object types, properties, stored values, and Azure objects. Verify AI-generated information and develop a guided object investigation script. |
| [Operational Lab](pi-lm4-lab.md) | Investigate date, process, and Azure objects, compare stored objects and property values, and independently develop and test a reusable object investigation script. |
| [Reading Practice](reading-practice.md) | Investigate culture and filesystem objects, explore single and multiple objects in the pipeline, independently discover an unfamiliar object, and verify AI-generated technical claims. |

## Before You Begin

- Complete LM1–LM3 and review command discovery, PowerShell Help, variables, and script development.
- Verify access to your assigned Windows development VM, existing student GitHub repository, and Notion knowledge base.
- Review the Lab Environment Configuration & Credentials page in Canvas.
- Use PowerShell 7 and Visual Studio Code within your assigned Windows development VM.
- Verify your repository location and synchronize existing work before making changes.
- Follow the approved Azure authentication procedure and verify your assigned context before investigating Azure subscriptions.
- Complete guided practice before beginning the operational lab.
- Complete the assigned textbook reading before beginning reading practice.
- Review the course AI Usage Guide in Canvas.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `$PSVersionTable` | Displays PowerShell version and environment information. |
| `Get-Command` | Discovers available commands. |
| `Get-Help Get-Member -Examples` | Retrieves examples of object member investigation. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Location` | Retrieves the current PowerShell location. |
| `Get-Process` | Retrieves process objects. |
| `Get-Process -Id $PID` | Retrieves the current PowerShell process. |
| `Get-Help Get-Process -Parameter Id` | Retrieves Help for the Id parameter. |
| `Get-Culture` | Retrieves information about the current culture settings. |
| `Get-ChildItem` | Retrieves child items at a specified or current location. |
| `Get-AzContext` | Retrieves the current Azure PowerShell context. |
| `Get-AzSubscription` | Retrieves Azure subscriptions accessible to the signed-in account. |
| `Get-Date \| Get-Member` | Identifies the type and available members of a date object. |
| `$currentDate = Get-Date` | Stores a date object in a variable. |
| `$currentDate.Year` | Retrieves the value of the Year property using dot notation. |
| `$currentYear = $currentDate.Year` | Stores an individual property value in a variable. |
| `$currentYear \| Get-Member` | Investigates the type and members of the stored property value. |
| `Get-ChildItem \| Get-Member` | Investigates members of the distinct object types returned by Get-ChildItem. |
| `.\LM4\lm4-lecture.ps1` | Executes the guided practice script from the repository root on Windows. |
| `.\LM4\object-investigation.ps1` | Executes the operational lab script from the repository root on Windows. |

> [!NOTE]
> Get-Command helps you discover commands. Get-Help helps you understand how to use them. Get-Member helps you investigate the objects they return. Dot notation allows you to retrieve individual property values.

> [!TIP]
> Default command output does not necessarily display every available property. Investigate the object before deciding which information is useful.

> [!IMPORTANT]
> A command may return one object or multiple objects. When objects are passed through the pipeline, Get-Member normally reports members for each distinct object type rather than repeating the listing for every object. This module focuses on discovering and retrieving information, not advanced pipeline processing or method invocation.

## Key Git Commands

**Table: Git Commands**

| Command | Purpose |
| --- | --- |
| `git status` | Displays the current working tree and staging status. |
| `git pull` | Retrieves and integrates remote changes into the local branch. |
| `git add` | Stages selected changes for the next commit. |
| `git diff --cached` | Displays staged changes before committing. |
| `git commit` | Records staged changes in local revision history. |
| `git push` | Sends local commits to the remote repository. |

Review repository status before synchronizing changes. Stage only intended files and verify your changes before committing and pushing.

## Documentation and Submission

Use your student GitHub repository to preserve technical investigations, representative command results, scripts, testing evidence, and revision history. Use your Notion knowledge base to develop conceptual understanding, maintain command references, and reflect on your learning.

Refer to Canvas for assignment requirements, submission instructions, grading criteria, due dates, and assignment-specific AI usage expectations. Complete the Midterm Reality Check directly in Canvas; personal self-assessment does not belong in your technical repository.

> [!WARNING]
> Use safe, read-only commands for object investigations. Do not invoke unfamiliar methods or modify system resources. Never publish credentials, authentication tokens, tenant IDs, subscription IDs, account identifiers, or sensitive environment information in documentation or AI prompts.

> [!IMPORTANT]
> When finished working in Azure, save and push your work, follow the approved course shutdown and deallocation procedure, and verify your VM status in the Azure portal. Do not delete resources unless instructed.

## Key Takeaway

PowerShell commands return structured information that you can investigate, store, and reuse. You do not need to memorize every property. You need to know how to discover useful information and retrieve it reliably.

In LM4, you answer **What information is available?** In LM5, you will begin answering **What information do I want?**
