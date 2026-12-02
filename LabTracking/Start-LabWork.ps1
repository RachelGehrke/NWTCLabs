# Start-LabWork.ps1

$LabName = Read-Host "Lab Name"

$ActivityType = Read-Host @"
Activity Type:
CREATE
TROUBLESHOOT
REWRITE
UPDATE
TEST

Enter Activity Type
"@

$Session = @{
    LabName      = $LabName
    ActivityType = $ActivityType.ToUpper()
    StartTime    = Get-Date
}

$Session |
    ConvertTo-Json |
    Set-Content "$PSScriptRoot\CurrentSession.json"

Write-Host ""
Write-Host "Started:"
Write-Host "Lab: $LabName"
Write-Host "Activity: $ActivityType"
Write-Host "Time: $(Get-Date)"