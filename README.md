<div align="center">

# NWTC | Systems Administration & Cybersecurity

### Lab Resources & Technical Documentation

![Education](https://img.shields.io/badge/Purpose-Education-005A9C?style=flat-square)
![Windows Server](https://img.shields.io/badge/Windows-Server-0078D4?style=flat-square)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=flat-square)
![Python](https://img.shields.io/badge/Python-Scripting-3776AB?style=flat-square&logo=python&logoColor=white)
![Cybersecurity](https://img.shields.io/badge/Focus-Cybersecurity-2E8B57?style=flat-square)

**Learn. Build. Break. Troubleshoot. Repeat.**

[Course Resources](#course-resources) · [Learning Pathways](#learning-pathways) · [Getting Started](#getting-started) · [Technical References](#technical-reference-library) · [Report an Issue](https://github.com/RachelGehrke/NWTCLabs/issues)

</div>

---

## About

Welcome to **NWTCLabs**, a centralized collection of hands-on lab resources, scripts, supporting files, and technical documentation for Systems Administration and Cybersecurity courses at Northeast Wisconsin Technical College (NWTC).

These resources connect classroom concepts to practical IT work: building infrastructure, managing endpoints, automating administrative tasks, investigating security issues, and communicating technical information effectively.

The goal is to develop capable, curious professionals who can work independently, troubleshoot unfamiliar problems, and explain the reasoning behind their solutions.

## Course Resources

Select your course below to access its dedicated directory and course resources.

### Systems Administration

**Table: Systems Administration**

| Course | Areas of focus |
| --- | --- |
| [Microsoft Server Intro](./MS%20Server%20Intro/) | Windows Server fundamentals, Active Directory, storage, remote management, and infrastructure services |
| [Microsoft Server Intermediate](./MS%20Server%20Intermediate/) | Server configuration, storage, Group Policy, Entra ID, and hybrid infrastructure |
| [Microsoft Server Advanced](./MS%20Server%20Advanced/) | Server security, recovery, failover clustering, virtualization, and advanced troubleshooting |
| [Microsoft Endpoint Administrator](./MS%20Endpoint%20Administrator/) | Intune, Configuration Manager, device deployment, identity, compliance, and endpoint security |

### Scripting & Automation

**Table: Scripting and Automation**

| Course | Areas of focus |
| --- | --- |
| [PowerShell Intro](./PowerShell%20Intro/) | Command discovery, variables, conditionals, loops, and programming logic |
| [PowerShell Intermediate](./PowerShell%20Intermediate/) | Script development, remoting, jobs, CIM/WMI, and Active Directory automation |
| [PowerShell Advanced](./PowerShell%20Advanced/) | Advanced functions, modules, scripting best practices, and Desired State Configuration |

### Cybersecurity

**Table: Cybersecurity**

| Course | Areas of focus |
| --- | --- |
| [Cybersecurity Documentation & Awareness](./CS%20Documentation%20%26%20Awareness/) | Technical documentation, security awareness, and professional communication |
| [Compliance Fundamentals](./Compliance%20Fundamentals/) | Compliance requirements, security procedures, evidence, and information protection |
| [PowerShell for Cybersecurity](./PowerShell%20for%20Cybersecurity/) | PowerShell fundamentals, security automation, network security, and secure scripting |
| [Python Scripting for Cybersecurity](./Python%20Scripting%20for%20Cybersecurity/) | Python fundamentals, cybersecurity automation, network security, and virtual environments |

## Learning Pathways

The following sequences illustrate how related courses build on one another. They are not a complete prerequisite or graduation plan; consult the current college catalog and your academic advisor for official requirements.

```mermaid
flowchart TD
    subgraph Server[Windows Server]
        direction TB
        S1[Server Intro] --> S2[Server Intermediate] --> S3[Server Advanced]
        S2 --> E[Endpoint Administration]
    end
    subgraph Automation[Systems Administration Scripting]
        direction TB
        P1[PowerShell Intro] --> P2[PowerShell Intermediate] --> P3[PowerShell Advanced]
    end
    subgraph Security[Cybersecurity Scripting]
        direction TB
        C1[PowerShell for Cybersecurity] --> C2[Python Scripting for Cybersecurity]
    end
```

Documentation, security awareness, and compliance complement technical skills across the curriculum.

## Getting Started

1. Open the directory for your course and review its README.
2. Locate the files associated with your current learning module or activity.
3. Review the instructions, prerequisites, and required environment in Canvas.
4. Download the supporting files you need.
5. Complete, test, and document your work in the designated lab environment.
6. Submit your work according to the assignment instructions.

> [!IMPORTANT]
> Canvas and your current course syllabus are the authoritative sources for assignment requirements, due dates, grading, and course policies. This repository supplements those resources.

### Downloading Files

Open an individual file in GitHub and use its download option, or select **Code → Download ZIP** from the repository home page to download the entire collection.

If Git is installed, you can clone the repository:

```bash
git clone https://github.com/RachelGehrke/NWTCLabs.git
cd NWTCLabs
```

To update an existing clone, run the following from its directory after saving any local changes:

```bash
git pull
```

Keep your own coursework separate from the shared instructional repository. Do not publish assessment solutions or sensitive lab information without authorization.

## Repository Structure

```text
NWTCLabs/
├── CS Documentation & Awareness/
├── Compliance Fundamentals/
├── MS Endpoint Administrator/
├── MS Server Advanced/
├── MS Server Intermediate/
├── MS Server Intro/
├── PowerShell Advanced/
├── PowerShell Intermediate/
├── PowerShell Intro/
├── PowerShell for Cybersecurity/
├── Python Scripting for Cybersecurity/
├── _HelperScripts/
├── _LabTracking/
├── .gitignore
└── README.md
```

### Supporting Resources

**Table: Supporting Resources**

| Directory | Purpose |
| --- | --- |
| [_HelperScripts](./_HelperScripts/) | Supporting utilities for lab development and maintenance |
| [_LabTracking](./_LabTracking/) | Resources for tracking and organizing lab materials |

Directories beginning with an underscore support repository and lab maintenance. Students should use them when directed by their instructor.

## Technical Reference Library

Use official documentation to investigate unfamiliar concepts, commands, and configuration options. These are supplemental references; individual courses may specify additional resources.

**Table: Reference Library**

| Topic | Reference |
| --- | --- |
| Windows Server | [Microsoft Learn](https://learn.microsoft.com/en-us/windows-server/) |
| Microsoft Azure | [Azure documentation](https://learn.microsoft.com/en-us/azure/) |
| Microsoft Entra | [Entra documentation](https://learn.microsoft.com/en-us/entra/) |
| Microsoft Intune | [Intune documentation](https://learn.microsoft.com/en-us/intune/) |
| Configuration Manager | [Configuration Manager documentation](https://learn.microsoft.com/en-us/mem/configmgr/) |
| PowerShell | [PowerShell documentation](https://learn.microsoft.com/en-us/powershell/) |
| Python | [Python documentation](https://docs.python.org/3/) |
| Cybersecurity and compliance | [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) · [CISA](https://www.cisa.gov/) · [CIS Controls](https://www.cisecurity.org/controls) |
| Secure development | [OWASP](https://owasp.org/) |
| Git and GitHub | [Git documentation](https://git-scm.com/doc) · [GitHub Docs](https://docs.github.com/) |
| Visual Studio Code | [VS Code documentation](https://code.visualstudio.com/docs) |

## Approach to Learning

Technology changes constantly. Knowing how to learn, investigate, and adapt matters just as much as knowing how to configure a particular system.

- **Discover:** Use help systems, documentation, and command discovery rather than relying on memorization.
- **Build:** Work incrementally and understand what each configuration or line of code accomplishes.
- **Test:** Compare expected and actual results, including failure scenarios.
- **Troubleshoot:** Collect evidence, form a hypothesis, and change one variable at a time.
- **Document:** Record decisions, results, and lessons learned so your work can be reproduced.
- **Reflect:** Consider what you would do differently next time and where else you could apply your knowledge.

> [!TIP]
> A completed checklist is not the same as understanding. Challenge yourself to explain why your solution works, what might cause it to fail, and how you could adapt it to a different environment.

## Lab Safety & Responsible Use

- Work only within authorized systems and designated lab environments.
- Review scripts before executing them, especially those requiring elevated privileges or making configuration changes.
- Protect passwords, access tokens, private keys, personal information, and other sensitive data. Never commit secrets to GitHub.
- Verify your target systems and scope before running administrative or security commands.
- Follow course-specific cloud licensing and cost restrictions; clean up resources when instructed.
- Follow the current course policies for academic integrity, collaboration, and AI assistance.

## Reporting Issues

Technology and documentation evolve. If you discover a missing file, broken link, outdated command, or incorrect instruction, please [open an issue](https://github.com/RachelGehrke/NWTCLabs/issues).

Include the course name, learning module, affected file or instruction, expected behavior, actual behavior, and relevant troubleshooting steps. Sanitize screenshots and logs before posting.

For assignment questions, grades, or individual lab assistance, contact your instructor through Canvas instead of posting publicly.

## Maintainer & Educational Use

**Rachel Gehrke**  
Systems Administration & Cybersecurity  
Northeast Wisconsin Technical College

[GitHub Profile](https://github.com/RachelGehrke) · [NWTC Website](https://www.nwtc.edu/)

These materials are intended for educational use. Contact the maintainer regarding redistribution or adaptation of instructional materials.

---

<div align="center">

**You don't have to know everything. You have to know how to figure things out.**

</div>
