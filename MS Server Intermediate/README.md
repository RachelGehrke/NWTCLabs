<div align="center">

# Microsoft Server Intermediate

**Northeast Wisconsin Technical College | 10-150-205**

![Education](https://img.shields.io/badge/Purpose-Education-005A9C?style=flat-square)
![Windows Server](https://img.shields.io/badge/Windows-Server-0078D4?style=flat-square)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4?style=flat-square)
![Identity](https://img.shields.io/badge/Focus-Identity%20Management-7952B3?style=flat-square)
![Infrastructure](https://img.shields.io/badge/Focus-Infrastructure-2E8B57?style=flat-square)

**Build the foundation. Connect the services. Understand the infrastructure.**

[Course Competencies](#-course-competencies) · [Learning Modules](#-learning-modules) · [Technical References](#-technical-reference-library)

</div>

---

## 📖 About This Course

Microsoft Server Intermediate builds on introductory Windows Server coursework to explore the management of core server workloads and services across on-premises, hybrid, and cloud environments. Students implement and manage solutions involving identity, compute, networking, storage, and server management.

Through hands-on labs, case studies, class help desk tickets, knowledge base development, and debriefs, students learn how individual infrastructure components work together to support an organization.

| Course information | Details |
| :--- | :--- |
| Course number | 10-150-205 |
| Credits | 3 |
| Prerequisite | Microsoft Server Intro (10-150-167), with a C or better |
| Textbook | CompTIA Hybrid Server Pro I: Core V5 |
| ISBN | 9781935080848 |
| Publisher | CompTIA |

## 🎯 Course Competencies

1. Configure servers.
2. Configure storage.
3. Manage Active Directory Domain Services.
4. Manage Entra ID.
5. Configure Group Policies.
6. Configure infrastructure services.

## 🧰 Areas of Focus

| Topic | Practical application |
| :--- | :--- |
| Server configuration | Configure and manage Windows Server workloads and services. |
| Storage | Evaluate and configure storage resources for server workloads. |
| Active Directory Domain Services | Manage centralized identities and domain resources. |
| Microsoft Entra ID | Explore cloud identity management and its relationship to hybrid infrastructure. |
| Group Policy | Apply centralized configuration settings to users and computers. |
| Infrastructure services | Understand and configure services that support networked systems. |
| Hybrid administration | Connect on-premises and cloud management concepts. |

## 📚 Learning Modules

The following guide summarizes the learning activities in the course. Refer to Canvas for the current module topics, lab instructions, and submission requirements.

| Module | Learning activities |
| :--- | :--- |
| LM1 | Prerequisite knowledge checks and reflections, Azure Agreement, knowledge base setup, lab, debrief, and palate cleanser. |
| LM2 | Case study, help desk ticket role, knowledge base, lab, quiz, debrief, and palate cleanser. |
| LM3 | Case study, help desk ticket role, knowledge base, lab, quiz, debrief, and palate cleanser. |
| LM4 | Case study, help desk ticket role, knowledge base, lab, quiz, debrief, palate cleanser, and Midterm Reality Check. |
| LM5 | Help desk ticket role, knowledge base, lab, quiz, debrief, and palate cleanser. |
| LM6 | Case study, help desk ticket role, knowledge base, lab, quiz, debrief, and palate cleanser. |
| LM7 | Help desk ticket role, quiz, debrief, and final knowledge base. |
| Course wrap-up | Hybrid Server Pro: Core coursework. |

## 🧠 How You Will Learn

- **Hands-on labs:** Apply concepts in a designated lab environment and verify the results of your configurations.
- **Case studies:** Evaluate realistic infrastructure scenarios and explain your technical decisions.
- **Class help desk tickets:** Practice assigned support roles, communicate clearly, and develop systematic problem-solving habits.
- **Knowledge bases:** Build a reusable collection of technical notes, procedures, commands, and troubleshooting discoveries.
- **Class knowledge base:** Share useful findings and learn from your peers through the course discussion board.
- **Debriefs and reflections:** Identify what worked, what was challenging, and what you would approach differently next time.
- **Quizzes and CompTIA coursework:** Reinforce technical concepts and evaluate your understanding.
- **Palate cleansers:** Take a break from technical work through designated course activities.

## 🚀 Getting Started

1. Open the current learning module in Canvas.
2. Review the instructions, prerequisites, and assigned resources.
3. Locate any supporting files in this repository.
4. Confirm that you are working in the correct lab environment.
5. Complete the activity, test your configuration, and document your findings.
6. Submit your work according to the instructions in Canvas.

> [!IMPORTANT]
> Canvas is the primary source for current assignment requirements, deadlines, grading criteria, and course announcements. This repository provides supporting educational resources.

## 💡 Think Like a Systems Administrator

Infrastructure services rarely operate in isolation. A problem that appears to involve one server may actually originate with identity, networking, storage, permissions, or another dependency.

Before making a configuration change, ask yourself:

- What problem am I solving, and what is the expected result?
- Which users, computers, and services will be affected?
- What dependencies and permissions are required?
- Where should this configuration be applied?
- How can I test the change without introducing unnecessary risk?
- What evidence will demonstrate that the configuration works?
- How would I reverse the change if necessary?

### Document Your Work

A useful knowledge base entry should explain the purpose of a configuration, its prerequisites, the steps or commands used, the expected result, and how to validate it. Include relevant errors, troubleshooting attempts, and lessons learned.

For example, when configuring Group Policy, consider its scope and intended recipients, then verify the resulting settings on an appropriate test system. Creating a policy is not the same as confirming that it applies correctly.

## 🔗 Technical Reference Library

The following official documentation is recommended as supplemental reference material. Use the documentation appropriate to your lab environment and software version.

| Resource | Description |
| :--- | :--- |
| [Windows Server](https://learn.microsoft.com/en-us/windows-server/) | Server administration and infrastructure documentation. |
| [Active Directory Domain Services](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/) | Domain services and on-premises identity. |
| [Microsoft Entra](https://learn.microsoft.com/en-us/entra/) | Cloud identity and access management. |
| [Group Policy](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/group-policy/group-policy-overview) | Centralized user and computer configuration. |
| [Windows Server Storage](https://learn.microsoft.com/en-us/windows-server/storage/) | Storage technologies and management. |
| [Windows Server Networking](https://learn.microsoft.com/en-us/windows-server/networking/) | Networking and infrastructure services. |
| [Microsoft Azure](https://learn.microsoft.com/en-us/azure/) | Cloud infrastructure and hybrid services. |
| [PowerShell](https://learn.microsoft.com/en-us/powershell/) | Command-line administration and automation. |

## 🔒 Lab Safety and Responsible Use

- Perform administrative tasks only in authorized lab environments.
- Verify server names, domains, accounts, and resource groups before making changes.
- Apply least privilege and avoid unnecessary administrative access.
- Never commit passwords, access tokens, private keys, or sensitive information to GitHub.
- Test configuration changes before applying them broadly.
- Follow the Azure Agreement and course instructions regarding resource creation, costs, and cleanup.
- Remove or deallocate cloud resources as directed; deallocation alone does not eliminate every possible charge.
- Follow institutional academic integrity requirements and protect other students' information.

## 🐛 Reporting Issues

Found a broken link, outdated instruction, or technical error? Report repository issues through the [Issues page](https://github.com/RachelGehrke/NWTCLabs/issues), if available, or contact the instructor.

Include the learning module, affected file or task, expected behavior, actual behavior, and relevant sanitized error messages. Never include credentials or private lab information in public reports.

For assignment assistance, contact your instructor by email using the information in Canvas.

## 👩‍💻 Instructor & Navigation

**Rachel Gehrke**  
Northeast Wisconsin Technical College

[GitHub Profile](https://github.com/RachelGehrke) · [NWTC Website](https://www.nwtc.edu/) · [Student Resources](https://www.nwtc.edu/current-students)

[← Return to NWTCLabs](../README.md)

## 📄 Educational Use

These materials are intended for educational use in authorized environments. Contact the maintainer regarding redistribution or adaptation.

---

<div align="center">

**A good systems administrator doesn't just configure individual services. They understand how those services work together.**

Stay curious. Keep experimenting. Never stop learning.

</div>
