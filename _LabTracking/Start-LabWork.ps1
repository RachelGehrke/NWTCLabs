# Start-LabWork.ps1

###############################################
#            User Selections                  #
###############################################

### Get the activity type from the user ###

$activityTypes = @("CREATE", "TROUBLESHOOT", "REWRITE", "UPDATE", "TEST")

$ActivityType = Read-Host @"
Activity Type:
[1] CREATE
[2] TROUBLESHOOT
[3] REWRITE
[4] UPDATE
[5] TEST

Enter Activity Type:
"@

if (($ActivityType -as [int]) -lt 1 -or ($ActivityType -as [int]) -gt $activityTypes.count) {
    Write-Error "Invalid Selection."
    return
}

$ActivityType = $activityTypes[$ActivityType - 1]

### Get the lab class name from the user
$labclassnames = Get-childitem "$PSScriptRoot\.." -Directory -Exclude "_*"| sort-object Name

Write-Host "Available Class Names:"

for ($i = 0; $i -lt $labclassnames.count; $i++){
    Write-Host "[$($i + 1)] $($labclassnames[$i].Name)"
}

$menuoption = $i+2
Write-Host "[$($menuoption)] Unspecified Class Name"

$LabClass = Read-host "`nSelect a Lab Class Name"

if (($labclass -as [int]) -lt 1 -or ($labclass -as [int]) -gt $menuoption) {
    Write-Error "Invalid Selection."
    return
}

if (($labclass -as [int]) -eq $menuoption) {
    $labclassname = "Unspecified"
}
else {
    $labclassname = $labclassnames[$labclass - 1].Name
}

#$labclassname = $labclassnames[$labclass - 1].Name

### Get the Learning Module name from the user

if ($labclassname -eq "Unspecified") {
    $learningmodulename = "Unspecified"
}
else {
    $learningmodules = Get-childitem "$PSScriptRoot\..\$labclassname" -Directory | sort-object Name

    Write-Host "Available Learning Modules:"

    for ($i = 0; $i -lt $learningmodules.count; $i++){
        Write-Host "[$($i + 1)] $($learningmodules[$i].Name)"
    }

    $menuoption = $i+2
    Write-Host "[$($menuoption)] Unspecified Learning Module"

    $LearningModule = Read-host "`nSelect a Learning Module"

    if (($learningmodule -as [int]) -lt 1 -or ($learningmodule -as [int]) -gt $menuoption) {
        Write-Error "Invalid Selection."
        return
    }

    if (($learningmodule -as [int]) -eq $menuoption) {
        $learningmodulename = "Unspecified"
    }
    else {
        $learningmodulename = $learningmodules[$learningmodule - 1].Name
    }
}
<#$learningmodules = Get-childitem "$PSScriptRoot\..\$labclassname" -Directory | sort-object Name

Write-Host "Available Learning Modules:"

for ($i = 0; $i -lt $learningmodules.count; $i++){
    Write-Host "[$($i + 1)] $($learningmodules[$i].Name)"
}

$LearningModule = Read-host "`nSelect a Learning Module"

if (($learningmodule -as [int]) -lt 1 -or ($learningmodule -as [int]) -gt $learningmodules.count) {
    Write-Error "Invalid Selection."
    return
}

$learningmodulename = $learningmodules[$learningmodule - 1].Name
#>
### Get the lab name from the user
#$LabName = Read-Host "File Name"

if ($learningmodulename -eq "Unspecified") {
    $LabName = "Unspecified"
}
else {
    $LabNames = Get-childitem "$PSScriptRoot\..\$labclassname\$learningmodulename" -File | sort-object Name

    Write-Host "Available Lab Files:"

    for ($i = 0; $i -lt $LabNames.count; $i++){
        Write-Host "[$($i + 1)] $($LabNames[$i].Name)"
    }

    $menuoption = $i+2
    Write-Host "[$($menuoption)] Unspecified Lab File"

    $Lab = Read-host "`nSelect a Lab File"

    if (($Lab -as [int]) -lt 1 -or ($Lab -as [int]) -gt $menuoption) {
        Write-Error "Invalid Selection."
        return
    }

    if ($Lab -eq $menuoption) {
        $LabName = "Unspecified"
    } else {
        $LabName = $LabNames[$Lab - 1].Name
    }
}

<#$LabNames = Get-childitem "$PSScriptRoot\..\$labclassname\$learningmodulename" -File | sort-object Name

Write-Host "Available Lab Files:"

for ($i = 0; $i -lt $LabNames.count; $i++){
    Write-Host "[$($i + 1)] $($LabNames[$i].Name)"
}

$menuoption = $i++
Write-Host "[$($menuoption)] Unspecified Lab File"

$Lab = Read-host "`nSelect a Lab File"

if (($Lab -as [int]) -lt 1 -or ($Lab -as [int]) -gt $menuoption) {
    Write-Error "Invalid Selection."
    return
}

if ($Lab -eq $menuoption) {
    $LabName = "Unspecified"
} else {
    $LabName = $LabNames[$Lab - 1].Name
}



#$LabName = $LabNames[$Lab - 1].Name
#>

###############################################
#            JSON Data                        #
###############################################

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