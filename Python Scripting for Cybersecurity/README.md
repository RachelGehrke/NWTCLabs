<div align="center">

# Python Scripting for Cybersecurity

**Northeast Wisconsin Technical College | 10-151-102**

![Education](https://img.shields.io/badge/Purpose-Education-005A9C?style=flat-square)
![Python](https://img.shields.io/badge/Python-3-3776AB?style=flat-square&logo=python&logoColor=white)
![Cybersecurity](https://img.shields.io/badge/Focus-Cybersecurity-2E8B57?style=flat-square)
![Automation](https://img.shields.io/badge/Skills-Automation-7952B3?style=flat-square)
![Secure Coding](https://img.shields.io/badge/Practice-Secure%20Coding-0078D4?style=flat-square)

**Think logically. Automate responsibly. Code securely.**

</div>

---

## 📖 About This Course

Welcome to **Python Scripting for Cybersecurity**, part of the Systems Administration and Cybersecurity lab repository at Northeast Wisconsin Technical College (NWTC).

This course introduces Python syntax, scripting, and logic, with an emphasis on automating tasks performed by cybersecurity specialists. Students develop programming fundamentals and apply them to security-related problems while learning to write code that is understandable, reliable, and secure.

You are not expected to become a software engineer overnight. The goal is to develop the confidence to break down a problem, research possible solutions, write code, test your assumptions, and explain your results.

| Course information | Details |
|---|---|
| Course number | 10-151-102 |
| Credits | 2 |
| Prerequisites | Intro to Cybersecurity (10-151-100) and PowerShell for Cybersecurity (10-151-105) |
| Required textbook | None |
| Course materials and submissions | Canvas |

## 🎯 Course Competencies

1. Utilize the basic syntax, data types, and control structures of Python.
2. Explain how Python can be used for scripting and automation in cybersecurity.
3. Apply Python scripting skills to cybersecurity tasks.
4. Utilize Python for network security.
5. Write Python scripts in a virtual environment.
6. Demonstrate the use of security best practices in Python scripts.

## 🧰 Areas of Focus

| Topic | Practical application |
|---|---|
| Python syntax and data types | Represent and manipulate information using appropriate data types. |
| Programming logic | Use conditionals and loops to make decisions and repeat tasks. |
| Scripting and automation | Turn repetitive security-related tasks into repeatable workflows. |
| Network security | Apply Python to authorized network security tasks. |
| Virtual environments | Isolate project dependencies and maintain reproducible workspaces. |
| Secure coding | Validate inputs, protect sensitive information, and handle failures safely. |

## 📚 Learning Activity Guide

The following guide reflects the activities listed in the course syllabus. Consult Canvas for current module instructions, topics, and deadlines.

| Activity | Learning experience |
|---|---|
| Prerequisite review | PowerShell and Intro to Cybersecurity quizzes and reflections |
| LM1 | Lab 1 Assessment and recap questions |
| LM2 | Lab 2 Assessment and recap questions |
| LM3 | Lab 3 Assessment and recap questions |
| Choose Your Fighter | Capstone vs Final Exam Selection |
| Lab 4 / LM5 recap | Lab 4 Assessment and LM5 Recap Questions |
| Lab 5 | Lab 5 Assessment discussion |
| Final assessment | Selected capstone or final exam pathway |

## 🧠 How You Will Learn

- **Prerequisite reviews:** Revisit scripting and cybersecurity concepts from earlier courses.
- **Hands-on labs:** Practice Python and apply programming concepts to security-related tasks.
- **Recap questions:** Reinforce your understanding and identify concepts that need more practice.
- **Reflections and discussions:** Explain your reasoning, evaluate your progress, and learn from others.
- **Final assessment:** Demonstrate your learning through the assessment pathway you select.

## 🚀 Getting Started

1. Review the current learning module in Canvas.
2. Locate and download the corresponding resources from this repository.
3. Prepare the Python environment specified in the lab instructions.
4. Read the entire task before writing code.
5. Develop and test your solution incrementally.
6. Submit your work according to the instructions in Canvas.

Canvas remains the primary source for assignment requirements, grading criteria, announcements, and due dates.

### Downloading repository files

Download individual files from GitHub, or select **Code → Download ZIP** from the [main repository](../). If Git is installed, you can also clone the repository:

```bash
git clone https://github.com/RachelGehrke/NWTCLabs.git
cd "NWTCLabs/Python Scripting for Cybersecurity"
```

### Suggested development environment

Follow your lab instructions for specific software requirements. Common tools include Python 3, a code editor such as Visual Studio Code, a terminal, and Python's built-in `venv` module.

Check your Python installation:

```powershell
python --version
```

On systems where Python is installed as `python3`, substitute that command as appropriate.

### Working with virtual environments

A virtual environment helps keep dependencies for one project separate from those of another. For example, on Windows using PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip --version
```

On Linux or macOS:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip --version
```

If activation is restricted by local policy, follow your instructor's guidance rather than bypassing security controls. You can also invoke the virtual environment's Python executable directly. Install only dependencies required by your lab and use `deactivate` when finished.

## 💡 Think Like a Cybersecurity Scripter

Before writing a script, ask yourself:

- What security problem am I trying to solve?
- What information do I need, and can I trust its source?
- What permissions and dependencies are required?
- What happens if the input is missing, malformed, or unexpected?
- Could the script expose sensitive information or affect another system?
- How can I verify that the output is accurate?
- Could another security professional understand and safely reuse my code?

**A script that runs without errors is not necessarily a script that works correctly.**

### Recommended development workflow

```mermaid
flowchart TD
    A[Define the security task] --> B[Identify inputs and expected outputs]
    B --> C[Write a small working solution]
    C --> D[Test with safe sample data]
    D --> E{Correct and safe results?}
    E -->|No| F[Investigate and revise]
    F --> C
    E -->|Yes| G[Document the solution]
    G --> H[Validate and submit]
```

## 🐍 From Programming Logic to Security Automation

The programming concepts you learn in this course can be combined to solve practical problems. The following illustrative example counts failed login events using fictional data:

```python
login_results = ["success", "failed", "failed", "success"]
failed_count = 0

for result in login_results:
    if result == "failed":
        failed_count += 1

print(f"Failed login events: {failed_count}")
```

This small example combines a list, a variable, a loop, a conditional, and formatted output. In a real security workflow, the data source and interpretation of events would require additional validation. Failed logins alone do not establish malicious activity.

## 📝 Secure Coding Practices

| Practice | Why it matters |
|---|---|
| Validate inputs | Prevent unexpected data from causing incorrect or unsafe behavior. |
| Use meaningful names | Make code easier to understand, review, and maintain. |
| Handle exceptions appropriately | Report failures without silently producing misleading results. |
| Protect secrets | Keep passwords, tokens, and keys out of source code and logs. |
| Use trusted dependencies | Reduce software supply chain risks. |
| Apply least privilege | Limit the impact of errors and unintended actions. |
| Avoid unnecessary sensitive output | Protect confidential data in reports and debugging messages. |
| Document assumptions | Help others understand the scope and limitations of your solution. |

For cryptographic operations, use established libraries and documented algorithms rather than inventing your own encryption methods. Hashing and encryption serve different purposes.

## 🧪 Test Your Code

Testing is part of writing a script, not an optional final step.

| Test scenario | What to verify |
|---|---|
| Valid input | The result matches the expected output. |
| Empty input | The script behaves predictably. |
| Unexpected data type | Invalid data is rejected or handled appropriately. |
| Missing file | The failure is reported clearly. |
| Unavailable network resource | The script handles the failure safely. |
| Insufficient permissions | The script does not incorrectly report success. |
| Sensitive information | Output does not expose secrets or confidential data. |

These are suggested testing practices; follow the specific requirements for each assignment.

## 🏁 Choose Your Fighter: Capstone vs Final Exam

The course provides a choice between a capstone and a final exam. Review both options in Canvas before selecting your assessment pathway.

If you choose the capstone, consider organizing your work around a clearly defined security problem, a documented approach, a working solution, and evidence that your code has been tested. If you choose the final exam, practice explaining and applying the concepts independently rather than memorizing individual code examples.

The official assessment instructions and rubric in Canvas determine the required deliverables.

## 📁 Organizing a Python Project

The following is an illustrative project structure, not a required submission format:

```text
security-project/
├── README.md
├── .gitignore
├── main.py
├── requirements.txt
├── sample_data/
└── tests/
```

A useful project README explains the problem, prerequisites, setup, usage, expected results, and known limitations. Keep virtual environments, caches, credentials, and confidential data out of version control.

Example `.gitignore` entries:

```gitignore
.venv/
__pycache__/
*.pyc
.env
```

Ignoring a file does not remove it from existing Git history. Never commit secrets in the first place.

## 🔗 Technical Reference Library

These supplemental resources are useful starting points for independent learning:

| Resource | Purpose |
|---|---|
| [Python Documentation](https://docs.python.org/3/) | Language and standard library reference |
| [Python Tutorial](https://docs.python.org/3/tutorial/) | Programming fundamentals and examples |
| [Python Virtual Environments](https://docs.python.org/3/library/venv.html) | Isolated Python environments |
| [Python Packaging User Guide](https://packaging.python.org/) | Dependency and package management |
| [PEP 8](https://peps.python.org/pep-0008/) | Python code style guidelines |
| [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) | Secure development practices |
| [GitHub Documentation](https://docs.github.com/) | Repository management and version control |
| [NWTC Student Resources](https://www.nwtc.edu/current-students) | Academic and technology support |

## 🔒 Lab Safety and Responsible Use

These materials are intended for educational use in authorized environments.

- Perform network and security testing only on systems you own or have explicit permission to test.
- Use fictional, sanitized, or instructor-provided data when practicing.
- Review code before executing it, especially code obtained from external sources.
- Do not publish credentials, personal information, or confidential security findings.
- Avoid running scripts with elevated privileges unless required and authorized.
- Follow course academic integrity requirements and applicable institutional policies.

## 🐛 Reporting Issues

Found a typo, broken link, outdated instruction, or problem with a repository resource? Report it through the [NWTCLabs Issues page](https://github.com/RachelGehrke/NWTCLabs/issues).

Include the course name, lab or module, affected file, expected behavior, actual behavior, relevant sanitized error messages, and steps to reproduce the issue. Never include passwords or sensitive data.

For assignment questions or individual troubleshooting assistance, contact your instructor through the course's designated communication channels.

## 👩‍💻 Maintainer & Navigation

**Rachel Gehrke** — Northeast Wisconsin Technical College

- [Main NWTCLabs repository](../)
- [GitHub profile](https://github.com/RachelGehrke)
- [NWTC website](https://www.nwtc.edu/)

---

<div align="center">

**The best security automation doesn't just save time. It helps you make better decisions, consistently and responsibly.**

Stay curious. Keep experimenting. Never stop learning.

</div>
