<div align="center">

# PowerShell Intro

**Northeast Wisconsin Technical College | 10-150-191**

![Education](https://img.shields.io/badge/Purpose-Education-005A9C?style=flat-square)
![PowerShell](https://img.shields.io/badge/PowerShell-Fundamentals-5391FE?style=flat-square&logo=powershell)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4?style=flat-square)
![GitHub](https://img.shields.io/badge/Version_Control-GitHub-24292e?style=flat-square&logo=github)
![Logic](https://img.shields.io/badge/Focus-Programming_Logic-7952B3?style=flat-square)

**Discover the commands. Understand the logic. Build your confidence.**

[Course Overview](#-about-this-course) · [Learning Modules](#-learning-module-guide) · [Reference Library](#-technical-reference-library)

</div>

---

## 📖 About This Course

Welcome to **PowerShell Intro**, part of the Systems Administration and Cybersecurity lab repository at Northeast Wisconsin Technical College (NWTC).

This course develops foundational knowledge of the PowerShell language, editors, and programming logic. Students learn to discover commands, work with variables, and use conditional statements and loops to solve problems. Reading assignments, hands-on labs, GitHub submissions, Notion reflections, and a capstone provide opportunities to practice and demonstrate these skills.

You do not need to memorize every command or become an expert programmer overnight. Start small, experiment, and learn to use the tools available to you.

**Table: Course Info**

| Course information | Details |
|---|---|
| Course number | 10-150-191 |
| Credits | 1 |
| Prerequisites | Cisco Intro (10-150-200) and Windows Client Essentials (10-150-177), C or better in both |
| Textbook | *Learn PowerShell in a Month of Lunches*, Fourth Edition |
| ISBN | 9781617296963 |
| Course platforms | Canvas, GitHub, Notion, Microsoft Azure |

## 🎯 Course Competencies

1. Utilize PowerShell Help.
2. Utilize PowerShell cmdlets.
3. Utilize PowerShell Variables.
4. Apply PowerShell Logic, Loops, and Conditionals.

## 🧰 Areas of Focus

**Table: Areas of Focus**

| Topic | Practical application |
|---|---|
| PowerShell help | Find documentation, syntax, parameters, and examples. |
| Cmdlets | Discover and execute commands using the Verb-Noun naming convention. |
| Variables | Store and reuse information in commands and scripts. |
| Editors | Write, read, and revise PowerShell code. |
| Logic and conditionals | Make decisions based on values and conditions. |
| Loops | Repeat actions without manually duplicating commands. |
| Documentation | Explain what code does and record what you learn. |
| Version control | Organize and track coursework in GitHub. |

## 📚 Learning Module Guide

The following guide summarizes the learning activities in the course syllabus. Refer to Canvas for current instructions, specific topics, and submission requirements.

**Table: Module Guide**

| Module | Learning activities |
|---|---|
| LM1 | Course orientation, Azure agreement, Notion knowledge base setup, reading assignments, lab, and palate cleanser. |
| LM2 | Reading assignments, lab, GitHub and Notion submissions, and palate cleanser. |
| LM3 | Reading assignments, lab, GitHub and Notion submissions, and palate cleanser. |
| LM4 | Midterm Reality Check, reading assignments, lab, and palate cleanser. |
| LM5 | Reading assignments, lab, GitHub and Notion submissions, and palate cleanser. |
| LM6 | Reading assignments, lab, GitHub and Notion submissions, and palate cleanser. |
| LM7 | Capstone Sprint, GitHub and Notion submissions, and palate cleanser. |
| LM8 | Final capstone repository and Notion submission, and palate cleanser. |

## 🧠 How You Will Learn

- **Reading assignments:** Explore PowerShell concepts and practice what you read.
- **Hands-on labs:** Apply commands and programming logic in an authorized environment.
- **GitHub:** Store your code and develop a record of your technical progress.
- **Notion:** Build a searchable knowledge base and reflect on what you learned.
- **Midterm Reality Check:** Evaluate your progress and identify areas where you need more practice.
- **Palate cleansers:** Engage with the course community through discussion activities.
- **Capstone:** Bring your foundational skills together through a sprint and final project.

## 🚀 Getting Started

1. Review the current syllabus and learning module in Canvas.
2. Complete the required workspace and knowledge base preparation.
3. Open the PowerShell environment specified by your instructor.
4. Locate and download the supporting files for your activity.
5. Work through the activity, testing commands as you go.
6. Save your original work in GitHub and document your learning in Notion as directed.
7. Submit the required links in Canvas.

To download the repository, select **Code → Download ZIP** from the [repository home](https://github.com/RachelGehrke/NWTCLabs), or clone it if Git is installed:

```bash
git clone https://github.com/RachelGehrke/NWTCLabs.git
cd "NWTCLabs/PowerShell Intro"
```

> [!NOTE]
> Canvas and your current instructor's directions are the authoritative sources for assignments, deadlines, and grading requirements.

## 🔍 Discover Before You Memorize

PowerShell provides built-in tools to help you figure out unfamiliar commands. Try these read-only examples in a suitable Windows PowerShell environment:

```powershell
# Discover commands related to services
Get-Command -Noun Service

# Explore examples for a command
Get-Help Get-Service -Examples

# Inspect the properties and methods of returned objects
Get-Service | Get-Member
```

The following example combines variables, comparison logic, and a conditional:

```powershell
$freeSpaceGB = 25
$minimumSpaceGB = 20

if ($freeSpaceGB -lt $minimumSpaceGB) {
    Write-Output 'Low disk space'
} else {
    Write-Output 'Sufficient disk space'
}
```

Try changing the variable values and predicting the output before running the example again. These are supplemental practice examples, not assignment solutions.

## 💡 Think Like a Scripter

Before running a command or writing a script, ask yourself:

- What am I trying to accomplish?
- What information do I need?
- How can I discover the appropriate command?
- What result do I expect?
- What actually happened, and why?
- Can I explain the code in my own words?

```mermaid
flowchart TD
    A[Understand the task] --> B[Discover a command]
    B --> C[Test a small example]
    C --> D{Expected result?}
    D -->|No| E[Read help and investigate]
    E --> C
    D -->|Yes| F[Build on the working code]
    F --> G[Document and save your work]
```

## 📝 Build Your Knowledge Base

A useful knowledge base is more than a collection of screenshots. Record the purpose of a command, its syntax, a working example, the result, and any errors you encountered. Explain the solution in your own words so that you can use it again in a future course or job.

## 📁 Build Your Professional Portfolio

An example student repository structure (adapt it to your instructor's requirements):

```text
PowerShell-Intro/
├── README.md
├── .gitignore
├── LM1/
├── LM2/
├── ...
└── Capstone/
```

Use meaningful filenames and commit messages. Keep unrelated files and sensitive information out of your repository. A README should explain the purpose of your work, how to use it, and any prerequisites.

## 🧪 Test Your Code

**Table: Testing Code**

| Practice scenario | What to check |
|---|---|
| Change a variable | Does the output reflect the new value? |
| Test a conditional | Can you demonstrate both branches? |
| Test a loop | Does it repeat the expected number of times? |
| Test a boundary | What happens when values are equal? |
| Read an error | Can you identify the cause and explain your correction? |

Make one change at a time and test frequently. A script that runs without errors does not necessarily produce the correct result.

## 🏁 Capstone Project

The capstone is an opportunity to demonstrate the foundational skills you have developed throughout the course. LM7 includes a Capstone Sprint; LM8 includes the final GitHub repository and Notion submission.

As you prepare, break the problem into smaller tasks, test your commands, explain your logic, and organize your work. Follow the actual capstone instructions and rubric in Canvas.

## 🔗 Technical Reference Library

These supplemental resources can help you explore concepts and troubleshoot independently.

**Table: Reference Library**

| Resource | Purpose |
|---|---|
| [Microsoft PowerShell documentation](https://learn.microsoft.com/en-us/powershell/) | Official language and command reference. |
| [PowerShell learning resources](https://learn.microsoft.com/en-us/powershell/scripting/learn/overview) | Guided introduction to PowerShell. |
| [GitHub Docs](https://docs.github.com/) | Repositories, commits, and Markdown. |
| [Notion Help Center](https://www.notion.com/help) | Knowledge base organization and documentation. |
| [Microsoft Azure documentation](https://learn.microsoft.com/en-us/azure/) | Cloud platform reference. |
| [NWTC Student Resources](https://www.nwtc.edu/current-students) | Student support and technology resources. |

## 🔒 Lab Safety and Responsible Use

- Execute commands only in authorized lab environments.
- Understand what a command does before running it, especially commands that modify or delete resources.
- Use administrative privileges only when required.
- Never commit passwords, tokens, credentials, or confidential information to GitHub.
- Follow your Azure agreement and instructor directions regarding resource costs and cleanup.
- Follow the current course academic integrity and AI-use policy. Use AI to support learning where permitted, cite incorporated AI output, and submit original work rather than generated code or writing.

## 🐛 Reporting Issues

If you find an outdated instruction, broken link, or error in repository materials, report it through [GitHub Issues](https://github.com/RachelGehrke/NWTCLabs/issues), if enabled. Include the module, affected file or instruction, expected result, actual result, and relevant error messages. Remove sensitive information before posting.

For assignment help, contact your current instructor through the communication channels specified in Canvas or the syllabus.

## 👩‍💻 Course Navigation

**Table: Course Navigation**

| Course | Focus |
|---|---|
| **PowerShell Intro** | Language fundamentals and programming logic (you are here). |
| [PowerShell Intermediate](../PowerShell%20Intermediate) | Practical scripting and systems administration automation. |
| [PowerShell Advanced](../PowerShell%20Advanced) | Advanced functions, modules, and configuration management. |

[Return to NWTCLabs](../) · [NWTC](https://www.nwtc.edu/)

---

<div align="center">

**You don't have to know every command. You just have to be curious enough to find it, test it, and understand it.**

</div>
