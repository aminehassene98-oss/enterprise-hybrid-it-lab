# Enterprise Hybrid IT Lab

Learn enterprise Microsoft infrastructure by building it. A hands-on hybrid IT lab for Active Directory, Entra ID, Intune, Autopilot, Microsoft 365, PowerShell automation, identity security and troubleshooting.

## How it fits together
A fictional Montreal headquarters with Toronto, London and New York offices, simulated on a small local VMware lab and documented like a real IT operations environment. Locally tested work is shown with evidence. Cloud features that require licensing are documented as design only unless tested in an eligible evaluation environment.

## Status
| Stage | What | Status |
| --- | --- | --- |
| 0 | Foundation, repository, network design, naming, resource limits | Built |
| 1 | [Windows Server and Active Directory](docs/stages/01-active-directory.md) | Built |
| 2 | [DNS, DHCP and Group Policy](docs/stages/02-dns-dhcp-group-policy.md) | Built, DHCP scope inactive by design |
| 3 | PowerShell onboarding, offboarding and reporting | Planned |
| 4 | Linux server administration | Planned |
| 5 | Entra ID, MFA and Conditional Access design | Planned |
| 6 | Intune, Autopilot, compliance and BitLocker design | Planned |
| 7 | Exchange and Microsoft 365 operations design | Planned |
| 8 | VMware, Terraform and Ansible secondary modules | Planned |
| 9 | Incident runbooks and troubleshooting evidence | Planned |

## Layout
- architecture: network, identity and security design
- identity: Active Directory and Entra ID work
- endpoints: Intune, Autopilot and device compliance work
- automation: PowerShell and secondary automation modules
- runbooks: operational procedures and incident handling
- evidence: screenshots, test results and anonymized logs
- tests: validation checks
- docs: decisions, lessons and status notes

## Security
No real credentials, tokens, personal information, BitLocker recovery keys or production exports are stored in this repository.
