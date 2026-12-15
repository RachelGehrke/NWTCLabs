# LM3 Guided Practice: Professional PowerShell Workflow

[Return to LM3 overview](README.md)

## Overview

In LM1 you discovered commands. In LM2 you stored their results. In LM3 you will save those commands in reusable scripts and maintain them using Git and GitHub.

Follow along with your instructor or complete these activities independently.

**Estimated time:** 90–120 minutes of active work, excluding deployment, downloads, and access troubleshooting.

## Learning Objectives

- Configure a Windows VM for PowerShell development using VS Code, PowerShell 7, and Git.
- Distinguish the editor, terminal, and execution environment.
- Create, execute, modify, and test a PowerShell script.
- Clone a repository and use Git to stage, commit, push, and pull changes.
- Authenticate to Azure and verify the active context.
- Investigate and verify AI-generated technical information.
- Document technical work and conceptual learning.

## Before You Begin

- Complete LM1 and LM2 and review variable assignment and PowerShell Help.
- Open the Lab Environment Configuration & Credentials page in Canvas.
- Verify access to your assigned Azure environment, existing course GitHub repository, and Notion knowledge base.
- Use only instructor-approved resources and software.

> [!WARNING]
> Never publish passwords, tokens, authentication codes, tenant or subscription IDs, unredacted account details, or deployment scripts containing secrets. Do not provide these details to AI tools either.

## Activity 1: Deploy and Access Your Development VM

1. Open the Azure portal and verify that you are using your assigned course tenant and subscription.
2. Locate the instructor-approved `lm3-lab-setup.ps1` deployment script using the course environment instructions in Canvas. Follow the instructor's directions for downloading, reviewing, and executing it in the designated environment. Do not run an unreviewed script or guess missing deployment parameters.
3. While deployment runs, review the lecture concepts. After deployment, verify that your assigned resource group and VM exist. The original naming pattern is `PowerShell-Intro-YourName` and `VM-YourName`; use the actual names specified by your instructor.
4. Connect using the course-approved connection method and sign in using the credentials provided in Canvas. Complete any initial Windows setup required by your instructor.
5. Open PowerShell on the VM and run `Get-Location` and `$PSVersionTable`.

> [!IMPORTANT]
> If the deployment fails or the approved script is unavailable, stop and contact your instructor. Do not rerun the deployment under a different name, create additional resources, or expose RDP to the internet as a workaround.

### Checkpoint

- [ ] I can identify and access my assigned VM and distinguish it from Azure Cloud Shell.

## Activity 2: Install and Verify Development Tools

On the Windows VM, check whether the required tools are already installed. Install only missing tools using the approved course method.

- [Visual Studio Code](https://code.visualstudio.com/download): select the Windows installer appropriate for your VM architecture and permissions.
- [PowerShell 7](https://learn.microsoft.com/powershell/scripting/install/installing-powershell-on-windows): if WinGet is available, use the command below.
- [Git for Windows](https://git-scm.com/download/win): use the official installer, retaining Git Credential Manager if offered.

```powershell
winget install --id Microsoft.PowerShell --source winget
```

If WinGet is unavailable, use the official PowerShell installer approved by your instructor. Reopen the terminal after installation so PATH changes take effect.

```powershell
pwsh --version
git --version
```

Launch VS Code from the Start menu. Do not disable security controls to install software; ask your instructor if installation is blocked.

### Checkpoint

- [ ] VS Code opens, and PowerShell 7 and Git report their versions.

## Activity 3: Configure Visual Studio Code

1. Open Extensions in VS Code (`Ctrl+Shift+X`). Install the **PowerShell** extension published by Microsoft (`ms-vscode.PowerShell`).
2. Open the Command Palette (`Ctrl+Shift+P`) and choose **Terminal: Select Default Profile**. Select PowerShell 7 (the profile may be named PowerShell). Open a new terminal.
3. If using the PowerShell extension's integrated console, select PowerShell 7 through its session menu if necessary.
4. Verify the version in the terminal you will actually use:

```powershell
$PSVersionTable
Get-Location
```

The `PSVersion` major version should be 7. The editor is where you write files; the terminal is where you execute commands. Installing the extension does not install PowerShell itself.

### Checkpoint

- [ ] I can identify the editor and terminal and verify that the terminal runs PowerShell 7.

## Activity 4: Clone and Configure Your Repository

1. In GitHub, open your existing PowerShell Intro repository. Copy its HTTPS clone URL using **Code**. Do not create a second repository.
2. In the VS Code Command Palette, select **Git: Clone**, paste the URL, and select a writable parent directory on the VM, such as your Documents folder. Authenticate using the approved GitHub browser or credential manager flow if prompted. Open the cloned folder in VS Code.

Alternatively, from a writable parent directory in PowerShell, run the following with your actual URL substituted for the placeholder, then open the resulting repository folder in VS Code:

```powershell
# Replace the placeholder before running.
git clone 'YOUR-REPOSITORY-HTTPS-URL'
```

Use one cloning method, not both. If the repository is already cloned, open the existing folder instead.

3. Open a terminal in the repository root. Configure your identity for this repository. Replace the example values with your chosen Git commit name and your verified GitHub email or GitHub-provided no-reply email.

```powershell
git config user.name 'Your Commit Name'
git config user.email 'YOUR-GITHUB-COMMIT-EMAIL'
git status
git remote -v
```

Verify that the remote is your own course repository. Git identity is commit attribution, not authentication. Do not embed credentials in remote URLs or publish raw remote output containing private information.

4. Create an `LM3` folder in the repository using the VS Code Explorer if it does not already exist.

### Checkpoint

- [ ] My existing repository is open in VS Code, Git recognizes it, and the remote points to my repository.

## Activity 5: Create and Execute Your First Script

Create `LM3/lm3-lecture.ps1` in the VS Code Explorer. Enter the following familiar commands, using a fictional name or nickname:

```powershell
# My first PowerShell script
$studentName = "Anakin"
$currentDate = Get-Date

$studentName
$currentDate
```

Save the file. From the repository root, run:

```powershell
Get-Location
.\LM3\lm3-lecture.ps1
```

If your terminal is already in LM3, use `.\lm3-lecture.ps1` instead. Observe the output and explain which statements store information and which display it.

If execution is blocked, inspect `Get-ExecutionPolicy -List` and consult your instructor. Do not bypass policy or change machine-wide settings without authorization.

Preserve your first working version from the repository root:

```powershell
git status
git add LM3/lm3-lecture.ps1
git diff --cached
git commit -m "Create first PowerShell script"
```

Review the staged changes before committing. If unrelated changes are staged, stop and resolve them before committing.

### Checkpoint

- [ ] My script runs successfully and its first working version is committed locally.

## Activity 6: Modify, Test, and Verify Your Script

Add a location variable and display it:

```powershell
# My first PowerShell script
$studentName = "Anakin"
$currentDate = Get-Date
$currentLocation = Get-Location

$studentName
$currentDate
$currentLocation
```

Before running, predict what will change. Save the file and run it again from the repository root:

```powershell
.\LM3\lm3-lecture.ps1
git diff -- LM3/lm3-lecture.ps1
```

Compare the output with your prediction. Explain why the date is retrieved again each time the script runs and why the location depends on the terminal's current directory. If necessary, revise and retest.

```powershell
git add LM3/lm3-lecture.ps1
git diff --cached
git commit -m "Add current location to script"
```

### Checkpoint

- [ ] I have tested the revised script and preserved a second working version.

## Activity 7: Push and Retrieve Repository Changes

From the repository root:

```powershell
git status
git log --oneline -5
git push
```

Verify in GitHub that `LM3/lm3-lecture.ps1` exists and that both commits appear in the history. If Git requests authentication, use the approved sign-in flow. If the push is rejected, do not force push.

To practice retrieving a remote change:

1. Verify that `git status` reports a clean working tree.
2. In GitHub's browser interface, create `LM3/guided-practice.md` with the heading `# LM3 Guided Practice` and commit it to the same branch you are using locally. If the file already exists, make a small meaningful edit instead. If branch restrictions prevent this, ask your instructor.
3. Return to the VM and run:

```powershell
git pull --ff-only
git status
```

4. Verify that the new or updated Markdown file appears locally. If the pull reports divergent history or a conflict, stop and seek assistance rather than overwriting work.

### Checkpoint

- [ ] I can explain saving, staging, committing, pushing, and pulling, and have verified both local and remote changes.

## Activity 8: Connect PowerShell to Azure

Run these commands in PowerShell 7 on your VM, not Cloud Shell:

```powershell
Get-Module -ListAvailable Az.Accounts
Get-Command Get-AzSubscription -ErrorAction SilentlyContinue
```

If Az.Accounts is missing, follow the instructor-approved installation method. If PowerShell Gallery installation is permitted, the following installs the account-management module for your user:

```powershell
Install-Module -Name Az.Accounts -Scope CurrentUser
```

Review any repository trust prompts and consult your instructor if installation is blocked. Recheck command availability.

Authenticate using the assigned course account and tenant. If tenant-specific parameters are required, use the values and instructions in Canvas.

```powershell
Connect-AzAccount
Get-AzContext
Get-AzSubscription
```

Verify the active context against the assigned subscription. If it is incorrect, follow the course context-selection instructions before continuing. Do not assume the default is correct.

```powershell
$subscriptions = Get-AzSubscription
$azureContext = Get-AzContext
$subscriptions
$azureContext
```

Compare this experience with Cloud Shell. Which tools and authentication steps were already handled for you there? What is the difference between subscriptions available to your account and your active context?

> [!NOTE]
> These commands are for information collection. Do not create, modify, or delete Azure resources in this activity. Record sanitized descriptions, not raw subscription or context output.

### Checkpoint

- [ ] I can authenticate from the VM, verify my assigned context, and store Azure information in variables.

## Activity 9: Investigate and Verify AI-Generated Information

Use an AI tool only as permitted by your course's AI Usage Guide. This guided exercise does not grant permission to use AI on other assignments.

Ask a focused question, such as:

> I am using PowerShell 7 on a Windows VM. Explain the difference between Get-AzSubscription and Get-AzContext. Include official documentation links and read-only examples.

1. Identify at least two specific claims in the response.
2. Investigate the commands using Help:

```powershell
Get-Help Get-AzSubscription
Get-Help Get-AzContext
Get-Help Get-AzContext -Examples
```

3. Consult official Microsoft documentation if local Help is incomplete. Open and verify any AI-supplied links independently.
4. Compare the claims with the safe command behavior observed in Activity 8. Do not execute unfamiliar AI-generated commands simply because they were suggested.
5. Classify each claim as supported, incomplete, incorrect, or not yet verified. Record the evidence and sources.

Consider this intentionally incorrect instructor-created claim: "A variable containing the result of Get-Date automatically updates whenever it is displayed." Use your LM2 knowledge and a safe test to explain why this is incorrect.

### Checkpoint

- [ ] I can distinguish an AI explanation from verified technical evidence.

## Activity 10: Document Your Learning and Conclude the Session

### GitHub

Complete `LM3/guided-practice.md` in your own repository using these headings:

- Development Environment (tool versions and execution environment)
- First PowerShell Script (relative link to `lm3-lecture.ps1`)
- Script Testing (prediction, observed results, and revision)
- Git Workflow (commands, commit messages, and verification)
- Azure Exploration (sanitized observations and context verification)
- AI Investigation (prompt, claims, verification evidence, evaluation, and sources)
- What I Learned

Use fenced code blocks for commands and representative sanitized output. Do not include raw authentication, context, or account information. Save and review your changes, then from the repository root:

```powershell
git status
git add LM3/guided-practice.md
git diff --cached
git commit -m "Document LM3 guided practice"
git push
```

Verify the Markdown file and script on GitHub.

### Notion

Create or update the following sibling pages in your knowledge base:

```text
PowerShell Intro/
└── LM3/
    ├── Notes
    ├── Commands
    └── Reflections
```

Record the difference between editor and terminal, Git and GitHub, saving and committing, local and cloud execution, and AI claims versus verified evidence. Include useful command examples, troubleshooting notes, and remaining questions in your own words.

### End Your Azure Session

Save all work and verify it is pushed before leaving the VM. If you are finished with Azure for now, sign out of the Azure PowerShell session as appropriate and use the course-approved method to stop and deallocate your VM. Verify the VM status in Azure is **Stopped (deallocated)**. Deallocation stops VM compute charges but other resources may still incur costs. Do not delete the VM or resource group unless instructed.

### Checkpoint

- [ ] My technical work is available in GitHub, my conceptual notes are in Notion, and I have followed the course VM shutdown instructions.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| VM deployment fails | Record the error; contact the instructor before redeploying. |
| `pwsh` or `git` is not recognized | Verify installation and reopen the terminal. |
| Terminal reports PowerShell 5.1 | Select the PowerShell 7 profile and open a new terminal. |
| Git says not a repository | Check `Get-Location`; open the cloned repository root. |
| Git authentication fails | Use the approved credential manager/browser flow; never paste tokens into commands or documentation. |
| Script cannot be found | Verify current location, filename, and `.ps1` extension. |
| Script execution is blocked | Inspect execution policy and consult the instructor. |
| Push or pull fails | Check `git status` and the remote/branch; do not force push or reset work. |
| Azure cmdlet is missing | Check Az.Accounts availability and approved installation instructions. |
| Azure context is incorrect | Follow assigned tenant/subscription instructions before proceeding. |
| AI response cannot be verified | Mark the claim unverified and consult authoritative documentation. |

## Completion Checklist

- [ ] Assigned VM and development tools verified.
- [ ] Existing repository cloned and configured.
- [ ] First script created, tested, revised, and committed.
- [ ] Remote push and pull verified.
- [ ] Azure authentication and context verified.
- [ ] AI claims investigated and evaluated.
- [ ] GitHub and Notion documentation completed.
- [ ] VM shutdown/deallocation instructions followed when finished.

## Next Steps

Return to Canvas for the LM3 operational lab and assessment requirements. The operational lab will build on this development workflow.

## Key Takeaway

A professional PowerShell workflow is more than writing commands: build, run, verify, and commit reusable work. Treat AI-generated information as a starting point for investigation, not a substitute for understanding.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-11 | Rachel Gehrke | Initial release. Established VM and development tool setup, Git version control, first-script development, Azure context verification, responsible AI investigation, and technical documentation checkpoints. |
