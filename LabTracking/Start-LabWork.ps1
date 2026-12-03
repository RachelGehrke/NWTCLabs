# Start-LabWork.ps1

$LabName = Read-Host "File Name"

$ActivityType = Read-Host @"
Activity Type:
CREATE
TROUBLESHOOT
REWRITE
UPDATE
TEST

Enter Activity Type
"@

$labclassnames = Get-childitem "$PSScriptRoot\.." -Directory -Exclude "LabTracking"| sort-object Name

Write-Host "Available Class Names:"

for ($i = 0; $i -lt $labclassnames.count; $i++){
    Write-Host "[$($i + 1)] $($labclassnames[$i].Name)"
}

$LabClass = Read-host "`nSelect a Lab Class Name"

if (($labclass -as [int]) -lt 1 -or ($labclass -as [int]) -gt $labclassnames.count) {
    Write-Error "Invalid Selection."
    return
}

$labclassname = $labclassnames[$labclass - 1].Name

Write-host "Selected lab class name: $labclassname"

$starttime = get-date -Format "yyyy-MM-dd HH:mm:ss"

$Session = @{
    ClassName    = $labclassname
    LabName      = $LabName
    ActivityType = $ActivityType.ToUpper()
    StartTime    = $starttime
}

$Session |
    ConvertTo-Json |
    Set-Content "$PSScriptRoot\CurrentSession.json"

Write-Host ""
Write-Host "Started:"
Write-Host "Class: $labclassname"
Write-Host "File: $LabName"
Write-Host "Activity: $ActivityType"
Write-Host "Time: $(Get-Date)"