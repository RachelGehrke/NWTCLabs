# Requires Az PowerShell Modules

# Connect-AzAccount

# ==========================================================
# Select Resource Group
# ==========================================================

$resourceGroups = Get-AzResourceGroup | Sort-Object ResourceGroupName

if ($resourceGroups.Count -eq 0) {
    Write-Error "No resource groups found."
    return
}

Write-Host "`nAvailable Resource Groups:`n"

for ($i = 0; $i -lt $resourceGroups.Count; $i++) {
    Write-Host "[$($i + 1)] $($resourceGroups[$i].ResourceGroupName)"
}

$selection = Read-Host "`nSelect a resource group"

if (($selection -as [int]) -lt 1 -or ($selection -as [int]) -gt $resourceGroups.Count) {
    Write-Error "Invalid selection."
    return
}

$rg = $resourceGroups[$selection - 1]

$ResourceGroupName = $rg.ResourceGroupName
$Location = $rg.Location

Write-Host "`nSelected Resource Group: $ResourceGroupName"

# ==========================================================
# Find Virtual Network
# ==========================================================

$vnets = Get-AzVirtualNetwork -ResourceGroupName $ResourceGroupName

if ($vnets.Count -eq 0) {
    Write-Error "No virtual networks found in $ResourceGroupName."
    return
}

if ($vnets.Count -eq 1) {
    $vnet = $vnets[0]
}
else {

    Write-Host "`nMultiple VNets Found:`n"

    for ($i = 0; $i -lt $vnets.Count; $i++) {
        Write-Host "[$($i + 1)] $($vnets[$i].Name)"
    }

    $vnetSelection = Read-Host "`nSelect a VNet"

    if (($vnetSelection -as [int]) -lt 1 -or ($vnetSelection -as [int]) -gt $vnets.Count) {
        Write-Error "Invalid selection."
        return
    }

    $vnet = $vnets[$vnetSelection - 1]
}

Write-Host "Using VNet: $($vnet.Name)"

# ==========================================================
# Start VMs
# ==========================================================

Write-Host "`nStarting virtual machines..."

$vms = Get-AzVM -ResourceGroupName $ResourceGroupName

foreach ($vm in $vms) {
    Write-Host "Starting $($vm.Name)..."
    Start-AzVM `
        -ResourceGroupName $ResourceGroupName `
        -Name $vm.Name `
        -NoWait
}

# ==========================================================
# Verify Bastion Subnet
# ==========================================================


$BastionSubnetName = "AzureBastionSubnet"

$bastionSubnet = $vnet.Subnets |
    Where-Object { $_.Name -eq $BastionSubnetName }

if (-not $bastionSubnet) {
    $assignment = Get-AzPolicyAssignment |
         Where-Object { $_.Name -like "*deny_public_ips*" }

    New-AzPolicyExemption `
         -Name "TemporaryBastionExemption" `
         -PolicyAssignment $assignment `
         -Scope "/subscriptions/$((Get-AzContext).Subscription.Id)/resourceGroups/$ResourceGroupName" `
         -ExpiresOn (Get-Date).AddHours(1)


    Write-Host "`nAzure Bastion subnet not found."

    # Prompt for unused subnet range
    # $newSubnet = Read-Host "Enter unused /26 subnet (Example: 10.0.255.0/26)"

    # Automatically use x.x.255.0/26
    $addressSpace = $vnet.AddressSpace.AddressPrefixes[0]
    $base = $addressSpace.Split('/')[0]

    $octets = $base.Split('.')

    $newSubnet = "$($octets[0]).$($octets[1]).255.0/26"

    Add-AzVirtualNetworkSubnetConfig `
        -Name $BastionSubnetName `
        -AddressPrefix $newSubnet `
        -VirtualNetwork $vnet

    $vnet | Set-AzVirtualNetwork

    Write-Host "Azure Bastion subnet created."
}
else {
    Write-Host "Azure Bastion subnet already exists."
}

# Refresh VNet
$vnet = Get-AzVirtualNetwork `
    -ResourceGroupName $ResourceGroupName `
    -Name $vnet.Name

# ==========================================================
# Check Existing Bastion Host
# ==========================================================

$bastionName = "bastion-$($ResourceGroupName)"
$publicIpName = "$bastionName-pip"

$existingBastions = Get-AzBastion `
    -ResourceGroupName $ResourceGroupName `
    -ErrorAction SilentlyContinue


$CreateNewBastion = $false

if ($existingBastions.count -eq 0) {

    Write-Host "`nNo Bastion Host found."
    $CreateNewBastion = $true
}
else {

    Write-Host "`nExisting Bastion Host found."

    #$sku = $targetBastion.Sku.Name

    #Write-Host "Current SKU: $sku"

    if ($sku -eq "Basic") {

        Write-Host "Bastion is already Basic SKU. Keeping existing deployment."
    } 
    else {

        Write-Host "Bastion SKU is not Basic."
        Write-Host "Deleting existing Bastion..."
	
	    foreach ($existingBastion in $existingBastions) {

            $bastionname = $existingBastion.name

            Remove-AzBastion `
                -Name $bastionname `
                -ResourceGroupName $ResourceGroupName `
                -Force

            #
            # Wait until deletion completes.
            # Bastion can take several minutes to remove.
            #

            $checkBastion = Get-AzBastion `
                    -ResourceGroupName $ResourceGroupName `
                    -ErrorAction SilentlyContinue |
                    Where-Object { $_.Name -eq $bastionname }

            $starttime = Get-Date

            do {
                
                $Elapsed = [math]::Round(((Get-Date) - $StartTime).TotalMinutes,1)

                 Write-Progress `
                    -Activity "Deleting Azure Bastion" `
                    -Status "Elapsed: $Elapsed minutes"

                Start-Sleep -Seconds 30

                $checkBastion = Get-AzBastion `
                    -ResourceGroupName $ResourceGroupName `
                    -ErrorAction SilentlyContinue |
                    Where-Object { $_.Name -eq $bastionname }

                Write-Host "Waiting for Bastion deletion..."

            } while ($checkBastion)

            Write-Progress -Activity "Deleting Azure Bastion" -Completed

            #
            # Remove existing Public IP if present
            #

            $existingPIP = Get-AzPublicIpAddress `
                -ResourceGroupName $ResourceGroupName `
                -Name $publicIpName `
                -ErrorAction SilentlyContinue

            if ($existingPIP) {

                Write-Host "Removing existing Bastion Public IP..."

                Remove-AzPublicIpAddress `
                    -ResourceGroupName $ResourceGroupName `
                    -Name $publicIpName `
                    -Force
            }

    
            $CreateNewBastion = $true
        }
    }
}

# ==========================================================
# Create Basic Bastion If Needed
# ==========================================================

if ($CreateNewBastion) {

    Write-Host "`nCreating Standard Public IP..."

    $pip = New-AzPublicIpAddress `
        -ResourceGroupName $ResourceGroupName `
        -Location $Location `
        -Name $publicIpName `
        -AllocationMethod Static `
        -Sku Standard

    Write-Host "Creating Basic SKU Bastion..."

    New-AzBastion `
        -ResourceGroupName $ResourceGroupName `
        -Name $bastionName `
        -PublicIpAddressRgName $ResourceGroupName `
        -PublicIpAddressName $publicIpName `
        -VirtualNetworkRgName $ResourceGroupName `
        -VirtualNetworkName $vnet.Name `
        -Sku Basic `

    $Bastion = Get-AzBastion `
            -ResourceGroupName $ResourceGroupName `
            -Name $bastionName `
            -ErrorAction SilentlyContinue    

    $starttime = Get-Date

    do {
        $Elapsed = [math]::Round(((Get-Date) - $StartTime).TotalMinutes,1)

        Write-Progress `
            -Activity "Creating Azure Bastion" `
            -Status "Elapsed: $Elapsed minutes"

        Start-Sleep 15

        $Bastion = Get-AzBastion `
            -ResourceGroupName $ResourceGroupName `
            -Name $bastionName `
            -ErrorAction SilentlyContinue

    } until ($Bastion)

    write-progress -Activity "Creating Azure Bastion" -Completed
        
}

Write-Host "`nCompleted."
