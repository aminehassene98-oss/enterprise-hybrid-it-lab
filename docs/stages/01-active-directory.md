# Stage 1: Windows Server and Active Directory

Built 2026-12-28. Status: built and validated in lab.

## Problem
A company needs one trusted identity source for users, computers and access. Without it, every machine manages its own local accounts and nothing is consistent.

## What was built
- VMware Fusion virtual machine DC01 on a MacBook Pro 2020, 16 GB RAM host
- Windows Server 2025 Standard Evaluation, Desktop Experience, 40 GB dynamic disk
- Hostname DC01, Eastern Time zone
- Static IPv4 172.16.111.10, mask 255.255.255.0, gateway 172.16.111.2, VMware NAT network
- Active Directory Domain Services role installed alone. Certificate Services and DHCP deliberately deferred
- Promotion to first domain controller of a new forest, root domain lab.globaltech.local, NetBIOS name LAB
- Forest and domain functional levels Windows Server 2025
- DNS server and Global Catalog enabled, RODC disabled, no DNS delegation because no parent zone exists
- Preferred DNS set to DC01 itself, 172.16.111.10
- OU structure GlobalTech with Users, Groups and Computers
- First daily user account and first security group GG-IT-Support with the user as member

## Validation
- Gateway ping: 4 sent, 4 received, 0 percent loss
- Server Manager: AD DS and DNS roles green after refresh
- Local Server: domain lab.globaltech.local instead of WORKGROUP
- nslookup lab.globaltech.local resolves to 172.16.111.10
- nslookup dc01.lab.globaltech.local resolves to 172.16.111.10

## Troubleshooting found and fixed
1. Time zone was still UTC minus 6 after rename. Corrected to Eastern. Kerberos fails when clocks drift more than five minutes, so time is an identity dependency.
2. Dashboard showed Roles 0 right after promotion. Server Manager inventory refresh fixed the display. The roles were installed, the view was stale.
3. nslookup timed out on IPv6 loopback ::1 before answering on IPv4. This lab is IPv4 only by design, so IPv6 was unchecked on the adapter. In production IPv6 is often required and would be configured, not removed blindly.
4. Preferred DNS was typed 127.16.111.10 instead of 172.16.111.10, mixing loopback 127 with the lab network 172. Result was No response from server. Lesson: read the Server Address line in nslookup output before the result.
5. Server name still shows Unknown in nslookup because no reverse PTR record exists yet. Planned for Stage 2 DNS work.

## Honest limits
- Single domain controller, no replication partner yet
- Evaluation licence, 180 days
- VMware NAT lab network, not a production VLAN design
- Internal suffix .local is a lab choice. Production should use a subdomain of a real owned domain
- Lab evidence only. This is not production administration experience

## Next
Stage 2: DNS reverse zone and forwarders, DHCP scope with reservations, first Group Policy.
