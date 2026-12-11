<div align="center">

# PowerShell for Cybersecurity

**Northeast Wisconsin Technical College | 10-151-105**

![Education](https://img.shields.io/badge/Education-NWTC-005A9C)
![PowerShell](https://img.shields.io/badge/PowerShell-Scripting-5391FE?logo=powershell)
![Cybersecurity](https://img.shields.io/badge/Cybersecurity-Security_Automation-2E8B57)
![Network Security](https://img.shields.io/badge/Network-Security-7952B3)
![Secure Coding](https://img.shields.io/badge/Secure-Coding-0078D4)

**Investigate with curiosity. Automate with purpose. Script responsibly.**

[About](#-about-this-course) · [Competencies](#-course-competencies) · [Learning activities](#-learning-module-guide) · [Getting started](#-getting-started) · [Resources](#-technical-reference-library)

</div>

---

## 📖 About This Course

Welcome to **PowerShell for Cybersecurity**, part of the Systems Administration and Cybersecurity lab repository at Northeast Wisconsin Technical College (NWTC).

This course introduces PowerShell syntax, scripting, and logic with an emphasis on automating tasks performed by cybersecurity specialists. Students develop foundational programming skills and learn to apply them to security-related problems across multiple environments.

Through hands-on labs, escape rooms, discussions, reflections, and a final project, students develop the confidence to investigate technical problems, discover appropriate commands, and build repeatable solutions.

You do not need to memorize every cmdlet. Learning how to discover commands, understand their output, and validate your results is far more valuable.

| Course information | Details |
|---|---|
| Course number | 10-151-105 |
| Credits | 2 |
| Prerequisites | Cisco Intro (10-150-200) and Windows Client Essentials (10-150-177), both with a C or better |
| Textbook | *Learn PowerShell in a Month of Lunches*, Fourth Edition |
| ISBN | 9781617296963 |
| Publisher | Manning |
| Course materials and submissions | Canvas |

## 🎯 Course Competencies

By the end of this course, students will be able to:

1. Utilize the basic syntax, data types, and control structures of PowerShell.
2. Explain how PowerShell can be used for scripting and automation in cybersecurity.
3. Apply PowerShell scripting skills to cybersecurity tasks.
4. Utilize PowerShell for network security.
5. Utilize PowerShell in multiple environments.
6. Demonstrate the use of security best practices in PowerShell scripts.

## 🧰 Areas of Focus

The following examples illustrate how the course competencies connect to practical security work.

| Topic | Practical application |
|---|---|
| Command discovery | Find cmdlets, parameters, documentation, and examples independently. |
| Syntax and data types | Store, manipulate, and interpret security-related information. |
| Objects and pipelines | Filter and organize system information for investigation. |
| Logic and control structures | Make decisions and repeat tasks programmatically. |
| Security automation | Develop repeatable workflows for routine security tasks. |
| Network security | Examine network configuration and connectivity in authorized environments. |
| System investigation | Collect and interpret system information and event records. |
| Multiple environments | Recognize differences in PowerShell versions, platforms, and available modules. |
| Secure scripting | Protect credentials, validate inputs, and handle failures responsibly. |

## 📚 Learning Module Guide

The activity guide below reflects the course syllabus. Consult Canvas for current instructions, assessment requirements, and deadlines.

| Module | Learning activities |
|---|---|
| LM1 | Prerequisite reviews and reflections, introductions, peer advice, Lab 1 instructions and review questions, escape room, palette cleanser |
| LM2 | Lab 2 instructions and assessment, escape room, palette cleanser |
| LM3 | Lab 3 instructions and assessment, escape room, palette cleanser |
| LM4 | Lab 4 instructions and assessment, escape room, palette cleanser |
| LM5 | Lab 5 instructions and assessment, escape room, palette cleanser |
| LM6 | Lab 6 instructions and assessment, palette cleanser |
| LM7 | Lab 7 instructions and assessment, escape room, palette cleanser |
| Course wrap-up | Final project and post-course debrief |

## 🧠 How You Will Learn

- **Hands-on labs:** Practice commands and scripting techniques in designated environments.
- **Escape rooms:** Apply problem-solving skills to challenges that encourage experimentation and command discovery.
- **Prerequisite reviews and reflections:** Identify existing strengths and areas that need additional practice.
- **Peer advice:** Share strategies and learn from other students' experiences.
- **Palette cleansers:** Take a break from technical work and engage with the learning community.
- **Final project:** Bring together scripting skills in an integrated solution.
- **Post-course debrief:** Reflect on your progress, challenges, and next steps.

## 🚀 Getting Started

1. Review the current learning module in Canvas.
2. Open the lab environment specified in the instructions.
3. Download the relevant supporting files from this repository.
4. Verify your PowerShell version and required modules.
5. Work through the lab, testing commands incrementally.
6. Submit your work according to the instructions in Canvas.

You can download individual files from GitHub or clone the repository if Git is available:

```bash
git clone https://github.com/RachelGehrke/NWTCLabs.git
cd "NWTCLabs/PowerShell for Cybersecurity"
```

Check your PowerShell environment:

```powershell
$PSVersionTable
Get-Module -ListAvailable
```

> [!NOTE]
> Windows PowerShell 5.1 and PowerShell 7 are not identical. Some Windows-specific cmdlets and modules may not be available on other platforms. Follow the environment requirements in each lab.

## 🔍 Discover Before You Memorize

PowerShell includes tools that help you learn independently:

```powershell
# Find commands related to network configuration
Get-Command -Noun NetIPConfiguration

# Explore command examples
Get-Help Get-NetIPConfiguration -Examples

# Examine the properties and methods of returned objects
Get-Service | Get-Member
```

The network configuration example requires a Windows environment with the appropriate module.

### Example: Reviewing service information

```powershell
Get-Service |
    Where-Object { $_.Status -eq 'Running' } |
    Select-Object Name, DisplayName, Status
```

This read-only Windows example demonstrates object filtering and selecting useful properties. A running service is not inherently suspicious; security conclusions require context and supporting evidence.

## 💡 Think Like a Cybersecurity Scripter

Before writing a script, ask yourself:

- What security problem am I trying to solve?
- What systems am I authorized to access?
- What information do I need, and how reliable is it?
- Which commands return the objects I need?
- What happens if a system is unavailable or access is denied?
- Could the script expose sensitive information or change a system unexpectedly?
- How will I verify that my results are accurate?

```mermaid
flowchart TD
    A[Define the security task] --> B[Discover commands and identify inputs]
    B --> C[Test in an authorized environment]
    C --> D[Build the script incrementally]
    D --> E{Accurate and safe results?}
    E -->|No| B
    E -->|Yes| F[Document and validate]
    F --> G[Submit or reuse responsibly]
```

## 📝 Secure Scripting Practices

| Practice | Why it matters |
|---|---|
| Meaningful names | Make scripts easier to read and maintain. |
| Input validation | Prevent unexpected or malformed values from causing unintended behavior. |
| Least privilege | Limit the impact of errors and unnecessary access. |
| Credential protection | Avoid hard-coded passwords, tokens, and secrets. |
| Error handling | Distinguish successful results from failures or incomplete data. |
| Object-based processing | Preserve structured information for filtering and analysis. |
| Safe testing | Use designated lab systems and representative sample data. |
| Documentation | Explain purpose, dependencies, limitations, and expected results. |

Avoid treating missing output as proof that a system is secure. A command may return nothing because of permissions, connectivity, filtering, or configuration differences.

## 🧪 Test Your Scripts

The following testing scenarios are recommended when developing security automation:

| Scenario | What to verify |
|---|---|
| Expected input | The script produces accurate results. |
| Empty or invalid input | The script responds predictably. |
| No matching records | The result is distinguishable from a failed query. |
| Access denied | Errors are reported without exposing credentials. |
| Unavailable system | The script handles connectivity failures appropriately. |
| Multiple records | Filters and loops process the intended objects. |
| Repeated execution | The script does not introduce unintended side effects. |

## 🏁 Final Project

The final project is an opportunity to demonstrate the skills developed throughout the course. Follow the project requirements and rubric in Canvas.

As a recommended approach, define your problem, identify inputs and outputs, develop your script in small sections, test representative scenarios, and document your results. Be prepared to explain your decisions and how you verified your solution.

An illustrative project organization might look like this:

```text
security-project/
├── README.md
├── .gitignore
├── SecurityReport.ps1
├── sample-data/
└── testing-notes.md
```

This structure is a suggestion, not a required submission format.

## 🔗 Technical Reference Library

These supplemental resources can help you research commands and develop professional scripting habits.

| Resource | Purpose |
|---|---|
| [Microsoft PowerShell documentation](https://learn.microsoft.com/en-us/powershell/) | Language and cmdlet reference |
| [PowerShell scripting overview](https://learn.microsoft.com/en-us/powershell/scripting/overview) | Scripting concepts and guidance |
| [PowerShell about topics](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_topics) | Variables, operators, loops, and language concepts |
| [Windows Server documentation](https://learn.microsoft.com/en-us/windows-server/) | Windows infrastructure and administration |
| [Microsoft Security documentation](https://learn.microsoft.com/en-us/security/) | Security concepts and Microsoft technologies |
| [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer) | Optional static analysis and scripting quality checks |
| [GitHub Docs](https://docs.github.com/) | Repository navigation and version control |
| [NWTC Student Resources](https://www.nwtc.edu/current-students) | Academic and technology support |

## 🔒 Lab Safety and Responsible Use

- Run security-related commands only against systems and networks you own or are explicitly authorized to test.
- Use the lab environment designated in Canvas.
- Never publish credentials, access tokens, personal information, or confidential logs.
- Review commands before executing them, especially commands that modify systems or security settings.
- Use `-WhatIf` for supported commands when evaluating potential changes; it is not available for every command.
- Follow course academic integrity requirements. AI may assist with troubleshooting, outlining, and finding resources, but submitted work must be your own. Do not copy and paste AI-generated assignments; cite permitted AI assistance and consult the current syllabus for applicable limits.

## 🐛 Reporting Issues

If a resource is outdated or a lab does not behave as expected, contact your instructor with the module and file name, PowerShell version, expected and actual results, relevant error messages, and troubleshooting steps already attempted. Remove sensitive information before sharing screenshots or logs.

## 👩‍💻 Instructor & Course Navigation

**Instructor:** Rachel Gehrke — Northeast Wisconsin Technical College

Use the contact information in Canvas for course-specific questions and assignment support.

This course prepares students for further security automation coursework. The syllabus identifies a C or better as the minimum grade for progression to Python for Cybersecurity.

- [NWTCLabs repository home](../README.md)
- [Python Scripting for Cybersecurity](../Python%20Scripting%20for%20Cybersecurity/)

---

<div align="center">

**A good security script doesn't just collect information. It helps you understand what that information means and what to do with it.**

</div>
