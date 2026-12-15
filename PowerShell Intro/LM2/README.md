# LM2 — PowerShell Variables and Storing Information

[← Return to PowerShell Intro](../README.md)

## Overview

In LM1, you learned to discover PowerShell commands, investigate their purpose, and retrieve information. In this module, you will learn to store, modify, and reuse information using variables.

The focus of this module is understanding how variables support administrative efficiency and provide a foundation for PowerShell scripting.

## Technical Skills

- Create, display, and modify PowerShell variables.
- Distinguish literal values from command output.
- Store and reuse information returned by PowerShell commands.
- Compare stored information with newly retrieved information.
- Investigate commands and parameters using PowerShell Help.
- Collect and verify Azure subscription and context information.
- Document technical activities using GitHub and develop conceptual understanding in Notion.

## Module Activities

Complete the following activities in order. Review the associated lecture materials and assigned reading in Canvas.

**Table: Module Activities**

| Activity | Description |
| --- | --- |
| [Guided Practice](guided-practice.md) | Practice creating, modifying, and displaying variables, storing command output, and comparing stored and current information. |
| [Operational Lab](pi-lm2-lab.md) | Apply variable and command discovery skills in a junior cloud administrator scenario, including Azure information collection and independent application. |
| [Reading Practice](reading-practice.md) | Independently investigate a command parameter, test its behavior, and store and compare the results. |

## Before You Begin

- Complete LM1 and review command discovery and PowerShell Help.
- Verify access to your assigned Azure Cloud Shell environment, student GitHub repository, and Notion knowledge base.
- Select PowerShell, not Bash, in Azure Cloud Shell.
- Review the lab environment configuration instructions in Canvas.
- Complete the assigned reading before beginning the reading practice.

## Key PowerShell Commands

**Table: PowerShell Commands**

| Command or Syntax | Purpose |
| --- | --- |
| `$name = "Example"` | Assigns a literal text value to a variable. |
| `$name` | Retrieves the value stored in a variable. |
| `$currentDate = Get-Date` | Executes a command and stores its output. |
| `Get-Command` | Discovers available commands. |
| `Get-Help` | Retrieves documentation about commands and parameters. |
| `Get-Date` | Retrieves the current date and time. |
| `Get-Process` | Retrieves process information from the current execution environment. |
| `Get-ChildItem` | Lists items at a specified or current location. |
| `Get-AzSubscription` | Retrieves Azure subscriptions accessible to the signed-in account. |
| `Get-AzContext` | Retrieves the current Azure PowerShell context. |

> [!NOTE]
> Ordinary variables are temporary and do not automatically persist between PowerShell sessions. Displaying stored command output does not rerun the original command. Recreate or refresh variables when necessary.

## Documentation and Submission

Use your student GitHub repository to document technical work and your Notion knowledge base to develop conceptual understanding.

Refer to Canvas for assignment requirements, submission instructions, grading criteria, due dates, and AI usage expectations.

> [!WARNING]
> Never publish passwords, access tokens, tenant IDs, subscription IDs, account identifiers, or sensitive environment information in your documentation. Review and sanitize command output before committing your work.

## Key Takeaway

Variables allow you to retrieve information once, store it, and reuse it throughout your work. Understanding when to reuse stored information and when to refresh it is an important foundation for reliable automation.
