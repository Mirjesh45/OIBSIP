# OIBSIP – Cybersecurity Internship

## Task 1: Basic Network Scanning with Nmap

**Internship Track:** Security Analyst  
**Task Level:** Beginner  
**Tool Used:** Nmap 7.80  
**Operating System:** Ubuntu Linux  
**Target IP:** 10.51.2.61  
**Scan Date:** 08 December 2026

---

## 1. Project Overview

This project demonstrates basic network scanning using Nmap (Network Mapper). The objective is to identify open ports, detect running services, determine service versions, and perform operating system detection on an authorised local machine.

Network scanning is an important cybersecurity practice because it helps security analysts understand which services are accessible on a system and identify potential security exposures.

## 2. What is Nmap?

Nmap (Network Mapper) is a free and open-source network discovery and security auditing tool.

It is widely used by cybersecurity professionals, penetration testers, and network administrators to:

- Discover active hosts on a network.
- Identify open, closed, and filtered ports.
- Detect running network services.
- Identify service versions.
- Perform operating system detection.
- Assess potential network security exposures.

Nmap helps administrators understand their network infrastructure and identify services that may require additional security protection.

## 3. Why is Network Scanning Important?

Network scanning plays an important role in maintaining network security.

Its main benefits include:

1. **Port Discovery:** Identifies open ports that may allow network communication.
2. **Service Identification:** Determines which applications and services are running.
3. **Security Assessment:** Helps identify unnecessary or potentially exposed services.
4. **System Monitoring:** Helps administrators understand changes in network configurations.
5. **Risk Reduction:** Supports security improvements by identifying services that need access restrictions or updates.

## 4. Tools and Technologies Used

| Tool | Purpose |
|---|---|
| Nmap 7.80 | Network scanning and discovery |
| Ubuntu Linux | Scanning environment |
| Linux Terminal | Executing Nmap commands |

## 5. Installation of Nmap

Nmap was installed on Ubuntu Linux using the following commands.

**Step 1: Update package lists**

```bash
sudo apt update
```

**Step 2: Install Nmap**

```bash
sudo apt install nmap -y
```

**Step 3: Verify installation**

```bash
nmap --version
```

The installed version was Nmap 7.80.

## 6. Network Scanning Methodology

Three different scanning techniques were performed against the authorised target machine.

**Target IP Address:** `10.51.2.61`

### 6.1 Basic Network Scan

Command:

```bash
nmap 10.51.2.61
```

Purpose:

- Identify open ports.
- Detect active network services.
- Determine whether the target host is reachable.

**Results:**

The basic scan identified eight open TCP ports.

| Port | State | Service |
|---|---|---|
| 80 | Open | HTTP |
| 139 | Open | NetBIOS-SSN |
| 445 | Open | Microsoft-DS |
| 902 | Open | ISS-RealSecure |
| 1433 | Open | MS-SQL-S |
| 3389 | Open | MS-WBT-Server |
| 5432 | Open | PostgreSQL |
| 5900 | Open | VNC |

### 6.2 Service Version Detection

Command:

```bash
nmap -sV 10.51.2.61
```

Purpose:

- Identify running services.
- Detect service versions.
- Gather additional information about network applications.

**Results:**

| Port | Detected Service | Version / Information |
|---|---|---|
| 80 | HTTP | Nginx 1.18.0 (Ubuntu) |
| 139 | NetBIOS-SSN | Samba smbd 4.6.2 |
| 445 | NetBIOS-SSN | Samba smbd 4.6.2 |
| 902 | SSL/VMware Authentication | VMware Authentication Daemon 1.10 |
| 1433 | MS-SQL-S | Microsoft SQL Server; version not identified |
| 3389 | MS-WBT-Server | Version not identified |
| 5432 | PostgreSQL | PostgreSQL 9.6.0 or later |
| 5900 | TCP Wrapped | Service details not identified |

Some services returned fingerprints that Nmap could not confidently identify. Therefore, their exact versions require additional verification.

### 6.3 Operating System Detection

Command:

```bash
sudo nmap -O 10.51.2.61
```

Purpose:

- Identify the possible operating system.
- Estimate the OS family and kernel version.
- Collect additional information about the target device.

**Results:**

| Parameter | Detected Information |
|---|---|
| Device Type | General Purpose |
| Operating System | Linux |
| OS Family | Linux 2.6.X |
| Estimated Kernel | Linux 2.6.32 |
| OS CPE | cpe:/o:linux:linux_kernel:2.6.32 |
| Network Distance | 0 hops |

**Note:** OS detection provides an estimate based on network responses. The detected kernel version should not be treated as confirmed system information.

The scan also reported ports 3389 and 5432 as filtered, unlike the earlier scans. This may indicate differences in filtering or network conditions between scans.

## 7. Security Analysis of Open Ports

The following table describes the potential security risks associated with the detected services.

| Port | Service | Potential Security Risk | Recommended Protection |
|---|---|---|---|
| 80 | HTTP | Unencrypted web communication | Configure HTTPS |
| 139 | NetBIOS | Unnecessary file-sharing exposure | Restrict network access |
| 445 | SMB | Unauthorised file-sharing access | Restrict SMB and disable unnecessary sharing |
| 902 | VMware Authentication | Unauthorised access to management services | Restrict access to trusted hosts |
| 1433 | MS SQL Server | Unauthorised database access | Apply authentication and firewall restrictions |
| 3389 | Remote Desktop | Unauthorised remote login attempts | Restrict access and use strong authentication |
| 5432 | PostgreSQL | Unauthorised database connections | Restrict database access to trusted IPs |
| 5900 | VNC | Unauthorised remote desktop access | Use strong authentication and secure network access |

These are potential risks based on service exposure. Further configuration testing is required to confirm actual vulnerabilities.

## 8. Observations and Findings

The following observations were made during the assessment:

1. The target machine was reachable during the scans.
2. Eight TCP ports were identified as open in the basic scan.
3. Nginx and Samba services were identified through service detection.
4. VMware Authentication and PostgreSQL services were also detected.
5. Database and remote-access services were exposed on the scanned interface.
6. OS detection suggested a Linux-based operating system.
7. Some service versions could not be accurately identified by Nmap.

**Overall Observation:**

The target system exposes multiple network services, including web hosting, file sharing, database access, and remote administration. These services should be reviewed to ensure that only necessary services are accessible.

## 9. Ethical Use Guidelines

Network scanning must always be performed responsibly and legally.

The following ethical guidelines were followed:

- Scan only systems that you own or have explicit permission to assess.
- Never scan external servers or production networks without authorisation.
- Avoid disruptive scanning techniques on sensitive systems.
- Do not attempt to access or modify data discovered during scanning.
- Keep scan results confidential.
- Use Nmap for legitimate security auditing and educational purposes.

This assessment is intended only for educational and authorised security testing.

## 10. Conclusion

This task provided practical experience with Nmap and basic network reconnaissance.

The three scanning techniques helped identify open ports, detect running services, examine service versions, and estimate the target operating system.

The results also demonstrated why network scanning is important for identifying exposed services and improving network security.

**Learning Outcomes:**

- Gained practical experience using Nmap.
- Learned basic port scanning.
- Understood service version detection.
- Practised operating system detection.
- Learned to identify potential security risks associated with open ports.

---


**Internship:** OASIS INFOBYTE (OIBSIP)  
**Track:** Security Analyst  
**Task:** Basic Network Scanning with Nmap