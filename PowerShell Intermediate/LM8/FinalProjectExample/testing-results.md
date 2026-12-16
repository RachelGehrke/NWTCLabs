# Windows Workstation Information Toolkit - Testing Results

> Classroom example: all actual results below are illustrative, not results from an executed test. Replace them with your own observations when testing your project.

## Test Environment

| Item | Example value |
|---|---|
| Computer | WORKSTATION01 |
| Operating system | Windows 11 Pro |
| PowerShell version | 5.1 |
| Configuration | Default workstation-config.json |
| Tester | Example student |

## Test Results

| ID | Test / procedure | Expected result | Example actual result | Status |
|---|---|---|---|---|
| T01 | Start toolkit with valid configuration | Menu displays Contoso IT | Menu displayed Contoso IT | Pass |
| T02 | Start with Reports directory absent | Directory is created | Reports directory created | Pass |
| T03 | Select option 1 | Valid JSON system report generated | JSON opened and contained expected system properties | Pass |
| T04 | Select option 2 with IncludeDisconnected false | CSV contains only Up adapters | All reported adapters had Up status | Pass |
| T05 | Set IncludeDisconnected true, restart, select 2 | All adapters returned by Get-NetAdapter included | CSV included a disconnected adapter | Pass |
| T06 | Select option 3 with MaximumResults 10 | TXT report contains at most 10 software entries | Report contained 10 entries | Pass |
| T07 | Set MaximumResults to 3, restart, select 3 | TXT report contains at most 3 software entries | Report contained 3 entries | Pass |
| T08 | Enter 9 at menu | Informative message and menu repeats | Invalid selection message displayed; menu repeated | Pass |
| T09 | Select 1 twice | Report replaced and remains valid JSON | One report file remained with refreshed timestamp | Pass |
| T10 | Select 0 | Toolkit exits | Returned to PowerShell prompt | Pass |
| T11 | Temporarily rename configuration file and start toolkit | Clear message and safe termination | File-not-found error appeared; script attempted to continue | Fail |

## Troubleshooting and Retesting

### T11 - Missing configuration file

- Problem: The toolkit attempted to continue after the configuration file could not be loaded.
- Investigation: Checked the configuration path and examined the Get-Content error.
- Cause: The script did not check that the configuration file existed before importing it.
- Proposed correction: Use Test-Path before importing configuration and terminate the script with an informative message if the file is missing.
- Retest: Not performed in this example. The test remains failed until a correction is implemented and verified.

## Test Summary

| Result | Count |
|---|---:|
| Passed | 10 |
| Failed | 1 |
| Total | 11 |

## Cleanup

Restore the original JSON configuration, including IncludeDisconnected false and MaximumResults 10. Restore the configuration filename after the missing-file test.

## Conclusion

In this illustrative test run, the toolkit met its core reporting and menu requirements. Missing-configuration handling remains a known issue requiring correction and retesting before wider use.
