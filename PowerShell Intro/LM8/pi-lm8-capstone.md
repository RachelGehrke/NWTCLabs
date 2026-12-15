# LM8 Final Capstone: Azure VM Health Monitoring Solution

[Return to LM8](README.md) | [Review the LM7 Capstone Sprint](../LM7/pi-lm7-sprint.md)

## Overview

**Integrate → Validate → Deliver**

Extend the working Azure VM monitoring solution you developed during LM7. Independently investigate new requirements, implement improvements, verify existing and new functionality, and deliver a documented solution another administrator could maintain.

This is an independent project work period, not a new lecture or guided practice. Use your previous scripts, knowledge base, PowerShell Help, and official technical documentation as references. Consult Canvas for assessment, submission, and AI usage requirements.

## Administrative Scenario

You are a junior cloud administrator. Your manager currently gathers virtual machine information manually through the Azure portal, a slow, repetitive process that is difficult to scale. Your task is to deliver a reusable PowerShell monitoring report that presents relevant information and helps administrators identify systems requiring further investigation.

> [!IMPORTANT]
> The project retains the name Azure VM Health Monitoring Solution, but its scope is power state and administrative metadata. Running does not establish system health, and stopped or deallocated does not establish failure. Your solution must not modify Azure resources.

## Technical Objectives

- Investigate commands and properties independently using PowerShell Help and technical documentation.
- Retrieve authorized Azure VM information and reuse it through variables.
- Integrate objects, pipelines, property selection, filtering, loops, and conditional logic.
- Expand report information, presentation, and classification summaries.
- Perform controlled, live, and regression testing.
- Maintain meaningful Git revisions and professional project documentation.
- Independently evaluate and verify AI-assisted improvements.

## Before You Begin

- Complete the LM7 sprint and review its readiness checkpoint.
- Verify your Windows development environment, VS Code, PowerShell, Git, GitHub, and Azure access.
- Review your LM5 inventory and LM6 status reports as needed.
- Verify the authorized Azure context and command availability.
- Review your LM7 baseline and final sprint script commit identifiers.
- Review the complete capstone requirements and applicable Canvas AI designation before development.

Do not start an unrelated project or discard your sprint history. If access is blocked, document the issue, continue safe local investigations, and contact your instructor. Never fabricate live results.

## Required Project Structure

Continue working in the LM8 directory of your personal course repository:

```text
LM8/
├── vm-health-monitor.ps1
├── capstone-plan.md
├── capstone-notes.md
├── README.md
└── ai-usage.md
```

The first three files already exist from LM7. Extend them; create the final two files during LM8. The project README is distinct from your main course repository README and the instructor's module README.

## Final Script Requirements

**Table: Requirements**

| ID | Requirement | Acceptance evidence |
|---|---|---|
| R1 | Report heading and date | Exact heading `Azure VM Health Monitoring Report` and current date at execution. |
| R2 | Azure retrieval | Retrieve actual authorized VM information including power state; distinguish retrieval failure from an empty result. |
| R3 | Variables | Store and reuse original VM information, filtered results, and summary values meaningfully. |
| R4 | Property selection | Use `Select-Object` in a pipeline to display Name, Location, PowerState and other relevant information. |
| R5 | Filtering | Use `Where-Object` with a meaningful criterion based on actual data; display criterion and matching count; preserve original collection. |
| R6 | Loop | Use `foreach` to process every VM in the original collection individually. |
| R7 | Logic | Use `if`, `elseif`, and `else` to classify running, stopped, deallocated, and missing or unrecognized power states. |
| R8 | Object investigation | Use `Get-Member` to investigate and report resource group, creation time, and provisioning state. |
| R9 | AI-assisted improvements | Investigate, verify, independently implement, and test colored classification messages and an accurate monitoring summary. |

Formatting is your choice except for the required report heading. Preserve working LM7 functionality throughout development.

## Phase 1: Review and Validate the Existing Solution

**Goal:** Establish a known working starting point.

1. Review your existing project plan, notes, script, and Git history. Identify the final LM7 script commit.
2. Verify local and remote repository status. Preserve any intended changes; do not reset or rewrite your history.
3. Execute the sprint script against authorized Azure information. Confirm report metadata, inventory, filtering, individual classifications, and monitoring limitations.
4. Review the five LM7 controlled tests and repeat relevant checks to establish your baseline.
5. Compare the current solution against R1–R9 and identify remaining work. Update your project plan with your intended improvements and testing approach.

Document baseline commit, observed results, remaining requirements, and any issues in a new LM8 section of `capstone-notes.md`. Preserve LM7 evidence.

**Validation checkpoint:** A traceable starting version and development plan are established. Any baseline issues are identified and investigated before extending the solution.

## Phase 2: Expand Administrative Information

**Goal:** Provide useful VM metadata beyond the existing inventory.

Use `Get-Help` and `Get-Member` to investigate the actual objects returned by Azure PowerShell. Determine which properties provide:

- VM name, location, and power state.
- Resource group name.
- Creation time.
- Provisioning state.

Investigate status-enabled retrieval and ordinary VM retrieval if the required properties are not all exposed by the same object. If combining information from separate retrievals, match the correct VM using a reliable identifier rather than assuming names are unique. Do not publish resource identifiers in documentation.

Expand your report to display the required information. If creation time or provisioning state is unavailable, investigate the reason, document the retrieval attempts and evidence, and display a clear unavailable value rather than inventing information. Provisioning state is not the same as power state or application health.

Retain meaningful property selection and filtering. Verify representative property values against actual retrieved objects. Use an actual location or resource group for your filtering criterion; do not assume that `centralus` exists in your environment.

Document commands investigated, property names, observations, implementation decisions, and representative sanitized results. Test, review, and commit the meaningful revision.

**Validation checkpoint:** Expanded metadata is displayed accurately or explicitly identified as unavailable after documented investigation. Existing inventory and filtering still work.

### PowerShell Help Investigation Evidence

Document at least one meaningful investigation using Get-Help.

Include:

- The command or parameter you investigated.
- The PowerShell Help command you executed.
- The relevant information you discovered.
- How that information influenced a technical decision within your solution.

If local Help information is incomplete, consult the corresponding official Microsoft documentation and identify that source.

Your documentation should demonstrate how you used PowerShell Help to support independent technical learning and decision-making.

## Phase 3: Improve Report Presentation

**Goal:** Communicate monitoring information clearly to another administrator.

Preserve the exact heading `Azure VM Health Monitoring Report` and display the current date. Organize the report into understandable sections for inventory, filtered results, individual classifications, and the summary to be added in Phase 4.

Investigate an AI-assisted approach to color-coded messages. Use green for running and yellow for stopped or deallocated; choose a distinguishable presentation for missing or unrecognized states. Always include readable text labels so color is not the only means of communicating a classification.

Use messages that communicate operational context without asserting unsupported health conclusions. For example:

```text
VM-01 — Running
VM-02 — Stopped: Review if unexpected
VM-03 — Deallocated: Review if unexpected
VM-04 — Unknown: Further investigation required
```

These are illustrative labels, not required exact output. Include a statement explaining the monitoring scope and limitations. Investigate appropriate PowerShell output commands and their behavior; verify that your chosen presentation works in your development environment.

Record your AI investigation in `ai-usage.md` using the documentation requirements below. Independently verify and implement a suitable approach. Test the revised presentation and confirm that classifications and inventory remain correct. Review and commit your changes.

**Validation checkpoint:** The report is readable, color-coded, text-labeled, and accurately describes power states without claiming overall health.

## Phase 4: Develop the Monitoring Summary

**Goal:** Provide an accurate aggregate view of the evaluated VM collection.

Investigate an AI-assisted approach to summarizing classification counts. Independently design and implement the summary using concepts developed throughout this course.

Your summary must include:

- Total number of VMs evaluated.
- Number classified as running.
- Number classified as stopped.
- Number classified as deallocated.
- Number classified as missing or unrecognized.

Each VM must contribute to exactly one classification. The sum of classification counts must equal the total evaluated count. The summary describes the original collection, not only the filtered subset; label the filtered count separately.

Investigate how to initialize and update your summary values so that repeated script executions produce correct results. A successfully retrieved empty collection should produce a clear no-VM message and zero counts. A failed retrieval must not be represented as a successful zero-VM report.

Illustrative output (sample values only):

```text
MONITORING SUMMARY
Total VMs evaluated:     4
Running:                 1
Stopped:                 1
Deallocated:             1
Missing or unrecognized: 1
```

Document your AI investigation, independent verification, implementation, and testing. Verify counts against individual classifications and the original collection. Test, review, and commit the revision.

**Validation checkpoint:** All counts are accurate, mutually exclusive, and reconciled to the total evaluated count.

## Phase 5: Perform Final Testing and Verification

**Goal:** Demonstrate that the completed solution is reliable within its documented scope.

### Controlled testing

Repeat the LM7 five-state tests using actual values appropriate to your classification logic. Extend the tests to verify the summary. Keep controlled test code separate from production retrieval and include it in your notes so another administrator can reproduce your tests.

**Table: Testing Table**

| Test case | Expected behavior |
|---|---|
| Running state | Running classification; running count increases once. |
| Stopped state | Stopped classification; stopped count increases once. |
| Deallocated state | Deallocated classification; deallocated count increases once. |
| Unrecognized state | Unknown classification; unknown count increases once. |
| Missing state | Unknown classification; unknown count increases once. |
| Mixed collection | Each object is classified once; totals reconcile. |
| Single-object collection | Exactly one classification and total of one. |
| Empty collection | Clear no-VM message and zero counts. |
| Missing optional metadata | Clear unavailable indication without misleading values. |
| Filter with no matches | Zero matching results, original collection preserved. |

Use temporary sample objects or values as appropriate. Do not change actual Azure resources to produce test cases. Test the same classification and counting logic used in your production script; do not substitute sample data into the final monitoring script.

### Live testing

Execute the final script against actual authorized Azure data. Verify:

- Current heading and date.
- Successful retrieval and appropriate handling of retrieval errors.
- Representative inventory and expanded property values.
- Filter criterion and matching count.
- One classification per retrieved VM.
- Correct labels and color presentation.
- Summary counts and reconciliation to the original collection.
- Monitoring scope and limitations.
- Read-only behavior.

Identify which conditions were observed live and which were tested only through controlled inputs. Do not deliberately disrupt Azure access or modify resources to simulate a failure; inspect the error-handling approach and use safe controlled checks where feasible.

### Regression testing

Compare final behavior against the LM7 baseline. Repeat relevant tests after changes, including fixes discovered during final testing. Document any remaining limitations honestly.

### Testing documentation

Add a final testing section to `capstone-notes.md`:

**Table: Testing Table**

| Test ID | Requirement | Test type | Input or setup | Expected result | Actual result | Pass/Fail/Blocked | Notes or correction |
|---|---|---|---|---|---|---|---|
| T01 | R7/R9 | Controlled | Your actual test input | Your prediction | Your observation | Your evaluation | Evidence or correction |

Record actual results, not the illustrative expectations above. For blocked tests, identify the reason and contact your instructor when necessary. Include representative sanitized output and relevant test code. Record corrections and retest results. Review and commit meaningful fixes.

**Validation checkpoint:** R1–R9 have documented acceptance evidence; controlled and live results are distinguished; summary totals reconcile; unresolved issues are disclosed.

## Phase 6: Finalize Professional Documentation

**Goal:** Deliver documentation that supports reproducibility and maintenance.

### Update `capstone-plan.md`

Preserve the existing plan and update the project goal, audience, problem, scope and limitations, planned functionality, and testing approach to reflect the final solution. Identify significant changes from the original plan and explain why they were made.

### Update `capstone-notes.md`

Preserve all nine LM7 task sections. Add an LM8 development section with headings for Phases 1–7, final testing, and sources. Document meaningful decisions, investigations, representative results, troubleshooting, and Git milestones. Include relative links to the script, project plan, project README, and AI documentation. Update Phase 7 after delivery checks.

### Create `README.md`

Use the following project-specific structure. Write content that describes your actual solution.

```markdown
# Azure VM Health Monitoring Solution

## Project Overview
Describe the problem, audience, and purpose.

## Features
Describe implemented functionality.

## Prerequisites
Describe required tools, modules, and authorized access.

## Running the Solution
Explain how another authorized administrator can execute the script.

## Report Output and Interpretation
Explain inventory, filtering, classifications, and summary counts.

## Scope and Limitations
Explain what the solution can and cannot establish.

## Commands Used
Explain important PowerShell commands and their role in the solution.

## Testing and Verification
Summarize testing and link to detailed development notes.

## Lessons Learned
Describe technical learning and potential improvements.

## Project Files
Link to the script, plan, notes, and AI documentation.
```

The original project sections (Project Overview, Features, Commands Used, Lessons Learned) remain required. The additional sections support another administrator in understanding and running your solution. Do not include credentials or environment-specific secrets.

### Create `ai-usage.md`

Consolidate relevant LM7 AI investigation evidence through a summary and link to your existing notes. Document your LM8 color presentation and summary investigations separately. A single conversation may address both improvements if each recommendation and verification is clearly distinguished.

Use the following structure for each investigation:

```markdown
## Investigation: [Topic]

### AI Tool and Prompt Used
Record the tool and actual prompt.

### AI Response Summary
Summarize the recommendation accurately.

### Initial Evaluation
Identify assumptions, concerns, and expected behavior.

### What I Verified
Document Help, official documentation, independent tests, and evidence.

### Evaluation and Implementation Decision
Classify the recommendation as Supported, Incomplete, Incorrect, or Not yet verified.
Explain whether you accepted, modified, or rejected it.

### How It Helped
Explain your independent implementation and resulting improvement.

### Testing Results
Document or link to relevant verification and regression tests.
```

Follow the verification workflow: **Ask → Examine → Verify → Test → Evaluate → Document**. Reject unsuitable recommendations and investigate alternatives as necessary. Never share sensitive Azure information with AI tools. Consult Canvas for permitted assistance.

### Update the main course README

Add a brief LM8 entry describing your completed project and link to `LM8/README.md`. Preserve previous module entries.

### Knowledge base

Maintain your LM8 Notes and Commands pages as useful personal technical references. Complete the final Capstone Reflection according to the separate Canvas assignment. Do not duplicate the full GitHub testing documentation in Notion.

**Validation checkpoint:** All five project files contain meaningful current information, relative links work, and the documentation supports another administrator in understanding the solution.

## Phase 7: Deliver the Completed Solution

**Goal:** Establish a verified final project version.

1. Review the final script against R1–R9 and your documented acceptance tests.
2. Review working and staged changes using `git status`, `git diff`, and `git diff --staged` as appropriate.
3. Preserve meaningful tested revisions for the expanded metadata, presentation, summary, and any necessary fixes. Do not create artificial commits to meet a count.
4. Inspect script history from the repository root using `git log --oneline -- LM8/vm-health-monitor.ps1`.
5. Record the final script commit identifier in your development notes, along with delivery verification and remaining limitations. Commit the final documentation.
6. Push your intended changes and verify the current files, relative links, and revision history in GitHub.
7. Confirm instructor access. Review the separate Canvas submission instructions and complete the final Notion reflection.

**Validation checkpoint:** The final solution is accessible, traceable to LM7, tested, documented, and ready for submission.

## Troubleshooting Reference

**Table: Troubleshooting**

| Issue | Suggested investigation |
|---|---|
| Azure retrieval fails | Verify command availability, authentication, authorized context, and permissions. |
| Creation time or provisioning state missing | Inspect actual object properties and investigate supported retrieval options. |
| Incorrect metadata associated with a VM | Verify object identity and any matching criteria. |
| Incorrect classification | Inspect actual power state values and conditional branch order. |
| Counts do not reconcile | Review initialization, collection size, loop iterations, and mutually exclusive branches. |
| Counts accumulate across runs | Verify initialization before processing. |
| Filter returns no matches | Verify criterion, actual property values, and original collection. |
| Colors do not display | Investigate output command behavior and terminal support; preserve text labels. |
| Controlled tests pass but live tests fail | Compare test inputs with actual object properties and types. |
| Remote files are outdated | Verify repository location, commits, push results, and remote history. |

## Final Completion Checklist

- [ ] Existing LM7 history and baseline are preserved.
- [ ] All nine script requirements are addressed.
- [ ] Expanded metadata is verified or documented as unavailable.
- [ ] Report heading, date, inventory, filtering, and classifications are accurate.
- [ ] Color-coded messages include meaningful text labels.
- [ ] Summary counts reconcile to the original collection.
- [ ] Controlled, live, and regression testing evidence is documented.
- [ ] Retrieval failure is distinguished from a successful empty result.
- [ ] The monitoring script remains read-only.
- [ ] AI-assisted improvements are independently verified and tested.
- [ ] All five required project files are complete.
- [ ] Main course README links to the final project README.
- [ ] Meaningful development history and final script commit are documented.
- [ ] Sensitive information is excluded from published files and evidence.
- [ ] Final changes are pushed and instructor access is verified.
- [ ] Canvas submission requirements and final Notion reflection are complete.
- [ ] Approved VM shutdown/deallocation procedures are followed separately when finished.

## Key Takeaway

Professional automation requires more than writing a working script. It requires a meaningful administrative purpose, accurate information, appropriate decisions, reliable testing, clear documentation, and a maintainable development process.

**Integrate → Validate → Deliver**

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release; retained original nine functional requirements and five project files, integrated LM7 baseline, clarified monitoring scope, and added phased development, summary reconciliation, final testing, and professional delivery requirements. |
| 1.1 | 2026-12-14 | Rachel Gehrke | Added PowerShell Help phase to Phase 2 |
