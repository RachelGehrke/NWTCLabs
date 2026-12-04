# Connect to Azure
# Connect-AzAccount

# ========================================
# Select Resource Group
# ========================================

$resourceGroups = Get-AzResourceGroup | Sort-Object ResourceGroupName

for ($i = 0; $i -lt $resourceGroups.Count; $i++)
{
    Write-Host "[$($i + 1)] $($resourceGroups[$i].ResourceGroupName)"
}

$selection = Read-Host "Select Resource Group"

$ResourceGroupName = $resourceGroups[$selection - 1].ResourceGroupName

Write-Host "`nSelected Resource Group: $ResourceGroupName"

# ========================================
# Shutdown All VMs
# ========================================

$vms = Get-AzVM -ResourceGroupName $ResourceGroupName

foreach ($vm in $vms)
{
    Write-Host "Stopping $($vm.Name)..."

    Stop-AzVM `
        -ResourceGroupName $ResourceGroupName `
        -Name $vm.Name `
        -Force `
        -NoWait
}

Write-Host "Waiting for VM shutdown tasks to start..."
Start-Sleep -Seconds 15

# ========================================
# Remove Bastion Hosts
# ========================================

$bastions = Get-AzBastion `
    -ResourceGroupName $ResourceGroupName `
    -ErrorAction SilentlyContinue

foreach ($bastion in $bastions)
{
    Write-Host "Removing Bastion: $($bastion.Name)"

    Remove-AzBastion `
        -ResourceGroupName $ResourceGroupName `
        -Name $bastion.Name `
        -Force
}

# ========================================
# Wait for Bastion Deletion
# ========================================

$startTime = Get-Date

$remainingBastions = Get-AzBastion `
            -ResourceGroupName $ResourceGroupName `
            -ErrorAction SilentlyContinue

if ($bastions.Count -gt 0)
{
    Write-Host "Waiting for Bastion removal..."

    

    do
    {

        $Elapsed = [math]::Round(((Get-Date) - $StartTime).TotalMinutes,1)

        Write-Progress -Activity "Removing Azure Bastion" -Status "Elapsed: $Elapsed minutes"

        Start-Sleep -Seconds 30

        $remainingBastions = Get-AzBastion `
            -ResourceGroupName $ResourceGroupName `
            -ErrorAction SilentlyContinue

    } while ($remainingBastions.Count -gt 0)
}

Write-Progress -Activity "Removing Azure Bastion" -Complete

# ========================================
# Remove Orphaned Public IPs
# ========================================

$publicIPs = Get-AzPublicIpAddress `
    -ResourceGroupName $ResourceGroupName `
    -ErrorAction SilentlyContinue

foreach ($pip in $publicIPs)
{
    # Bastion PIPs are Standard SKU and usually contain 'bastion'
    if ($pip.Name -match "bastion")
    {
        Write-Host "Removing Public IP: $($pip.Name)"

        Remove-AzPublicIpAddress `
            -ResourceGroupName $ResourceGroupName `
            -Name $pip.Name `
            -Force
    }
}


Write-Host "`nCleanup complete."