# Stage 2: DNS, DHCP and Group Policy

Built 2026-12-28 to 2026-12-29. Status: built and validated in lab, DHCP scope intentionally inactive.

## Problem
Stage 1 created the company directory. Workstations still need three daily services: DNS to locate servers in both directions and resolve internet names, DHCP to receive an address plus gateway and DNS automatically, and Group Policy to apply one security decision to every user from a single place.

## What was built
- Reverse lookup zone 111.16.172.in-addr.arpa, Active Directory integrated Primary zone, secure dynamic updates only
- PTR record 172.16.111.10 to dc01.lab.globaltech.local, fixing the Server Unknown display from Stage 1
- DNS forwarders 172.16.111.2 (VMware NAT), 1.1.1.1 (Cloudflare) and 8.8.8.8 (Google), all validated
- DHCP Server role and management tools installed on DC01, no restart required
- DHCP server authorized in Active Directory as dc01.lab.globaltech.local, 172.16.111.10, verified with Get-DhcpServerInDC
- Scope GlobalTech-LAN, 172.16.111.100 to 172.16.111.150, mask 255.255.255.0, eight day lease, created InActive on purpose
- Scope options: Router 172.16.111.2, DNS Server 172.16.111.10, DNS Domain lab.globaltech.local
- Group Policy Object GlobalTech-Screen-Lock created and linked to the GlobalTech OU, link enabled
- User settings: Enable screen saver Enabled, Password protect the screen saver Enabled, Screen saver timeout Enabled at 900 seconds

## Addressing plan
- 172.16.111.2 gateway, VMware NAT
- 172.16.111.10 DC01, static, outside the DHCP pool
- 172.16.111.100 to 172.16.111.150 automatic workstation pool
- Remaining addresses kept free for future static servers

## Validation
- nslookup 172.16.111.10 returns dc01.lab.globaltech.local, server name now resolved
- nslookup dc01.lab.globaltech.local returns 172.16.111.10 with no timeout
- Resolve-DnsName www.microsoft.com asked to DC01 only returns a public address through the forwarders, CNAME to Akamai then A record
- Get-DhcpServerInDC lists exactly one authorized server, DC01
- Get-DhcpServerv4Scope shows GlobalTech-LAN InActive, 100 to 150, lease eight days
- Get-DhcpServerv4OptionValue shows Router, DNS Server 172.16.111.10 and DNS Domain lab.globaltech.local
- Get-GPO shows GlobalTech-Screen-Lock, AllSettingsEnabled, UserVersion AD 3 and SysVol 3

## Troubleshooting found and fixed
1. A forward nslookup timeout was first blamed on AAAA and IPv6. The screenshot proved a typing error, dc01.lob instead of dc01.lab. Corrected name answered immediately. Lesson: read the exact query before building a theory.
2. DHCP role installation appeared stuck at 92 percent. A second PowerShell tab checked Get-WindowsFeature without interrupting, and the install completed with Success True, RestartNeeded No. The progress bar was slow, not hung.
3. Add-DhcpServer4Scope failed as not recognized. The cmdlet is Add-DhcpServerv4Scope, v4 for IPv4. One missing letter, clear error.

## Deliberate decision: scope left inactive
VMware NAT already distributes addresses on this network. Activating a second DHCP server creates a race, the fastest answer wins, and a future client could receive VMware DNS instead of DC01 and fail to find the domain. In production an unauthorized second server is a rogue DHCP server, a classic outage cause. The scope stays configured and inactive until a client workstation exists on an isolated network where DC01 is the only DHCP server. Configured, authorized and documented, not activated blindly.

## Honest limits
- No client workstation yet, so DHCP lease delivery and GPO application on a real user session are not yet proven end to end
- Single domain controller, evaluation licence, VMware NAT network, same limits as Stage 1
- Screen lock is a user setting. It applies to users under the GlobalTech OU at logon
- Lab evidence only. This is not production administration experience

## Next
Stage 3: PowerShell onboarding and offboarding from CSV, permissions reporting.
