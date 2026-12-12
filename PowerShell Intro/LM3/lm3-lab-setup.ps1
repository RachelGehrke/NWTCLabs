# ==========================================
# Student Azure VM + Bastion Deployment
# ==========================================

# Prompt for Student Number
$StudentName = Read-Host "Enter your first name"

# Variables
$ResourceGroupName = "PowerShell-Intro-$StudentName"
$Location = "CentralUS"

$VNetName = "VNET-$StudentName"
$VMSubnetName = "WorkloadSubnet"
$BastionSubnetName = "AzureBastionSubnet"

$VMName = "VM-$StudentName"
$NICName = "$VMName-NIC"

$BastionName = "Bastion-$StudentName"
$BastionPIPName = "BastionPIP-$StudentName"

# Lab Credentials
$Username = "student"
$Password = read-host "Enter a password for the VM (minimum 12 characters, including uppercase, lowercase, number, and special character)" -AsSecureString
$SecurePassword = ConvertTo-SecureString $Password -AsPlainText -Force
$Credential = New-Object System.Management.Automation.PSCredential(
    $Username,
    $SecurePassword
)

# Connect to Azure
# Connect-AzAccount

Write-Host "Creating Resource Group..." -ForegroundColor yellow 

# Create Resource Group
New-AzResourceGroup `
    -Name $ResourceGroupName `
    -Location $Location `
    -Force

Write-Host "Successfully created Resource Group $resourcegroupname" -foregroundcolor yellow

Write-Host "Creating Subnets..." -ForegroundColor yellow 

# Create Subnets
$BastionSubnet = New-AzVirtualNetworkSubnetConfig `
    -Name $BastionSubnetName `
    -AddressPrefix "10.0.0.0/26"

$WorkloadSubnet = New-AzVirtualNetworkSubnetConfig `
    -Name $VMSubnetName `
    -AddressPrefix "10.0.1.0/24"

Write-Host "Successfully created subnets $BastionSubnet and $WorkloadSubnet" -foregroundcolor yellow

Write-Host "Creating VNet..." -ForegroundColor yellow 

# Create Virtual Network
$VNet = New-AzVirtualNetwork `
    -Name $VNetName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -AddressPrefix "10.0.0.0/16" `
    -Subnet $BastionSubnet, $WorkloadSubnet

Write-Host "Successfully created VNet $VNet" -foregroundcolor yellow

Write-Host "Creating Bastion IP and Host..." -ForegroundColor yellow 

# Create Bastion Public IP
$BastionPIP = New-AzPublicIpAddress `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -Name $BastionPIPName `
    -AllocationMethod Static `
    -Sku Standard

# Create Bastion Host
New-AzBastion `
    -ResourceGroupName $ResourceGroupName `
    -Name $BastionName `
    -PublicIpAddressRgName $ResourceGroupName `
    -PublicIpAddressName $BastionPIPName `
    -VirtualNetworkRgName $ResourceGroupName `
    -VirtualNetworkName $VNetName

Write-Host "Successfully created $BastionPIP and $BastionName" -foregroundcolor yellow

Write-Host "Creating NIC..." -ForegroundColor yellow 

# Create Network Interface (No Public IP)
$NIC = New-AzNetworkInterface `
    -Name $NICName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -SubnetId ($VNet.Subnets | Where-Object Name -eq $VMSubnetName).Id

Write-Host "Successfully created $NICName" -foregroundcolor yellow

Write-Host "Creating VM..." -ForegroundColor yellow

# Configure VM
$VMConfig = New-AzVMConfig `
    -VMName $VMName `
    -VMSize "Standard_D2s_v5"

$VMConfig = Set-AzVMOperatingSystem `
    -VM $VMConfig `
    -Windows `
    -ComputerName $VMName `
    -Credential $Credential `
    -ProvisionVMAgent `
    -EnableAutoUpdate

$VMConfig = Set-AzVMSourceImage `
    -VM $VMConfig `
    -PublisherName "MicrosoftWindowsDesktop" `
    -Offer "windows-11" `
    -Skus "win11-24h2-pro" `
    -Version "latest"

$VMConfig = Add-AzVMNetworkInterface `
    -VM $VMConfig `
    -Id $NIC.Id

# Create VM
New-AzVM `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -VM $VMConfig `
    -ErrorAction SilentlyContinue

$VM = Get-AzVM `
    -ResourceGroupName $ResourceGroupName `
    -Name $VMName `
    -ErrorAction SilentlyContinue

if ($VM) {
    Write-Host "VM deployment successful." -ForegroundColor Green
}
else {
    Write-Host "VM deployment verification failed." -ForegroundColor Red
}

# Configure Auto-Shutdown for Midnight Central Time

$ShutdownProperties = @{
    status            = "Enabled"
    taskType          = "ComputeVmShutdownTask"
    dailyRecurrence   = @{
        time = "0000"
    }
    timeZoneId        = "Central Standard Time"
    notificationSettings = @{
        status = "Disabled"
        timeInMinutes = 30
    }
    targetResourceId  = (Get-AzVM `
        -ResourceGroupName $ResourceGroupName `
        -Name $VMName).Id
}

New-AzResource `
    -ResourceGroupName $ResourceGroupName `
    -ResourceType "Microsoft.DevTestLab/schedules" `
    -ResourceName "shutdown-computevm-$VMName" `
    -Location $Location `
    -PropertyObject $ShutdownProperties `
    -ApiVersion "2018-09-15" `
    -Force

Write-Host "Successfully created $VMName" -foregroundcolor yellow

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "Deployment Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host "Resource Group : $ResourceGroupName"
Write-Host "VNet           : $VNetName"
Write-Host "Bastion Host   : $BastionName"
Write-Host "VM Name        : $VMName"
Write-Host "Username       : $Username"
Write-Host "Password       : $Password"
Write-Host ""
Write-Host "Connect using Azure Bastion from the VM's Connect menu."