Install-WindowsFeature AD-Domain-Services -IncludeManagementTools

Import-Module ADDSDeployment

Install-ADDSForest `
    -DomainName "nwtc.local" `
    -DomainNetbiosName "NWTC" `
    -InstallDNS `
    -Force