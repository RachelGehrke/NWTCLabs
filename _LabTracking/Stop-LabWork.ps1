# Stop-LabWork.ps1

###############################################
#            JSON Data                        #
###############################################
$SessionFile = "$psscriptroot\CurrentSession.json"

$sessionfile

if (-not (Test-Path $SessionFile))
{
    Write-Host "No active session found."
    return
}

$Session = Get-Content $SessionFile | ConvertFrom-Json

###############################################
#            Update Files                     #
###############################################

$EndTime = Get-Date
$StartTime = [datetime]$Session.StartTime

$Elapsed = New-TimeSpan `
    -Start $StartTime `
    -End $EndTime

$Hours = [math]::Round($Elapsed.TotalHours,2)

$Notes = Read-Host "Notes (optional)"

$CsvFile = "$PSScriptRoot\LabTime.csv"

if (-not (Test-Path $CsvFile))
{
    "Date,Class,FileName,ActivityType,StartTime,EndTime,Hours,Notes" |
        Out-File $CsvFile
}

"$($StartTime.ToString('yyyy-MM-dd'))," +
"$($Session.ClassName)," +
"$($Session.LabName)," +
"$($Session.ActivityType)," +
"$($StartTime)," +
"$($EndTime)," +
"$Hours," +
"""$Notes""" |
    Add-Content $CsvFile

$ChangeLog = "$PSScriptRoot\ChangeLog.md"

@"
### $($StartTime.ToString('yyyy-MM-dd'))

#### $($Session.ClassName)
#### $($Session.LabName)

Activity: $($Session.ActivityType)
Start: $StartTime
End: $EndTime
Time Spent: $Hours hours
Notes:
- $Notes

"@ | Add-Content $ChangeLog

Remove-Item $SessionFile -Force

Write-Host ""
Write-Host "Session Logged"
Write-Host "Class: $($Session.ClassName)"
Write-Host "File: $($Session.LabName)"
Write-Host "Activity: $($Session.ActivityType)"
Write-Host "Hours: $Hours"

$README = "$PSScriptRoot\..\README.md"

@"

[$ActivityType] $($Session.ClassName) - $($Session.LabName) - $($StartTime.ToString('yyyy-MM-dd'))
"@ | Add-Content $README
