# Reconstructed from the promotion wizard View script output, 2026-12-28.
# The DSRM password is requested at runtime and is never stored in this file.
Import-Module ADDSDeployment
Install-ADDSForest `
    -CreateDnsDelegation:$false `
    -DatabasePath "C:\WINDOWS\NTDS" `
    -DomainMode "Win2025" `
    -DomainName "lab.globaltech.local" `
    -DomainNetbiosName "LAB" `
    -ForestMode "Win2025" `
    -InstallDns:$true `
    -LogPath "C:\WINDOWS\NTDS" `
    -NoRebootOnCompletion:$false `
    -SysvolPath "C:\WINDOWS\SYSVOL" `
    -Force:$true
