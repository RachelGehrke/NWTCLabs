<#
.SYNOPSIS
    Generates Windows workstation information reports.

.DESCRIPTION
    Provides a menu-driven interface for collecting
    system information, network adapter information,
    and installed software information.

    Configuration settings are imported from an
    external JSON file.

.EXAMPLE
    .\WorkstationToolkit.ps1
#>

function Show-ToolkitMenu {

    param (
        [string]$Organization
    )

    Write-Host ""
    Write-Host "======================================="
    Write-Host "   WORKSTATION INFORMATION TOOLKIT"
    Write-Host "======================================="
    Write-Host "Organization: $Organization"
    Write-Host "Computer: $env:COMPUTERNAME"
    Write-Host ""

    Write-Host "[1] Generate System Information Report"
    Write-Host "[2] Generate Network Adapter Report"
    Write-Host "[3] Generate Installed Software Report"
    Write-Host "[0] Exit Toolkit"
    Write-Host ""
}

function Get-SystemReport {

    param (
        [string]$ReportPath
    )

    $computer = Get-CimInstance Win32_ComputerSystem
    $os = Get-CimInstance Win32_OperatingSystem

    $report = [PSCustomObject]@{
        ComputerName = $env:COMPUTERNAME
        Manufacturer = $computer.Manufacturer
        Model        = $computer.Model
        OperatingSystem = $os.Caption
        MemoryGB = [math]::Round(
            $computer.TotalPhysicalMemory / 1GB, 2
        )
        ReportDate = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }

    $report | ConvertTo-Json |
        Set-Content (Join-Path $ReportPath "system-info.json")

    $report

    Write-Host "System information report generated."
}

function Get-NetworkReport {

    param (
        [string]$ReportPath,
        [bool]$IncludeDisconnected
    )

    $adapters = Get-NetAdapter

    if (-not $IncludeDisconnected) {
        $adapters = $adapters |
            Where-Object { $_.Status -eq "Up" }
    }

    $report = $adapters |
        Select-Object Name, Status, LinkSpeed, MacAddress

    $report | Export-Csv `
        -Path (Join-Path $ReportPath "network-adapters.csv") `
        -NoTypeInformation

    $report | Format-Table

    Write-Host "Network adapter report generated."
}

function Get-SoftwareReport {

    param (
        [string]$ReportPath,
        [int]$MaximumResults
    )

    $software = Get-ItemProperty `
        "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" `
        -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName } |
        Sort-Object DisplayName |
        Select-Object -First $MaximumResults `
            -Property DisplayName, DisplayVersion

    $filePath = Join-Path $ReportPath "installed-software.txt"

    "INSTALLED SOFTWARE REPORT" | Set-Content $filePath
    "Computer: $env:COMPUTERNAME" | Add-Content $filePath
    "Date: $(Get-Date)" | Add-Content $filePath

    $software | Format-Table |
        Out-String |
        Add-Content $filePath

    $software | Format-Table

    Write-Host "Installed software report generated."
}

# Import configuration file
$configPath = "$PSScriptRoot\workstation-config.json"

$config = Get-Content $configPath -Raw |
    ConvertFrom-Json

# Determine report directory
$reportPath = "$PSScriptRoot\$($config.ReportDirectory)"

# Create report directory if it does not exist
if (-not (Test-Path $reportPath)) {
    New-Item -Path $reportPath -ItemType Directory |
        Out-Null
}

$Selection = 1

while ($Selection -ne 0) {

    Show-ToolkitMenu -Organization $config.Organization

    $selection = Read-Host "Enter your selection"

    if ($selection -eq "1") {
        Get-SystemReport -ReportPath $reportPath
    } elseif ($selection -eq "2") {
        Get-NetworkReport `
            -ReportPath $reportPath `
            -IncludeDisconnected $config.NetworkSettings.IncludeDisconnected
    } elseif ($selection -eq "3") {
        Get-SoftwareReport `
            -ReportPath $reportPath `
            -MaximumResults $config.SoftwareSettings.MaximumResults
    } elseif ($selection -eq "0") {
        Write-Host "Exiting toolkit... Have a nice day!" -ForegroundColor Green
    }

}