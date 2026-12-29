# Lab architecture

## Host
- MacBook Pro 13 inch 2020, Intel Core i5, 16 GB RAM
- VMware Fusion
- Storage is limited, so virtual machines stay small and snapshots stay temporary

## Virtual network, as built
VMware Fusion NAT assigned the actual lab network, so the built addressing differs from the first design draft. This file records what exists.
- Lab network: 172.16.111.0 with mask 255.255.255.0, VMware NAT
- Gateway: 172.16.111.2
- Domain controller: DC01 at 172.16.111.10, static
- DHCP scope: 172.16.111.100 to 172.16.111.150, configured and inactive until a client exists, because VMware NAT already serves DHCP
- Linux server SRV-LNX01 and Windows client CL-WIN01: not built yet, addresses reserved outside the DHCP pool when added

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
- Backups and restore notes are part of every stage
- Cloud design is labelled as design until tested
