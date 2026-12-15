# LM6 Reading Practice: Objects, Properties, Methods, and More

[Return to LM6](README.md)

## Overview

Administrators use object properties to identify information that meets specific requirements. In this practice, investigate local file objects, evaluate numeric comparisons, construct filters, and verify your results before independently answering an administrative question.

**Estimated time:** 40–55 minutes, excluding textbook reading and Notion reflection.

## Learning Objectives

- Investigate object types, properties, and methods.
- Apply numeric and text comparisons to object properties.
- Construct and verify simple and compound filters.
- Store and reuse original and filtered objects.
- Independently investigate an administrative question.
- Evaluate AI-generated explanations using technical evidence.

## Before You Begin

- Complete LM6 guided practice and the operational lab.
- Read Chapter 8 of *Learn PowerShell in a Month of Lunches, Fourth Edition*.
- Open your student repository in VS Code on your assigned Windows development VM.
- Verify PowerShell 7 using `$PSVersionTable`.
- Review the reading assignment and AI expectations in Canvas.

Azure authentication is not required.

> [!IMPORTANT]
> Use read-only commands for all investigations. Do not delete, move, rename, or modify files to obtain particular results. Use an approved, non-sensitive directory containing several files, such as a folder in your student repository. Avoid system-wide or recursive searches. Do not publish sensitive filenames, paths, file contents, credentials, or account information.

## Activity 1: Investigate File Objects

Navigate to an appropriate directory containing files. Verify your location privately.

```powershell
Get-Location
Get-Command Get-ChildItem
Get-Help Get-ChildItem -Examples
$files = Get-ChildItem -File
$files | Get-Member
$files | Select-Object Name, Length, Extension
```

Identify the object type, three useful properties, and one available method. Explain the difference between a property and a method. Do not invoke the method; some methods modify files. Record one useful Help finding. If local Help is incomplete, consult official Microsoft Learn documentation.

**Checkpoint:** Explain what `Length` represents and why examining actual property values matters. If no files are returned, choose another approved directory before continuing.

## Activity 2: Investigate Numeric Comparisons

PowerShell supports numeric size constants such as `1KB` (1024 bytes). Predict each result before executing these expressions:

```powershell
1024 -gt 1KB
1024 -ge 1KB
512 -lt 1KB
1024 -le 1KB
```

Compare your predictions with actual results. Choose a meaningful numeric threshold based on the file lengths observed in Activity 1.

```powershell
$threshold = 1KB
$files | Where-Object Length -gt $threshold
$files | Where-Object Length -ge $threshold
```

Adjust the threshold to suit your data. Explain how the two operators differ, even if your actual file results are identical. Record your threshold, predictions, and representative results.

**Checkpoint:** Explain whether a file exactly equal to the threshold satisfies each condition.

## Activity 3: Combine Filtering and Property Selection

Predict and execute:

```powershell
$files |
    Where-Object Length -gt $threshold |
    Select-Object Name, Length, Extension
```

Independently construct a second pipeline using `-le` with the same threshold. Verify that the displayed lengths satisfy the respective conditions. Explain why filtering before selecting properties is useful, especially when the final report does not need the filtering property.

**Checkpoint:** Explain the difference between the objects returned by filtering and the properties retained by selection.

## Activity 4: Investigate Compound Conditions

Inspect the extensions in your original file collection. Choose an extension that actually exists, including its leading period. The following is an example; replace `.md` and the threshold as appropriate.

```powershell
$extension = '.md'
$files | Where-Object {
    $_.Length -gt $threshold -and
    $_.Extension -eq $extension
} | Select-Object Name, Length, Extension
```

Predict what would change if you used `-or` instead of `-and`. Construct and test that alternative. Explain what `$_` represents, which properties are evaluated, and how the two logical operators affect the results. Verify representative results against the conditions. Zero matches are acceptable when verified.

**Checkpoint:** Explain why an object can satisfy the OR condition without satisfying the AND condition.

## Activity 5: Store and Verify Filtered Results

```powershell
$largerFiles = $files | Where-Object Length -gt $threshold
$otherFiles = $files | Where-Object Length -le $threshold
@($files).Count
@($largerFiles).Count
@($otherFiles).Count
```

Compare the original count with the sum of the two filtered counts. Verify the actual property values and explain whether the groups account for the original collection. Reuse the original variable to investigate another threshold without retrieving the files again.

Investigate an intentionally empty result:

```powershell
$files | Where-Object Length -lt 0
```

Explain why no matching objects are expected. Distinguish an empty result from a failed retrieval. Stored objects should not be assumed to reflect later changes automatically.

**Checkpoint:** Explain how original data, property values, and counts help verify a filter.

## Activity 6: Independent Administrative Investigation

Choose a new, local, read-only administrative question that is not a repeat of the file-size, service, process, or Azure VM examples. Possible starting points include installed PowerShell modules or available filesystem drives.

1. State your administrative question.
2. Discover an appropriate retrieval command using Get-Command and Get-Help.
3. Retrieve and store the original objects in a descriptive variable.
4. Use Get-Member and property inspection to identify a useful condition and actual comparison values.
5. Predict the results and independently construct a filter with Where-Object.
6. Select at least two relevant properties and store or display the filtered report.
7. Verify matching values and counts; investigate any empty results.
8. Explain how the results answer your question and what limitations remain.

**Checkpoint:** Your evidence should demonstrate that your filter answers your stated question, even if there are no matching objects.

## Activity 7: AI Investigation and Verification

Use an AI tool to investigate the relationship between objects, properties, and filtering. Example prompt:

> Explain how PowerShell object properties support filtering with Where-Object. Compare numeric boundary operators and explain how AND and OR affect filtering results. Include safe, read-only examples and identify relevant official documentation.

Identify at least two technical claims. For each claim, record the claim, your initial understanding, verification method (PowerShell Help, official documentation, or safe local testing), evidence, and classification: Supported, Incomplete, Incorrect, or Not yet verified.

Explain whether the response helped clarify the reading and what you would still need to verify. Do not provide sensitive environment information to AI tools.

**Checkpoint:** Your conclusions must be supported by evidence, not merely by the AI response.

## Activity 8: Professional Documentation and Preservation

Create `LM6/reading-assignment-6.md` in your student repository. Use the following headings:

- Reading Completed
- Key Takeaways
- File Object Investigation
- Numeric Comparison Investigation
- Filtering and Property Selection
- Compound Conditions
- Stored Results and Verification
- Independent Administrative Investigation
- AI Investigation and Verification
- Connection to the Reading
- Sources

Record three key takeaways from Chapter 8. Include relevant commands in PowerShell code blocks, predictions, representative sanitized results, explanations, and verification evidence. Use no more than a few representative objects per example; counts may describe the entire collection. Explain how your investigations connect to the chapter and identify one remaining question. Cite resources and AI assistance. No additional script is required.

Review and preserve your work from the repository root:

```powershell
git status
git add LM6/reading-assignment-6.md
git diff --cached
git commit -m "Document LM6 filtering reading practice"
git push
```

Review staged changes before committing; ensure only intended, sanitized files are staged. Verify your document is available in GitHub and accessible to your instructor.

## Completion Checklist

- [ ] Chapter 8 completed and three key takeaways recorded.
- [ ] File object type, properties, and method investigated.
- [ ] Numeric comparison predictions and boundary results documented.
- [ ] Complementary filters and property selection verified.
- [ ] AND and OR conditions compared.
- [ ] Original and filtered counts compared and empty results investigated.
- [ ] Independent administrative question answered using a verified filter.
- [ ] At least two AI claims evaluated using evidence.
- [ ] Connection to the reading and remaining question documented.
- [ ] Technical documentation sanitized, committed, pushed, and verified.

## Next Steps

Return to Canvas for the GitHub submission and separate Notion reading reflection requirements. Follow each assignment's AI designation. If an access issue prevents completion, document it and contact your instructor; do not fabricate results. Follow the approved VM shutdown and deallocation procedure when finished.

## Key Takeaway

Object properties provide the information needed to evaluate conditions. A useful filter is based on observed values and verified results. In LM7, you will use conditions to make decisions and repeat tasks in scripts.

---

## Changelog

**Table: Document revision history**

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-13 | Rachel Gehrke | Initial Markdown release. Added local file object investigation, numeric boundary comparisons, compound conditions, complementary filters, count verification, independent investigation, and structured AI verification. |
