# Enterprise IT Operations Capstone

A documented enterprise-style IT operations environment built in a VMware homelab.

This project simulates the daily work of a small IT department supporting identity, endpoints, Linux servers, monitoring, vulnerability management, service desk requests, and change control.

## Project objectives

- Administer Windows and Linux systems
- Manage users, groups, permissions, and access requests
- Troubleshoot DNS, network, endpoint, and service issues
- Use ticketing and change-management workflows
- Automate repeatable support tasks
- Monitor infrastructure and respond to alerts
- Perform vulnerability assessment and remediation
- Document implementation, verification, and rollback procedures

## Environment

| Function | Technology |
|---|---|
| Virtualization | VMware Workstation |
| Firewall and routing | OPNsense |
| Identity and directory services | Windows Server Active Directory |
| Windows endpoint | Windows 11 |
| Linux administration | Ubuntu, SSH, systemd, UFW |
| Automation | PowerShell and Ansible |
| Service desk | osTicket |
| Monitoring | Prometheus, Grafana, Alertmanager |
| Vulnerability management | Nessus Essentials |
| Cloud identity practice | Microsoft Entra ID |

Private IP addresses, credentials, tokens, certificates, and sensitive screenshots are excluded from this public repository.

## Completed work

- Windows Server Active Directory, DNS, Group Policy, and file permissions
- Department-based user and group access
- Ubuntu Linux server administration
- SSH key authentication through a management bastion
- Ansible-based configuration and administration
- osTicket deployment and support workflows
- Prometheus and Grafana monitoring
- Nessus unauthenticated and authenticated vulnerability scans
- Microsoft Entra ID users, groups, and MFA practice

## Current workstreams

1. Identity and access lifecycle
2. Windows endpoint support casebook
3. Monitoring and incident response
4. Vulnerability and change management
5. Backup and recovery validation
6. SupportOps Toolkit automation

## Documentation standard

Every workstream records:

- Business scenario
- Scope and assumptions
- Risk assessment
- Implementation steps
- Verification evidence
- Ticket or change reference
- Rollback procedure
- Lessons learned

## Repository structure

- `docs/` contains architecture, workstreams, runbooks, and ticket documentation
- `evidence/` contains sanitized screenshots, logs, and reports
- `supportops-toolkit/` contains reusable support automation
- `scripts/` contains lab administration scripts

## Project status

Actively in development. Completed work is added to the resume only after it has been tested, documented, and verified.# enterprise-it-operations-capstone
