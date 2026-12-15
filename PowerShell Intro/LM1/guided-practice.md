# LM1 Guided Practice: Introduction to PowerShell and Course Tools

## Overview

In this guided practice, you will prepare your course tools and complete your first PowerShell activities. You are not expected to memorize commands or understand every piece of output yet. Focus on exploring, asking questions, and building good technical habits.

Follow along with your instructor during class or complete the activities independently if you are learning asynchronously.

**Estimated time:** 45–60 minutes, excluding account or access troubleshooting.

## Learning Objectives

- Access Azure Cloud Shell and verify your PowerShell environment.
- Execute basic PowerShell commands and examine their output.
- Discover commands and investigate their purpose using built-in Help.
- Create a GitHub repository and commit Markdown documentation.
- Organize your Notion knowledge base and reflect on your learning.

## The Learning Workflow

| Stage | Tool | Purpose |
| --- | --- | --- |
| Learn | Lecture, textbook, Notion | Develop understanding |
| Do | PowerShell | Apply your knowledge |
| Store | GitHub | Document your technical work |
| Reflect | Notion | Explain what you learned |

## Before You Begin

- Complete the required LM0 orientation activities, including the Azure Agreement Contract.
- Locate the Azure Tenant Assignments and Lab Environment Configuration & Credentials pages in Canvas.
- Have access to your NWTC account and multifactor authentication (MFA).
- Have access to the Notion account you created in LM0.
- Review the course documentation standards in Canvas.

> Never publish passwords, authentication codes, access tokens, tenant IDs, subscription IDs, or unredacted account information in GitHub or Notion.

## Activity 1: Access Your Azure Environment

1. Open the Azure Tenant Assignments page in Canvas and locate your assigned tenant ID.
2. Open a private or incognito browser window.
3. Navigate to `https://portal.azure.com/<your-tenant-id>`, replacing the placeholder with your assigned tenant ID.
4. Sign in using your NWTC email address.
5. Complete MFA if prompted.
6. Verify that you are in your assigned Azure tenant.

If you cannot sign in or locate your assigned environment, consult the Canvas environment instructions or contact your instructor. Do not create a personal paid Azure subscription to work around an access problem.

### Checkpoint

- [ ] I can access the Azure portal using my assigned account.
- [ ] I am working in my assigned tenant.

## Activity 2: Start PowerShell in Azure Cloud Shell

1. Select the Cloud Shell terminal icon in the Azure portal toolbar.
2. Select **PowerShell** if prompted to choose a shell.
3. Follow the course-specific Cloud Shell configuration instructions in Canvas. If prompted to select a subscription, select your assigned course subscription and apply the selection.
4. Wait for the PowerShell prompt to appear.
5. Run:

```powershell
$PSVersionTable
```

Locate the `PSVersion`, `Platform`, and `OS` entries in the output.

> Azure Cloud Shell runs in a cloud-hosted environment. Commands that examine the local operating system or processes describe that environment, not your personal computer or an Azure virtual machine.

### Checkpoint

- [ ] My Cloud Shell session is running PowerShell rather than Bash.
- [ ] I can identify the PowerShell version.

## Activity 3: Run Your First Commands

Run each command individually. Press Enter after each command and examine its output.

```powershell
Get-Process
```

This command retrieves information about processes running in your current environment.

Consider:

- What information is displayed?
- Can you identify a process name or ID?
- Is this information about your personal computer or Cloud Shell?

Next, run:

```powershell
Get-AzSubscription
```

This command retrieves information about Azure subscriptions accessible to your account.

Consider:

- How is the output similar to the previous command?
- How is it different?
- What information might be useful to an Azure administrator?

PowerShell works with structured objects. The tables you see are formatted representations of those objects. We will explore objects and their properties in later modules.

## Activity 4: Discover Commands and Use Help

PowerShell cmdlets generally follow a Verb-Noun naming convention. For example, in `Get-Date`, `Get` describes the action and `Date` describes what the action retrieves.

Run:

```powershell
Get-Command -Noun Date
```

Examine the results. You may see commands that retrieve or change date information. Do not execute commands that modify the environment during this activity.

Investigate the read-only command `Get-Date`:

```powershell
Get-Help Get-Date
Get-Help Get-Date -Examples
```

If examples are unavailable in your local Help system, consult the official [Get-Date documentation](https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/get-date).

Now run:

```powershell
Get-Date
```

Compare the result with what you learned from Help.

### Checkpoint

- [ ] I can discover commands using `Get-Command`.
- [ ] I can investigate a command using `Get-Help`.
- [ ] I understand why I should investigate unfamiliar commands before executing them.

## Activity 5: Create Your GitHub Repository

If you already created your course repository, verify its name and README instead of creating another one.

1. Navigate to [GitHub](https://github.com/).
2. Sign in or create an account. A personal email address allows you to retain access after graduation.
3. Create a new repository using the following naming convention:

   ```text
   powershell-intro-firstname
   ```

   Replace `firstname` with your first name. For example, `powershell-intro-Anakin`.
4. Select the repository visibility permitted by your instructor. If using a private repository, grant your instructor access as directed in Canvas.
5. Enable the option to add a README file.
6. Create the repository.

> GitHub Copilot and other AI features are subject to the AI usage designation in Canvas. Having a feature enabled does not mean it is authorized for an activity.

### Update Your README

1. Open `README.md` and select the edit (pencil) icon.
2. Add or adapt the following starter content, following the course README standards in Canvas:

   ```markdown
   # PowerShell Learning Journal

   This repository documents my learning in PowerShell Intro.

   ## Learning Modules

   - [LM1 - Foundations](LM1/guided-practice.md)
   ```

   If you already have a course README, preserve its existing content and add the LM1 link where appropriate.
3. Select **Commit changes**.
4. Enter a meaningful commit message, such as `Initialize PowerShell learning journal`.
5. Commit the changes to your repository's default branch.

The LM1 link will work after you create the file in Activity 7.

A commit records a version of your work and provides a history of changes.

### Checkpoint

- [ ] My course repository exists and follows the naming convention.
- [ ] My README is committed.
- [ ] My instructor can access my repository.

## Activity 6: Organize Your Notion Knowledge Base

1. Sign in to Notion.
2. Open your **PowerShell Intro** page created during LM0.
3. Create a subpage named **LM1**.
4. Under LM1, create three sibling pages: **Notes**, **Commands**, and **Reflections**.

Your knowledge base should look like this:

```text
PowerShell Intro
└── LM1
    ├── Notes
    ├── Commands
    └── Reflections
```

### Your First Notion Entry

Open **LM1 → Notes** and add a heading named **Introduction to PowerShell**.

Answer these questions in your own words:

- What is PowerShell?
- What do you think PowerShell will be used for in this course or in an IT career?

Your answers do not need to be perfect. This is a starting point for your understanding.

## Activity 7: Bring It All Together

### Do — PowerShell

Return to Cloud Shell and run:

```powershell
Get-Process
Get-AzSubscription
Get-Date
```

### Store — GitHub

1. Open your course repository.
2. Select **Add file → Create new file**.
3. Enter `LM1/guided-practice.md` as the filename. GitHub will create the LM1 directory if it does not already exist.
4. Use the following Markdown structure as a starting point:

   ````markdown
   # LM1 Guided Practice

   ## Commands Executed

   ```powershell
   Get-Process
   Get-AzSubscription
   Get-Date
   ```

   ## What I Noticed

   - Describe one observation from your own command output.
   - Describe a similarity or difference between the commands.

   ## Command Discovery

   - Command investigated:
   - What I learned from Help:
   ````

5. Replace the prompts with your own observations and findings.
6. Commit the file with a meaningful message, such as `Complete LM1 guided practice`.
7. Verify that the LM1 link in your repository README opens the new file.

Do not paste complete subscription output or other sensitive environment information into your documentation.

### Reflect — Notion

Open **LM1 → Reflections** and add a heading named **Guided Practice Reflection**.

Answer the following questions:

- What was confusing?
- What seemed easy?
- What do you want to learn next?

In **LM1 → Commands**, record `Get-Command` and `Get-Help` along with a brief description of each command in your own words. You can expand this command reference throughout the course.

## Troubleshooting

**Table: Troubleshooting**

| Issue | What to check |
| --- | --- |
| Unable to access Azure | Confirm your assigned tenant, NWTC account, and MFA. Refer to Canvas. |
| PowerShell commands are not recognized | Confirm that Cloud Shell is using PowerShell rather than Bash. |
| Azure subscription command fails or returns no subscriptions | Verify your assigned account and tenant. Contact your instructor if access is missing. |
| Help examples are missing | Consult official Microsoft documentation. |
| GitHub changes are missing | Confirm that you committed the changes and are viewing the correct branch. |
| README link does not work | Verify the filename, directory, and capitalization. |
| Instructor cannot access documentation | Review GitHub repository access and Notion sharing permissions. |

## Completion Checklist

- [ ] Azure Cloud Shell is accessible and running PowerShell.
- [ ] I have executed and examined the introductory commands.
- [ ] I have practiced command discovery and Help.
- [ ] My GitHub repository and README are ready.
- [ ] `LM1/guided-practice.md` is complete and committed.
- [ ] My Notion LM1 pages are organized.
- [ ] My introductory notes, command references, and reflection are complete.
- [ ] My documentation contains no sensitive information.

Refer to Canvas for any required submission or instructor check-in. This practice prepares you for the LM1 operational lab; it does not replace that lab.

## Next Steps

Return to Canvas and proceed to the LM1 Lab: PowerShell Discovery and System Exploration.

**Remember:** GitHub shows what you did. Notion shows what you understand. PowerShell is where you put that understanding into practice.
