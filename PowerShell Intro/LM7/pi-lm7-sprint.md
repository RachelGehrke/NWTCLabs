# LM7 Capstone Project Build Sprint: Azure VM Health Monitoring Solution

## Overview

**Evaluate → Decide → Repeat**

Build the first working version of your final capstone using the skills developed in LM1–LM7. Your solution will monitor Azure VM power states and report information that helps an administrator decide what to investigate. Power state alone does not establish application availability or overall health.

Estimated active technical work and documentation: 120–160 minutes, excluding Canvas worksheet, Notion reflection, and access issues.

## Scenario

You are a junior cloud administrator. Your manager currently reviews virtual machines manually in the Azure portal. Develop a reusable, read-only PowerShell report that retrieves VM information, summarizes inventory, processes individual VMs, and classifies observed power states. The report must distinguish observations from conclusions about health.

## Learning Objectives

- Discover and investigate commands and properties using PowerShell Help.
- Store and reuse Azure objects and report metadata.
- Apply pipelines, property selection, and filtering.
- Combine foreach loops and conditional branches.
- Verify controlled and live results.
- Maintain meaningful Git revisions and evaluate AI recommendations independently.

## Before You Begin

- Complete [LM7 guided practice](guided-practice.md).
- Review your LM5 inventory and LM6 status reports; preserve both original scripts.
- Open your personal course repository in VS Code on your approved Windows development VM.
- Verify PowerShell, Git, Az command availability, and your authorized Azure context. Follow Canvas environment instructions if authentication is required.
- Use only authorized read-only Azure operations. Never start, stop, restart, create, or modify resources to manufacture test results.
- Consult Canvas for assessment, submission, and AI requirements.

> [!IMPORTANT]
> Develop your own script. Use earlier work, Help, and guided practice as references. Do not publish credentials, subscription or tenant identifiers, or confidential output. Use sanitized representative evidence.

## Task 1: Create the Capstone Project Structure

**Goal:** Establish a project foundation.

Create these files in your personal repository:

```text
LM8/
├── vm-health-monitor.ps1
├── capstone-plan.md
└── capstone-notes.md
```

In `capstone-plan.md`, document the project goal, intended audience, problem being solved, scope and limitations, planned functionality, and testing approach. Explain why power state monitoring is useful without claiming that it establishes overall health.

In `capstone-notes.md`, create a heading for each of the nine sprint tasks and a Sources section. Add a relative link to your script: `[VM Health Monitor](vm-health-monitor.ps1)`.

Initialize the script with a purpose comment. Review, stage, commit, and push the project files using a descriptive message.

**Validation checkpoint:** All three files exist remotely and the plan describes a specific administrative problem. Complete worksheet Question 1 in Canvas.

## Task 2: Build the Reporting Foundation

**Goal:** Retrieve reliable VM information.

Investigate `Get-AzVM` and its Status parameter using Help. Verify your Azure context privately. Retrieve status-enabled VM objects and store them in a variable. Preserve the original collection for subsequent operations. Store the current date in a variable and display it with the heading `Azure VM Health Monitoring Report`.

Investigate the returned objects using `Get-Member` and inspect actual power state values. Use array collection syntax from earlier modules if needed for consistent counts. Distinguish a successful empty collection from a retrieval error; do not claim a successful report when retrieval failed.

Run the script, document the retrieval approach, observed properties and limitations, and preserve a tested revision in Git.

**Validation checkpoint:** The heading and date appear, and the collection contains actual status-enabled objects when authorized VMs are available. Complete worksheet Question 2.

## Task 3: Build the Inventory Section

**Goal:** Display relevant information and apply filtering.

Add a clearly labeled inventory section using the pipeline and `Select-Object` to display Name, ResourceGroupName, and PowerState. Investigate the available properties before selecting them.

Add a separate filtered view using `Where-Object` and a meaningful condition based on observed VM information (for example, an actual region or resource group). Store the filtered results separately and preserve the original collection. Display the filter criterion and matching count. Explain what the filter accomplishes and verify representative values and counts. An empty result is acceptable if verified.

Run, document, and commit the tested revision.

**Validation checkpoint:** Inventory and filtered results are clearly distinguished; the original collection remains available. Complete worksheet Question 3.

## Task 4: Add a Loop

**Goal:** Process individual virtual machines.

Add a `foreach` loop that processes the original VM collection one object at a time. Use a meaningful loop variable and display the name of each current VM. Do not accidentally access the entire collection inside the loop.

Predict the number of iterations, run the script, and compare the observed results with the original collection. Record your findings and commit the tested revision.

**Validation checkpoint:** Each retrieved VM is processed once by the loop. Complete worksheet Question 4.

## Task 5: Add Decision Logic

**Goal:** Evaluate the current VM's power state.

Inside your existing loop, add an `if` statement that checks whether the current VM is running. Use the actual state representation investigated in Task 2. Display the VM name and a meaningful running-state message when the condition is satisfied. Do not label a running VM as proven healthy.

Predict and test the behavior. Document the condition, expected result, actual result, and any limitations. Commit the tested revision.

**Validation checkpoint:** The condition evaluates the current VM rather than the entire collection. Complete worksheet Question 5.

## Task 6: Expand and Test Decision Logic

**Goal:** Handle alternative states and verify conditional behavior.

Extend the existing loop with `elseif` and `else` branches. Use a single mutually exclusive decision structure to classify running, stopped, deallocated, and missing or unrecognized power states. Display the VM name and an appropriate classification. Stopped or deallocated states may be intentional; report them as observations that warrant review if unexpected. Missing or unrecognized states require investigation.

### Controlled testing

Use a temporary local test block with the same decision logic as your report. Substitute sample state values without modifying any Azure resources. Test each of the following cases:

- Running (use the observed Azure representation).
- Stopped.
- Deallocated.
- An unrecognized state.
- Missing state (`$null`).

Record actual test inputs, predicted output, observed output, pass/fail status, and corrections in `capstone-notes.md`.

**Table: Test Table**

| Test input | Expected result | Actual result | Pass/Fail | Notes |
|---|---|---|---|---|
| Your test value | Your prediction | Your observation | Your evaluation | Evidence or correction |

Keep controlled test code separate from production retrieval; include the test block in your notes for reproducibility. Do not replace live VM data with sample values in the final script. If you change the decision logic, repeat relevant controlled tests.

### Live testing

Execute the actual report against authorized Azure information. Verify that each VM receives exactly one classification and that the displayed state agrees with retrieved information. Document which branches were observed live and which were tested only with controlled values. Commit the tested revision.

**Validation checkpoint:** All five controlled cases have documented outcomes, and live results are verified when access is available. Complete worksheet Question 6.

## Task 7: Improve the User Experience

**Goal:** Make the report understandable to another administrator.

Add meaningful section headings, comments explaining major script sections, readable messages, and a brief statement of the report's limitations. Make one independent readability improvement. Preserve the existing inventory, filtering, loop, and conditional behavior.

Run the script and repeat relevant checks. Document your changes and observations. Do not commit yet; review these changes in Task 8.

**Validation checkpoint:** Another administrator can distinguish inventory, filtered results, and individual classifications. Complete worksheet Question 7.

## Task 8: Version Control Checkpoint

**Goal:** Establish a verified working baseline.

From the repository root, review `git status` and `git diff`. Stage the intended script and documentation changes, review `git diff --staged`, and commit using a descriptive baseline message. Push and verify the files and history in GitHub. Use `git log --oneline -- LM8/vm-health-monitor.ps1` to inspect script history.

Your script history should show the initial project structure and the meaningful development milestones from Tasks 2–6 and 7–8 (normally at least seven script revisions). Do not create empty or artificial commits to reach a count. Document any legitimate differences in development history.

Record the baseline commit identifier, changes reviewed, and validation results in your notes. Preserve the baseline for LM8.

**Validation checkpoint:** The baseline is accessible remotely, tested, and traceable through meaningful revisions. Complete worksheet Question 8.

## Task 9: Evaluate an AI-Assisted Improvement

**Goal:** Improve the baseline responsibly.

Ask AI for one focused improvement to your existing report, without sharing sensitive data. For example, ask for a conceptual recommendation to improve readability or verification using concepts already studied. Do not ask AI to write the complete solution.

Document the tool, prompt, recommendation, initial evaluation, verification method, evidence, and decision. Classify the recommendation as Supported, Incomplete, Incorrect, or Not yet verified. Use Help, official documentation, and safe tests to investigate it.

Reject unsuitable recommendations and investigate an alternative if necessary. Independently implement one suitable verified improvement, test it, and confirm that previous functionality still works. Review, commit, and push the changes. Record the final sprint commit identifier in your notes (it may refer to the final script commit rather than the subsequent documentation commit).

Reserve expanded VM property reporting, colored messages, aggregate classification summaries, and final project documentation for LM8. Do not implement resource remediation.

**Validation checkpoint:** The improvement is independently verified, implemented, tested, and documented. Complete worksheet Question 9.

## Troubleshooting

**Table: Troubleshooting**

| Issue | Investigation |
|---|---|
| Azure command unavailable | Verify module and command availability; follow approved setup instructions. |
| Unexpected Azure results | Verify authorized context and permissions. |
| Missing power state | Verify status-enabled retrieval and actual object properties. |
| Empty filtered results | Verify source retrieval, property availability, criterion, and count. |
| Repeated names | Verify the loop accesses the current object. |
| Multiple classifications | Review conditional branch structure and order. |
| Controlled tests pass but live tests fail | Compare sample inputs with actual property values and types. |
| Git changes missing | Check repository location, status, staged changes, and remote history. |

If Azure access is blocked, document the issue, continue controlled local tests, and contact your instructor. Do not fabricate live results. Local testing does not replace required Azure validation.

## Sprint Completion Checklist

- [ ] Project plan and notes are complete for the sprint stage.
- [ ] Script retrieves actual status-enabled VM information and displays heading and date.
- [ ] Variables, object properties, pipeline, selection, and filtering are used meaningfully.
- [ ] Original and filtered collections are distinguishable.
- [ ] A foreach loop processes each VM and conditional branches classify its state.
- [ ] Controlled and live tests are documented separately.
- [ ] Report headings, comments, and limitations are clear.
- [ ] Meaningful Git revisions and a working baseline are preserved.
- [ ] One verified AI-assisted improvement is implemented and tested.
- [ ] Sources and representative sanitized evidence are documented.
- [ ] Root repository README is updated with LM7 learning and a link to the project notes.
- [ ] Files are pushed and instructor access is verified.
- [ ] Canvas worksheet and separate submission requirements are reviewed.
- [ ] Approved VM shutdown/deallocation procedure is followed when finished.

## Next Steps

Complete your Canvas worksheet and submission assignments, including the separate Notion Capstone Reflection. Review the LM8 readiness checkpoint. Keep your working sprint baseline and use it as the foundation for the final capstone; do not overwrite its history.

## Key Takeaway

Professional automation combines reliable retrieval, meaningful conditions, repeatable processing, verified results, and clear documentation. A working baseline is the beginning of a maintainable solution, not the end of development.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release; retained nine-task sprint, clarified power state scope, added explicit filtering, conditional branches, controlled testing, and verified development milestones. |
