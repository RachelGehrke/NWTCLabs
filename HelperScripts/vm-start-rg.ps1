# Get all resource groups
$resourceGroups = Get-AzResourceGroup | Sort-Object ResourceGroupName

if ($resourceGroups.Count -eq 0) {
    Write-Host "No resource groups found." -ForegroundColor Red
    return
}

# Display selection menu
Write-Host ""
Write-Host "Select a Resource Group:" -ForegroundColor Cyan

for ($i = 0; $i -lt $resourceGroups.Count; $i++) {
    Write-Host "[$($i + 1)] $($resourceGroups[$i].ResourceGroupName)"
}

# Get user selection
do {
    $selection = Read-Host "Enter the number of the resource group"
} until ($selection -as [int] -and $selection -ge 1 -and $selection -le $resourceGroups.Count)

$selectedRG = $resourceGroups[$selection - 1].ResourceGroupName

Write-Host ""
Write-Host "You selected resource group: $selectedRG" -ForegroundColor Green

# Get VMs in the selected resource group
$vms = Get-AzVM -ResourceGroupName $selectedRG -Status |
       Where-Object { $_.PowerState -ne "VM running" }


if ($vms.Count -eq 0) {
    Write-Host "No VMs found in resource group '$selectedRG'." -ForegroundColor Yellow
    return
}

# Start each VM
foreach ($vm in $vms) {
    Write-Host "Starting VM: $($vm.Name)" -ForegroundColor Cyan
    Start-AzVM -ResourceGroupName $selectedRG -Name $vm.Name -NoWait
}

Write-Host ""
Write-Host "Start command issued for all VMs in '$selectedRG'." -ForegroundColor Green