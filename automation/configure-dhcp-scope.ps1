# Stage 2 DHCP configuration, as executed on DC01, 2026-12-29
# Scope is created InActive on purpose: VMware NAT already serves DHCP
# on this lab network. Activate only when DC01 is the sole DHCP server
# for the client network.

Install-WindowsFeature DHCP -IncludeManagementTools

Add-DhcpServerInDC -DnsName dc01.lab.globaltech.local -IPAddress 172.16.111.10

Add-DhcpServerv4Scope -Name "GlobalTech-LAN" -StartRange 172.16.111.100 -EndRange 172.16.111.150 -SubnetMask 255.255.255.0 -State InActive

Set-DhcpServerv4OptionValue -ScopeId 172.16.111.0 -Router 172.16.111.2 -DnsServer 172.16.111.10 -DnsDomain lab.globaltech.local

# Verification, read only
Get-DhcpServerInDC
Get-DhcpServerv4Scope
Get-DhcpServerv4OptionValue -ScopeId 172.16.111.0
