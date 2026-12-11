<div align="center">

# PowerShell Advanced

**Northeast Wisconsin Technical College | 10-150-193**

![Education](https://img.shields.io/badge/Education-NWTC-005A9C)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4)
![GitHub](https://img.shields.io/badge/GitHub-Version%20Control-181717)
![DSC](https://img.shields.io/badge/Configuration-DSC-2E8B57)

**Write with purpose. Automate at scale. Build for maintainability.**

</div>

---

## 📖 About This Course

Welcome to **PowerShell Advanced**, part of the Systems Administration and Cybersecurity lab repository at Northeast Wisconsin Technical College (NWTC).

This course builds on previous PowerShell coursework through more complex scripts that interact with Active Directory and remote system components and utilize functions. Students move beyond standalone scripts toward reusable automation, modular design, and declarative configuration management.

Through hands-on labs, GitHub repositories, Notion documentation, Azure environments, and peer review, students develop professional automation practices that support reliable and maintainable infrastructure.

| Course information | Details |
| --- | --- |
| Course number | 10-150-193 |
| Credits | 1 |
| Prerequisite | PowerShell Intermediate (10-150-192), C or better |
| Required textbook | None |
| Course platforms | Canvas, GitHub, Notion, Microsoft Azure |

## 🎯 Course Competencies

1. Apply scripting best practices.
2. Create advanced functions.
3. Create PowerShell modules.
4. Create Desired State Configuration.

## 🧰 Areas of Focus

| Topic | Practical application |
| --- | --- |
| Scripting best practices | Develop readable, predictable, maintainable automation. |
| Advanced functions | Create reusable commands with consistent parameters and behavior. |
| PowerShell modules | Organize related functions into reusable toolsets. |
| Active Directory automation | Interact with centralized identity infrastructure through scripts. |
| Remote administration | Automate tasks involving remote system components. |
| Desired State Configuration (DSC) | Define and evaluate intended system configurations. |
| Version control | Track changes and maintain professional GitHub repositories. |
| Technical documentation | Explain implementation, usage, dependencies, and troubleshooting. |
| Peer review | Evaluate code for correctness, clarity, safety, and maintainability. |

## 📚 Learning Module Guide

The following guide summarizes the activities listed in the course syllabus. Consult Canvas for current instructions and module-specific requirements.

| Module | Learning activities |
| --- | --- |
| LM1 | Professional workspace setup, Azure agreement and environment setup, knowledge base creation, lab and documentation |
| LM2 | Lab instructions, GitHub and Notion lab submissions, technical documentation |
| LM3 | Lab instructions, GitHub and Notion lab submissions, technical documentation |
| LM4 | Lab and documentation, Midterm Reality Check |
| LM5 | Lab instructions, GitHub and Notion lab submissions, technical documentation |
| LM6 | Lab instructions, GitHub repository work, Notion documentation |
| LM7 | Lab and documentation, peer review of the LM6 GitHub repository |
| LM8 | Enterprise Automation Reflection discussion |

## 🧠 How You Will Learn

- **Hands-on labs:** Develop and refine automation in authorized lab environments.
- **GitHub:** Maintain code and demonstrate your development process through meaningful commits.
- **Notion:** Build a knowledge base that explains what you learned, how your solutions work, and how you resolved problems.
- **Azure:** Work with the course-provided cloud environment while following resource and cost requirements.
- **Peer review:** Evaluate another student's repository and provide constructive, actionable feedback.
- **Reflection:** Connect your technical work to the needs of enterprise automation.

## 🚀 Getting Started

1. Review the current learning module in Canvas.
2. Complete the professional workspace and Azure setup activities as directed.
3. Access the relevant lab materials in this directory.
4. Confirm your PowerShell version, required modules, permissions, and target environment.
5. Develop and test your solution incrementally.
6. Document your work in Notion and maintain your code in your designated GitHub repository.
7. Submit the required links and other deliverables through Canvas.

To obtain a local copy of the public lab repository, if needed:

```powershell
git clone https://github.com/RachelGehrke/NWTCLabs.git
Set-Location './NWTCLabs/PowerShell Advanced'
```

Use the PowerShell version specified in your lab. Windows PowerShell 5.1 and PowerShell 7 differ in module compatibility, remoting, and DSC capabilities.

## 💡 Think Like an Automation Engineer

Before writing a script or function, consider:

- What problem am I solving, and should it be automated?
- Can this solution be reused without modifying the source code?
- What inputs, permissions, and dependencies does it require?
- What happens when an input is invalid or a remote system is unavailable?
- What happens if the automation runs more than once?
- How can I verify success without relying only on the absence of errors?
- Could another administrator safely use and maintain this solution?

A script that works once is a starting point. A reliable automation solution behaves predictably, handles failures appropriately, and can be understood by someone other than its author.

## 📝 Professional Scripting Practices

Use these recommendations when designing and reviewing your solutions:

| Practice | Why it matters |
| --- | --- |
| Approved Verb-Noun naming | Makes commands easier to discover and understand. |
| Parameter validation | Rejects inappropriate input before changes occur. |
| Structured object output | Allows results to be filtered, exported, and reused in pipelines. |
| Error handling | Makes failures visible and supports recovery. |
| Comment-based help | Explains purpose, parameters, and examples. |
| Least privilege | Reduces the impact of mistakes and unauthorized access. |
| `SupportsShouldProcess` where appropriate | Enables `-WhatIf` and `-Confirm` for supported state-changing operations. |
| Repeatable testing | Provides evidence that the solution works under expected and unexpected conditions. |
| Idempotence where appropriate | Avoids unnecessary changes when the desired state already exists. |

### Recommended development workflow

```mermaid
flowchart TD
    A[Define the problem] --> B[Design the solution]
    B --> C[Implement incrementally]
    C --> D[Test and validate]
    D --> E{Expected behavior?}
    E -->|No| C
    E -->|Yes| F[Document and commit]
    F --> G[Review and improve]
```

## 📁 Build a Professional Repository

The following is an illustrative structure for a reusable PowerShell project, not a required lab layout. Follow the instructions for each assignment.

```text
AutomationProject/
├── README.md
├── .gitignore
├── src/
│   ├── AutomationProject.psm1
│   └── AutomationProject.psd1
├── tests/
└── examples/
```

A useful project README explains the purpose of the project, prerequisites, installation or import instructions, command usage, examples, limitations, and testing procedures. Keep documentation synchronized with the code.

## 🔍 Testing and Peer Review

Test normal inputs, invalid inputs, missing dependencies, insufficient permissions, and repeated execution where relevant. For remote automation, consider unavailable hosts and partial failures. Record expected and actual results and explain any known limitations.

When reviewing a peer's repository, focus on the code rather than the author. Identify specific strengths, describe reproducible problems, and suggest practical improvements. Check whether the documentation is sufficient for another administrator to use the solution safely.

## 🔗 Technical Reference Library

These supplemental resources are useful starting points; use the documentation version appropriate to your lab environment.

| Resource | Purpose |
| --- | --- |
| [Microsoft PowerShell documentation](https://learn.microsoft.com/powershell/) | Language, cmdlets, and administration guidance |
| [PowerShell advanced functions](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_functions_advanced) | Advanced function behavior |
| [PowerShell modules](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_modules) | Module concepts and organization |
| [Desired State Configuration](https://learn.microsoft.com/powershell/dsc/) | Configuration management documentation |
| [Microsoft Azure documentation](https://learn.microsoft.com/azure/) | Cloud infrastructure and administration |
| [GitHub Docs](https://docs.github.com/) | Repositories, commits, and collaboration |
| [Pester](https://pester.dev/docs/quick-start) | Optional automated PowerShell testing reference |
| [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) | Optional static analysis and scripting quality checks |

## 🔒 Lab Safety and Responsible Use

- Run automation only against systems you are authorized to manage.
- Never commit passwords, tokens, private keys, or sensitive environment details to GitHub or Notion.
- Verify the target system, scope, and permissions before executing state-changing commands.
- Preview changes when supported and test in a controlled environment before broader execution.
- Follow the Azure Agreement Contract and course instructions for resource creation, shutdown, and cleanup. Stopping a VM does not necessarily eliminate all associated costs.
- Do not publish completed assessment solutions or sensitive lab information unless explicitly authorized by the instructor.
- Be prepared to explain the code you submit, including its dependencies and failure behavior.

## 🐛 Reporting Issues

When requesting help, include the learning module, relevant command or script excerpt, PowerShell version, expected behavior, actual behavior, exact error message, and troubleshooting steps already attempted. Remove credentials and sensitive information before sharing.

For course-specific questions or assignment concerns, contact the instructor by email. For outdated public repository materials, identify the relevant file and describe the issue clearly.

## 👩‍💻 Instructor & Course Navigation

**Rachel Gehrke** — Northeast Wisconsin Technical College

- [GitHub profile](https://github.com/RachelGehrke)
- [NWTCLabs main repository](https://github.com/RachelGehrke/NWTCLabs)
- [NWTC student resources](https://www.nwtc.edu/current-students)

> This repository supplements the course. Canvas and the current syllabus remain the authoritative sources for assignment requirements, deadlines, and course policies.

---

<div align="center">

**Good automation solves a problem. Great automation solves it reliably, repeatedly, and in a way someone else can maintain.**

[Return to NWTCLabs](../)

</div>
