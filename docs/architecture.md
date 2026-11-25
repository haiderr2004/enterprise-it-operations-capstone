# Sanitized Architecture

## Business scenario

This project simulates the IT environment of a small organization with IT, HR, and Sales departments.

The IT team is responsible for:

- User and group administration
- Department-based access control
- Windows endpoint support
- Linux server administration
- Monitoring and alert response
- Vulnerability management
- Service desk operations
- Change and incident documentation

## Logical design

```
                         Internet
                             |
                         OPNsense
                             |
                    Internal lab network
                             |
        ---------------------------------------------
        |                    |                      |
   Identity services    Management services     Endpoints
   Active Directory     Ubuntu bastion           Windows client
   DNS and Group Policy Ansible and SSH          User testing
        |
        ---------------------------------------------
        |                    |                      |
   Application servers   Monitoring services   Security services
   osTicket and LAMP     Prometheus/Grafana    Nessus scanner
                         Alertmanager
```

Core components
Area	Implementation
Virtualization	VMware Workstation
Network security	OPNsense firewall and routing
Identity	Windows Server Active Directory
Name resolution	Windows DNS with firewall DNS forwarding
Endpoint management	Group Policy and Windows client testing
Linux administration	Ubuntu, SSH, systemd, UFW
Automation	PowerShell and Ansible
Service desk	osTicket
Monitoring	Prometheus, Grafana, and Alertmanager
Vulnerability management	Nessus Essentials
Cloud identity	Microsoft Entra ID lab tenant


Access model
Access is assigned through security groups instead of individual permissions.

Examples:
- IT users receive IT share access
- HR users receive HR share access
- Users receive only the access required for their department
- Administrative access is separated from standard user access
- Linux administration is performed through a management bastion
- Firewall rules limit access to administrative services
Operational workflow
1. A user submits a service request or incident.
2. The request is categorized and prioritized in osTicket.
3. The technician investigates using available evidence.
4. Changes are approved before implementation when required.
5. The change is implemented and verified.
6. Evidence and resolution notes are recorded.
7. The ticket is closed with user-impact and recovery information.
Security controls
- Least-privilege group-based access
- Default-deny inbound firewall policy where practical
- SSH key authentication for administrative access
- Restricted administrative paths through the management host
- Dedicated vulnerability-scanning account
- MFA testing in Microsoft Entra ID
- Monitoring for host, service, CPU, disk, and exporter failures
- Secrets and private evidence excluded from GitHub
Scope limitations
This is a personal learning environment. It does not represent production infrastructure or an organization's real security posture.

The public repository excludes:
- Passwords
- API keys and tokens
- Private keys and certificates
- Raw vulnerability exports
- Sensitive screenshots
- Personal or school tenant information
- Detailed private network information
