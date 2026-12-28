# Lab architecture

## Host
- MacBook Pro 13 inch 2020, Intel Core i5, 16 GB RAM
- VMware Fusion
- Storage is limited, so virtual machines stay small and snapshots stay temporary

## Virtual network
- Lab network: 192.168.50.0 with mask 255.255.255.0
- Gateway design: 192.168.50.1
- Domain controller design: DC01 at 192.168.50.10
- Linux server design: SRV-LNX01 at 192.168.50.20
- Windows client design: CL-WIN01 at 192.168.50.50
- DHCP scope design: 192.168.50.100 to 192.168.50.150

## Naming
- Domain design: lab.globaltech.local
- Servers use role based names
- Users and groups are fictional

## Resource plan
- DC01: 2 vCPU, 4 GB RAM, 40 GB dynamic disk maximum
- SRV-LNX01: 1 vCPU, 2 GB RAM, 15 GB dynamic disk maximum
- CL-WIN01: only when storage allows, 2 vCPU, 4 GB RAM, dynamic disk
- Run at most two virtual machines at the same time on this host

## Threat model summary
- Identity is the main control plane
- Admin accounts stay separate from daily accounts
- Secrets never enter Git
- Backups and restore notes are part of every mission
- Cloud design is labelled as design until tested
