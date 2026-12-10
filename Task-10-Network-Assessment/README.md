# Network Service Assessment Using Nmap and Linux Tools

## 1. Project Overview

This project performs a network service assessment on a local Linux machine using Nmap and Linux networking utilities.

The objective is to identify open ports, detect running services, inspect listening network processes, and understand potential security risks associated with exposed services.

## 2. Objectives

- Identify open TCP ports.
- Detect services and their versions using Nmap.
- Identify listening TCP and UDP ports.
- Associate network ports with running processes.
- Understand network exposure and potential security risks.
- Document findings for basic security assessment.

## 3. Tools Used

- **Nmap:** Network scanning and service detection.
- **ss:** Displays listening network sockets.
- **Linux Terminal:** Executes network assessment commands.
- **UFW:** Linux firewall management.

## 4. Commands Executed

### Service Detection

```bash
nmap -sV 127.0.0.1 -oN service_assessment.txt
```

This command identifies open ports and attempts to determine the services and versions running on them.

### Listening Port Identification

```bash
sudo ss -lntup | tee listening_services.txt
```

This command displays listening TCP and UDP ports along with associated process information.

## 5. Results and Findings

The assessment identified the following services:

| Port | Service |
|---|---|
| 80 | HTTP (Nginx) |
| 139 | NetBIOS (Samba) |
| 445 | SMB (Samba) |
| 631 | IPP (CUPS) |
| 902 | VMware Authentication |
| 1433 | Microsoft SQL Server |
| 1434 | Microsoft SQL Server |
| 3306 | MySQL |
| 3389 | Remote Desktop |
| 5432 | PostgreSQL |
| 5900 | VNC |
| 9050 | Tor SOCKS Proxy |

## 6. Security Observations

1. Database services should only be accessible to authorized clients.
2. Unnecessary network services should be disabled.
3. Remote desktop services should be protected with appropriate authentication and network restrictions.
4. SMB services should be restricted to trusted networks.
5. Firewall rules should follow the principle of least privilege.
6. Services should be regularly updated to address known security vulnerabilities.

## 7. Conclusion

This practical assessment provided experience in identifying network services, inspecting listening ports, and understanding the relationship between network ports and running processes.

Using Nmap and Linux networking utilities helps administrators understand their system's network exposure and identify services that require further security review.

## 8. Ethical Guidelines

- Scan only systems that you own or have explicit permission to assess.
- Do not attempt unauthorized access.
- Avoid disrupting services or network operations.
- Handle scan results responsibly.
- Follow applicable cybersecurity laws and organizational policies.

## 9. Project Files

- `service_assessment.txt` – Nmap service detection results.
- `listening_services.txt` – TCP/UDP listening ports and process details.
- `README.md` – Project documentation.