<div align="center">

# PowerShell Intermediate

**Northeast Wisconsin Technical College | 10-150-192**

![Education](https://img.shields.io/badge/Education-NWTC-005A9C)
![PowerShell](https://img.shields.io/badge/PowerShell-Scripting-5391FE)
![Active Directory](https://img.shields.io/badge/Active_Directory-Administration-7952B3)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4)
![GitHub](https://img.shields.io/badge/GitHub-Version_Control-24292e)

**Think logically. Script confidently. Automate intelligently.**

</div>

---

## 📖 About This Course

Welcome to **PowerShell Intermediate**, part of the Systems Administration and Cybersecurity lab repository at Northeast Wisconsin Technical College (NWTC).

This course builds on introductory PowerShell skills to explore Windows and Microsoft network management using native cmdlets, programming logic, and script development. Students learn to combine individual commands into practical solutions for administrative problems, interact with remote systems, and manage Active Directory resources.

Through hands-on labs, reading assignments, a case study, a workshop, GitHub repositories, Notion documentation, and a final project, students develop both technical skills and professional problem-solving habits.

| Course information | Details |
|---|---|
| Course number | 10-150-192 |
| Credits | 2 |
| Prerequisite | PowerShell Intro (10-150-191), C or better |
| Textbook | *Learn PowerShell in a Month of Lunches*, 4th edition |
| ISBN | 9781617296963 |
| Course platforms | Canvas, GitHub, Notion, Microsoft Azure (as directed) |

## 🎯 Course Competencies

1. Use PowerShell help features and processes.
2. Use PowerShell cmdlets.
3. Create PowerShell scripts.
4. Use PowerShell Providers.
5. Use PowerShell remoting and jobs.
6. Use PowerShell Logic, Loops, and Conditionals.
7. Use CIM and WMI.
8. Use PowerShell for Active Directory Management.
9. Customize PowerShell environments.

## 🧰 Areas of Focus

| Topic | Practical application |
|---|---|
| Help and command discovery | Find commands, investigate parameters, and interpret examples independently. |
| Cmdlets and the pipeline | Retrieve, filter, transform, and organize objects. |
| Script development | Combine commands into repeatable administrative workflows. |
| PowerShell providers | Navigate exposed data stores such as the file system and registry. |
| Logic, loops, and conditionals | Make scripts respond to changing inputs and system conditions. |
| Remoting and jobs | Execute administrative tasks remotely and manage background work. |
| CIM and WMI | Retrieve system inventory and management information. |
| Active Directory | Query and manage directory objects using authorized administrative tools. |
| Environment customization | Adapt the PowerShell workspace to support efficient administration. |

## 📚 Learning Module Guide

The following guide summarizes the learning activities listed in the course syllabus. Refer to Canvas for current instructions, technical topics, and submission requirements.

| Module | Learning activities |
|---|---|
| LM1 | Professional workspace setup, Azure preparation as directed, knowledge base creation, reading, reflection, and lab |
| LM2 | Reading assignment, reflection, and lab |
| LM3 | Case study and lab |
| LM4 | Workshop and Midterm Reality Check |
| LM5 | Reading reflection and lab |
| LM6 | Reading assignment, reflection, and lab |
| Final project | Integrated scripting project with Notion and GitHub submissions |

## 🧠 How You Will Learn

- **Reading assignments:** Explore PowerShell concepts and practice using technical references.
- **Hands-on labs:** Apply commands and scripting techniques in an authorized environment.
- **Case study and workshop:** Practice interpreting requirements and developing solutions.
- **GitHub:** Maintain organized code and demonstrate your scripting work.
- **Notion:** Build a searchable knowledge base of concepts, examples, and troubleshooting notes.
- **Final project:** Bring together skills developed throughout the course.

## 🚀 Getting Started

1. Review the current module and assignment instructions in Canvas.
2. Set up your professional workspace and the assigned lab environment.
3. Download the relevant supporting files from this repository.
4. Complete your work in your own workspace and repository as directed.
5. Test your scripts, document your results, and submit the requested links through Canvas.

To clone the complete lab repository (Git required):

```powershell
git clone https://github.com/RachelGehrke/NWTCLabs.git
Set-Location 'NWTCLabs/PowerShell Intermediate'
```

You can also download individual files using GitHub's file interface. This repository is a supporting resource; Canvas remains the authoritative source for assignments.

## 💡 Think Like a Systems Administrator

Before writing a script, ask yourself:

- What problem am I trying to solve?
- What information do I need, and where does it come from?
- Which commands return the objects I need?
- What should happen if an input is invalid or a system is unavailable?
- Can I test this on a small set of data before expanding its scope?
- How will I verify the result?
- Could another administrator understand what I wrote?

### Discover before you automate

Use the tools built into PowerShell rather than relying on memorization:

```powershell
Get-Command -Noun Service
Get-Help Get-Service -Examples
Get-Service | Get-Member
```

### Work with objects, not just displayed text

```powershell
Get-Service |
    Where-Object { $_.Status -eq 'Running' } |
    Select-Object Name, DisplayName, Status
```

This read-only example demonstrates how commands can be combined to retrieve, filter, and select useful information.

## 🔄 Recommended Scripting Workflow

```mermaid
flowchart TD
    A[Understand the requirements] --> B[Discover and test commands]
    B --> C[Combine commands into a script]
    C --> D[Test with representative inputs]
    D --> E{Expected results?}
    E -->|No| F[Investigate and revise]
    F --> C
    E -->|Yes| G[Document and commit]
    G --> H[Validate final submission]
```

## 📝 Professional Scripting Practices

- Use meaningful variable names and consistent formatting.
- Prefer full cmdlet and parameter names in shared scripts.
- Avoid unnecessary hard-coded paths, credentials, and environment-specific values.
- Break complicated problems into smaller, testable steps.
- Validate inputs and handle expected failures appropriately.
- Keep useful objects available for further processing; format output only when needed for display.
- Verify the actual result rather than assuming that no error means success.
- Use `-WhatIf` where supported before performing potentially disruptive changes.

## 📁 Build Your Professional Portfolio

An organized repository makes it easier for another administrator to understand, run, and maintain your work. The following is an illustrative structure, not a required submission layout:

```text
PowerShell-Intermediate/
├── README.md
├── .gitignore
├── LM1/
├── LM2/
├── LM3/
├── LM4/
├── LM5/
├── LM6/
└── FinalProject/
    ├── README.md
    ├── scripts/
    └── documentation/
```

A useful project README explains the purpose, prerequisites, usage, inputs, outputs, and known limitations. Use the actual assignment instructions to determine which files and evidence to submit.

## 📓 Build Your Knowledge Base

Your Notion knowledge base should help your future self solve problems without starting from scratch. Consider recording:

- The concept or administrative problem.
- Commands and parameters, including what they do.
- Examples and expected results.
- Errors encountered and how you investigated them.
- Environmental dependencies and permissions.
- References and lessons learned.

Explain why a solution works, not just which commands you entered.

## 🧪 Testing Your Scripts

| Test scenario | What to verify |
|---|---|
| Valid input | The script produces the intended result. |
| Empty or invalid input | The script responds predictably. |
| Unavailable remote system | Failures are reported and handled appropriately. |
| Insufficient permissions | The script does not silently claim success. |
| Multiple records | Loops and filters process the intended objects. |
| Repeated execution | Changes do not create unintended duplicates or side effects. |

Record the expected result, actual result, and any corrective action. These are recommended testing habits, not additional assignment requirements.

## 🏁 Final Project

The final project provides an opportunity to demonstrate your ability to combine PowerShell concepts into an integrated solution. The syllabus identifies both Notion and GitHub submissions.

Review the current project instructions in Canvas for the exact scenario and deliverables. As you develop your solution, prioritize correctness, readability, safe execution, useful documentation, and evidence of testing.

## 🔗 Technical Reference Library

The following supplemental resources can help you investigate commands and troubleshoot independently.

| Resource | Purpose |
|---|---|
| [Microsoft PowerShell documentation](https://learn.microsoft.com/powershell/) | Cmdlets, language features, and scripting concepts |
| [PowerShell module reference](https://learn.microsoft.com/powershell/module/) | Command syntax and examples |
| [Active Directory PowerShell module](https://learn.microsoft.com/powershell/module/activedirectory/) | Directory administration cmdlets |
| [CimCmdlets reference](https://learn.microsoft.com/powershell/module/cimcmdlets/) | CIM-based system management |
| [Microsoft Azure documentation](https://learn.microsoft.com/azure/) | Cloud infrastructure and management |
| [GitHub documentation](https://docs.github.com/) | Repositories, Markdown, and version control |
| [Notion Help Center](https://www.notion.com/help) | Knowledge base organization |

Use documentation appropriate to the PowerShell version and operating system assigned in your lab. Some Windows-specific commands require Windows PowerShell or additional modules.

## 🔒 Lab Safety and Responsible Use

- Run administrative scripts only against authorized lab systems.
- Confirm the target computer, domain, subscription, and account before making changes.
- Use the minimum privileges necessary for the task.
- Never commit passwords, access tokens, private keys, or sensitive directory information to GitHub.
- Sanitize screenshots, logs, and sample data before sharing them.
- Follow the Azure Agreement and assigned resource limits when using cloud environments; clean up resources as directed to avoid unnecessary charges.
- Follow course academic integrity and collaboration requirements.

## 🐛 Reporting Issues

If you encounter a problem with a lab resource, contact your instructor using the communication method specified in Canvas. Include the module, file name, PowerShell version, relevant command, sanitized error message, expected result, and troubleshooting steps already attempted.

Never include credentials or confidential information in a public GitHub issue.

## 👩‍💻 Instructor & Course Navigation

**Instructor:** Rachel Gehrke  
**Institution:** Northeast Wisconsin Technical College (NWTC)

- [Return to NWTCLabs](../README.md)
- [Continue to PowerShell Advanced](../PowerShell%20Advanced/)
- [NWTC Student Resources](https://www.nwtc.edu/current-students)

---

<div align="center">

**The goal isn't to memorize every command. It's to know how to turn the commands you discover into solutions you can trust.**

</div>
