# LM3 Lab: Developing and Maintaining PowerShell Scripts

## Overview

Apply the development workflow established in [LM3 guided practice](guided-practice.md). Create a new reusable script, test and revise it, preserve its history using Git, and verify technical information obtained from AI.

## Lab Scenario

You are a junior IT administrator preparing for future automation projects. Your supervisor needs a repeatable, read-only information collection script and evidence that it has been tested and maintained responsibly.

## Learning Objectives

- Create and execute a PowerShell script in VS Code.
- Apply cmdlet and variable skills to collect information.
- Use Git to maintain and synchronize script revisions.
- Verify AI-generated claims using PowerShell Help, official documentation, and safe testing.
- Document technical work and verification evidence.

## Before You Begin

- Complete the [LM3 guided practice](guided-practice.md).
- Start and connect to your assigned Windows VM using the course instructions in Canvas.
- Open your existing cloned student repository in VS Code and select PowerShell 7.
- Verify Git and Azure PowerShell access. Consult the restricted Canvas Lab Environment Configuration & Credentials page if needed.
- Create `LM3/lm3-lab.md` in your student repository, with a heading for each task. Your new script will be `LM3/lm3-lab.ps1`; retain `lm3-lecture.ps1` unchanged.

### AI Documentation and Attribution

Follow the AI Zone associated with the corresponding Canvas assignment.

Document required AI prompts, technical recommendations, independent verification, implementation decisions, and testing evidence.

Include appropriate AI citations according to the NWTC AI Usage Guide.

Refer to the AI Documentation and Citation resource in Canvas for additional guidance.

Do not include sensitive information in AI prompts, technical documentation, or shared AI conversation links.

> [!IMPORTANT]
> Use read-only information collection commands. Never publish passwords, tokens, account details, tenant or subscription IDs, sensitive paths or resource names. Review scripts and staged changes before pushing. Follow the AI designation in Canvas; AI investigation is not permission to outsource your script or reflection.

## Task 1: Prepare Your Workspace

### Objective

Verify that your existing development environment and repository are ready for new work.

### Instructions

1. Open a PowerShell terminal at the root of your cloned repository.
2. Verify your environment:

   ```powershell
   $PSVersionTable
   Get-Location
   git --version
   git status
   ```

3. If you have uncommitted work, review and preserve it appropriately before continuing. Do not discard changes to obtain a clean status.
4. When the working tree is clean, run `git pull`. If a conflict occurs, stop and consult your instructor rather than force pushing or resetting.
5. Verify that your LM3 guided practice script is present locally and on GitHub.

### Documentation

Record the PowerShell and Git versions, sanitized repository location, initial repository status, and pull result. Explain why checking status before pulling is useful.

### Validation Checkpoint

Your existing repository is open, synchronized, and ready for new work.

## Task 2: Develop an Information Collection Script

### Objective

Combine familiar commands and variables into a reusable script.

### Instructions

1. Create `LM3/lm3-lab.ps1` in VS Code.
2. Write a short comment explaining its purpose.
3. Create a variable containing a descriptive report title, another storing the output of `Get-Date`, and a third storing the output of a read-only cmdlet of your choice. Use `Get-Command` and `Get-Help` if needed. Choose a command that returns manageable, non-sensitive information, such as `Get-Culture`.
4. Display each variable in a logical order. Use your own variable names and commands; do not copy the guided practice script unchanged.
5. Predict what the script will display, save it, and execute it from the repository root:

   ```powershell
   .\LM3\lm3-lab.ps1
   ```

6. Compare your prediction with the observed output. Correct any issues and test again.

### Documentation

Record the script purpose, a relative Markdown link to `lm3-lab.ps1`, the selected cmdlet and why you chose it, prediction, sanitized representative output, and any corrections.

### Validation Checkpoint

The script runs successfully and displays the three stored values. You can explain every executable statement.

## Task 3: Maintain Script Versions

### Objective

Preserve a working version, then demonstrate a meaningful revision.

### Instructions

1. From the repository root, inspect and commit the working script:

   ```powershell
   git status
   git add LM3/lm3-lab.ps1
   git diff --cached
   git commit -m "Create information collection script"
   git push
   ```

2. Verify the script on GitHub.
3. Make a meaningful revision: add a fourth variable storing output from a different safe cmdlet and display it, or improve the report with an additional useful information item. Predict the effect of your change.
4. Save and run the revised script. Verify that both the original and new information appear as intended.
5. Inspect, stage, commit, and push the revision using the same workflow, with a message describing your actual change.
6. Inspect the history:

   ```powershell
   git log -2 --oneline -- LM3/lm3-lab.ps1
   ```

7. Verify both script revisions in GitHub's file history.

### Documentation

Record the revision, prediction, observed results, Git commands, two commit messages and abbreviated commit IDs. Explain what the history demonstrates.

### Validation Checkpoint

GitHub contains two distinct working versions of the lab script.

## Task 4: Maintain Repository Documentation and Synchronize

### Objective

Maintain the repository as a useful technical resource and demonstrate remote synchronization.

### Instructions

1. Check `git status`. Review and preserve any outstanding changes before continuing.
2. In the GitHub browser interface, update the root `README.md` with a brief summary of your LM2 and LM3 learning. Preserve existing content and commit the update to your normal working branch.
3. In VS Code, from the repository root, run:

   ```powershell
   git pull
   git status
   ```

4. Open the local README and verify that the remote update appears. If Git reports a conflict or divergent branches, stop and seek assistance; do not force push or discard work.

### Documentation

Record what you updated, the pull result, and how you verified the local and remote versions match. Explain the difference between saving, committing, pushing, and pulling.

### Validation Checkpoint

Your README update is visible locally and on GitHub.

**Canvas checkpoint:** Answer Question 1 in the LM3 Lab Instructions worksheet.

## Task 5: Investigate and Verify AI-Generated Information

### Objective

Evaluate technical claims rather than accepting an AI explanation at face value.

### Instructions

1. Ask an approved AI tool: `Explain what the PowerShell cmdlet Get-AzSubscription does, what information it returns, and how it differs from Get-AzContext. Include official documentation sources.` Do not provide real account or environment details.
2. Identify at least two distinct technical claims from the response. Include one about the difference between available subscriptions and the active context.
3. Investigate using PowerShell Help:

   ```powershell
   Get-Help Get-AzSubscription
   Get-Help Get-AzContext
   ```

4. Independently locate the official Microsoft Learn cmdlet documentation for both commands. Check any AI-provided links rather than assuming they are valid.
5. Authenticate using the approved course procedure from guided practice and verify that your context matches the assigned environment. If it does not, stop and follow the course instructions before continuing.
6. Safely test the commands in your terminal:

   ```powershell
   $subscriptions = Get-AzSubscription
   $context = Get-AzContext
   $subscriptions
   $context
   ```

   Inspect the results privately. The subscription list may include more than the assigned subscription; do not access or modify resources outside your assignment. Do not copy raw output into GitHub or AI tools.
7. Compare each claim with the documentation and observed behavior. Classify it as supported, incomplete, incorrect, or not yet verified. Explain your reasoning. An accurate AI response is an acceptable result; do not invent an error.

### Documentation

Record the AI tool, prompt, relevant claims (brief excerpts or summaries), Help findings, official documentation links, sanitized test observations, and your own evaluation of each claim. Distinguish AI statements from your conclusions. Explain why checking the active context matters.

### Validation Checkpoint

Each claim has an evidence-based evaluation, and you can explain the difference between the subscription list and active context.

**Canvas checkpoint:** Answer Question 2 in the LM3 Lab Instructions worksheet.

## Task 6: Finalize Technical Documentation

### Objective

Preserve a complete and reproducible record of your work.

### Instructions

1. Review `LM3/lm3-lab.md`. Include all task headings, commands, representative sanitized results, explanations, and verification sources.
2. Use fenced code blocks and distinguish commands from output. Verify the relative script link works.
3. From the repository root:

   ```powershell
   git status
   git add LM3/lm3-lab.md
   git diff --cached
   git commit -m "Document LM3 operational lab"
   git push
   git status
   ```

4. Open GitHub and verify the final script, documentation, README, and commit history. If the repository is private, verify instructor access.

### Validation Checkpoint

All required technical evidence is available in GitHub and no intended changes remain uncommitted.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Suggested action |
|---|---|
| Script not found | Verify `Get-Location`, filename, and relative path. |
| Script execution blocked | Inspect execution policy and consult your instructor; do not bypass institutional controls. |
| Git reports no repository | Open the cloned repository root. |
| Git authentication fails | Use the approved browser or credential manager flow. |
| Push rejected or pull conflicts | Inspect status and seek assistance; do not force push or reset. |
| No changes to commit | Verify the file was saved and inspect status and staged changes. |
| Azure cmdlet missing | Follow the guided practice Az.Accounts setup instructions. |
| Azure context incorrect | Follow assigned tenant and subscription instructions before continuing. |
| AI claim cannot be verified | Record the limitation and consult authoritative documentation. |

## Completion Checklist

- [ ] Existing development workspace and repository verified.
- [ ] New script created and successfully tested.
- [ ] Two meaningful script revisions committed and pushed.
- [ ] Root README updated and remote change retrieved locally.
- [ ] AI claims evaluated with Help, official documentation, and safe testing.
- [ ] Technical documentation committed and verified in GitHub.
- [ ] Both Canvas worksheet checkpoints completed.

## Next Steps

Return to Canvas for the worksheet, GitHub submission, and Notion reflection requirements. Record useful Git commands in your knowledge base for future reference. When finished, save and push your work and follow the course-approved VM shutdown and deallocation procedure. Verify the VM is Stopped (deallocated); do not delete resources unless instructed.

## Key Takeaway

Professional scripting is an iterative process: build, run, verify, and commit. Version control preserves your progress, while independent verification ensures that technical decisions are based on evidence rather than assumptions.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-11 | Rachel Gehrke | Initial Markdown release. Moved environment setup to guided practice, added independent script development and revision history, retained repository synchronization and README maintenance, expanded AI verification, and standardized technical documentation and checkpoints. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Aligned AI documentation and citation expectations with the NWTC AI Usage Guide. |
