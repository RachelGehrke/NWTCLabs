<#
.SYNOPSIS
Builds the NWTC PowerShell Intermediate Active Directory Lab Environment

.DESCRIPTION
Creates:
- OUs
- Users
- Groups
- Computers
- Service Accounts
- Intentional AD issues

for use in PowerShell Intermediate labs.

.AUTHOR
NWTC PowerShell Intermediate

.VERSION
1.0
#>

Import-Module ActiveDirectory

$DomainDN = (Get-ADDomain).DistinguishedName

Write-Host ""
Write-Host "Starting NWTC Lab Build..." -ForegroundColor Cyan
Write-Host ""

# ------------------------------------------------
# PASSWORD
# ------------------------------------------------

$Password = ConvertTo-SecureString `
    "Passw0rd123456" `
    -AsPlainText `
    -Force

# ------------------------------------------------
# CREATE OUS
# ------------------------------------------------

Write-Host "Creating OUs..."

$TopLevelOUs = @(
    "Departments",
    "Servers",
    "Workstations",
    "Service Accounts",
    "Students"
)

foreach ($OU in $TopLevelOUs)
{
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$OU'" -ErrorAction SilentlyContinue))
    {
        New-ADOrganizationalUnit `
            -Name $OU `
            -Path $DomainDN
    }
}

$DepartmentOUs = @(
    "IT",
    "HR",
    "Finance",
    "Marketing",
    "Operations",
    "Executive"
)

foreach ($OU in $DepartmentOUs)
{
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$OU'" -SearchBase "OU=Departments,$DomainDN" -ErrorAction SilentlyContinue))
    {
        New-ADOrganizationalUnit `
            -Name $OU `
            -Path "OU=Departments,$DomainDN"
    }
}

# ------------------------------------------------
# CREATE GROUPS
# ------------------------------------------------

Write-Host "Creating Groups..."

$Groups = @(
    "IT_Users",
    "HR_Users",
    "Finance_Users",
    "Marketing_Users",
    "Operations_Users",
    "Executive_Users",
    "HelpDesk",
    "ServerAdmins",
    "WorkstationAdmins",
    "VPN_Users",
    "Payroll_Users",
    "CRM_Users",
    "DomainAuditors",
    "Old_Project_Team"
)

foreach ($Group in $Groups)
{
    if (-not (Get-ADGroup -Filter "Name -eq '$Group'" -ErrorAction SilentlyContinue))
    {
        New-ADGroup `
            -Name $Group `
            -GroupScope Global `
            -GroupCategory Security `
            -Path "CN=Users,$DomainDN"
    }
}

# ------------------------------------------------
# USER DATA
# ------------------------------------------------

$Departments = @{
    IT         = 15
    HR         = 15
    Finance    = 15
    Marketing  = 15
    Operations = 15
    Executive  = 5
}

$FirstNames = @(
"Alex","Jordan","Taylor","Morgan","Jamie",
"Cameron","Riley","Parker","Blake","Reese",
"Logan","Avery","Skyler","Drew","Hayden",
"Chris","Sam","Pat","Robin","Dakota"
)

$LastNames = @(
"Smith","Johnson","Miller","Wilson","Anderson",
"Taylor","Thomas","Moore","Jackson","White",
"Harris","Martin","Clark","Walker","Young",
"Allen","King","Wright","Scott","Green"
)

Write-Host "Creating Users..."

foreach ($Department in $Departments.Keys)
{
    for ($i=1; $i -le $Departments[$Department]; $i++)
    {
        $First = Get-Random $FirstNames
        $Last  = Get-Random $LastNames

        $Sam = (
            $First.Substring(0,1) +
            $Last +
            $i
        ).ToLower()

        if (-not (Get-ADUser -Filter "SamAccountName -eq '$Sam'" -ErrorAction SilentlyContinue))
        {
            New-ADUser `
                -Name "$First $Last" `
                -GivenName $First `
                -Surname $Last `
                -DisplayName "$First $Last" `
                -SamAccountName $Sam `
                -UserPrincipalName "$Sam@nwtc.local" `
                -Department $Department `
                -EmailAddress "$Sam@nwtc.local" `
                -Title "$Department Specialist" `
                -OfficePhone "920555$('{0:D4}' -f (Get-Random -Minimum 1000 -Maximum 9999))" `
                -Enabled $true `
                -AccountPassword $Password `
                -ChangePasswordAtLogon $false `
                -Path "OU=$Department,OU=Departments,$DomainDN"

            Add-ADGroupMember `
                -Identity "${Department}_Users" `
                -Members $Sam `
                -ErrorAction SilentlyContinue
        }
    }
}

# ------------------------------------------------
# SERVICE ACCOUNTS
# ------------------------------------------------

Write-Host "Creating Service Accounts..."

$ServiceAccounts = @(
    "svc_backup",
    "svc_sql",
    "svc_web",
    "svc_files"
)

foreach ($Account in $ServiceAccounts)
{
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$Account'" -ErrorAction SilentlyContinue))
    {
        New-ADUser `
            -Name $Account `
            -SamAccountName $Account `
            -UserPrincipalName "$Account@nwtc.local" `
            -PasswordNeverExpires $true `
            -Enabled $true `
            -AccountPassword $Password `
            -Path "OU=Service Accounts,$DomainDN"
    }
}

# ------------------------------------------------
# DISABLED USERS
# ------------------------------------------------

$DisabledUsers = @(
    "old.employee",
    "former.staff",
    "temp.employee"
)

foreach ($User in $DisabledUsers)
{
    $Sam = $User.Replace(".","")

    New-ADUser `
        -Name $User `
        -SamAccountName $Sam `
        -Enabled $false `
        -AccountPassword $Password `
        -Path "OU=HR,OU=Departments,$DomainDN" `
        -ErrorAction SilentlyContinue
}

# ------------------------------------------------
# COMPUTERS
# ------------------------------------------------

Write-Host "Creating Computer Objects..."

1..30 | ForEach-Object {

    New-ADComputer `
        -Name ("PC-{0:D3}" -f $_) `
        -Path "OU=Workstations,$DomainDN" `
        -ErrorAction SilentlyContinue
}

1..10 | ForEach-Object {

    New-ADComputer `
        -Name ("LT-{0:D3}" -f $_) `
        -Path "OU=Workstations,$DomainDN" `
        -ErrorAction SilentlyContinue
}

$Servers = @(
    "WEB01",
    "FILE01",
    "APP01",
    "SQL01"
)

foreach ($Server in $Servers)
{
    New-ADComputer `
        -Name $Server `
        -Path "OU=Servers,$DomainDN" `
        -ErrorAction SilentlyContinue
}

# ------------------------------------------------
# STALE COMPUTER ACCOUNTS
# ------------------------------------------------

$OldComputers = @(
    "OLDPC01",
    "OLDPC02",
    "OLDPC03"
)

foreach ($Computer in $OldComputers)
{
    New-ADComputer `
        -Name $Computer `
        -Path "OU=Workstations,$DomainDN" `
        -ErrorAction SilentlyContinue
}

# ------------------------------------------------
# INTENTIONAL LAB ISSUES
# ------------------------------------------------

Write-Host "Creating Intentional Audit Issues..."

$Users = Get-ADUser `
    -Filter * `
    -SearchBase "OU=Departments,$DomainDN"

# Missing Department

$Users |
    Select-Object -First 3 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Clear Department
    }

# Missing Email

$Users |
    Select-Object -Skip 3 -First 3 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Clear EmailAddress
    }

# Missing Phone

$Users |
    Select-Object -Skip 6 -First 3 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Clear OfficePhone
    }

# Incorrect Department

$Users |
    Select-Object -Skip 9 -First 1 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Department "Unknown"
    }

$Users |
    Select-Object -Skip 10 -First 1 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Department "ITT"
    }

$Users |
    Select-Object -Skip 11 -First 1 |
    ForEach-Object {
        Set-ADUser `
            $_ `
            -Department "Finanace"
    }

# Privileged Service Account

Add-ADGroupMember `
    -Identity "ServerAdmins" `
    -Members "svc_backup" `
    -ErrorAction SilentlyContinue

# Nested Groups

Add-ADGroupMember `
    -Identity "HelpDesk" `
    -Members "IT_Users" `
    -ErrorAction SilentlyContinue

Add-ADGroupMember `
    -Identity "ServerAdmins" `
    -Members "HelpDesk" `
    -ErrorAction SilentlyContinue

# ------------------------------------------------
# SUMMARY
# ------------------------------------------------

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "NWTC LAB ENVIRONMENT COMPLETE" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Created:"
Write-Host " - Department OUs"
Write-Host " - ~80 Users"
Write-Host " - 4 Service Accounts"
Write-Host " - 14 Security Groups"
Write-Host " - 47 Computer Objects"
Write-Host ""
Write-Host "Ready for LM3 Active Directory Reporting"
Write-Host ""