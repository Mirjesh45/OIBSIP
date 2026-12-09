# OIBSIP – Cybersecurity Internship

## Task 2: Basic Firewall Configuration with UFW

**Internship Track:** Security Analyst  
**Task Level:** Beginner  
**Tool Used:** UFW (Uncomplicated Firewall)  
**Operating System:** Ubuntu Linux

---

## 1. Project Overview

This project demonstrates the configuration of a basic Linux firewall using UFW (Uncomplicated Firewall).

The objective is to configure firewall rules to allow and deny specific network traffic, verify the active rules, and test whether unwanted incoming connections are blocked.

This project provides practical experience in network defence and Linux firewall administration.

## 2. What is a Firewall?

A firewall is a network security mechanism that monitors and controls incoming and outgoing network traffic based on predefined security rules.

It helps protect computers and networks against unauthorised access.

A firewall can:

- Allow trusted network connections.
- Block unwanted network traffic.
- Restrict access to specific ports.
- Protect services from unauthorised connections.
- Improve overall network security.

## 3. What is UFW?

UFW stands for Uncomplicated Firewall.

It is a command-line firewall management utility available on Linux systems. It provides a simple interface for configuring firewall rules using the underlying Linux firewall framework.

UFW makes firewall administration easier for beginners and system administrators.

## 4. Tools and Technologies Used

| Tool | Purpose |
|---|---|
| Ubuntu Linux | Operating system |
| UFW | Firewall configuration |
| Linux Terminal | Execute firewall commands |
| Bash | Automate firewall configuration |
| curl / Netcat | Test network connectivity |

## 5. Installation

Update the Ubuntu package list:

```bash
sudo apt update
```

Install UFW:

```bash
sudo apt install ufw -y
```

Verify installation:

```bash
sudo ufw version
```

Check firewall status:

```bash
sudo ufw status verbose
```

## 6. Firewall Configuration

The following firewall rules were configured.

| Port | Protocol | Action | Purpose |
|---|---|---|---|
| 22 | TCP | Allow | Permit SSH connections |
| 80 | TCP | Deny | Block incoming HTTP connections |
| 443 | TCP | Allow | Permit HTTPS connections |
| 3306 | TCP | Deny | Block incoming MySQL connections |

### Step 1: Configure default policies

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

These commands block incoming connections by default and permit outgoing connections.

### Step 2: Allow SSH

```bash
sudo ufw allow 22/tcp
```

This allows incoming SSH connections through port 22.

### Step 3: Deny HTTP

```bash
sudo ufw deny 80/tcp
```

This blocks incoming HTTP connections through port 80.

### Step 4: Allow HTTPS

```bash
sudo ufw allow 443/tcp
```

This allows incoming HTTPS connections through port 443.

### Step 5: Deny MySQL

```bash
sudo ufw deny 3306/tcp
```

This blocks incoming MySQL connections through port 3306.

### Step 6: Enable UFW

```bash
sudo ufw enable
```

### Step 7: Verify firewall rules

```bash
sudo ufw status verbose
```

## 7. Firewall Rule Explanation

**SSH (Port 22 – Allow):**

SSH provides secure remote administration of Linux systems. Allowing this port enables authorised remote access.

**HTTP (Port 80 – Deny):**

HTTP is used for standard web communication. Blocking incoming HTTP traffic reduces exposure through unencrypted web services.

**HTTPS (Port 443 – Allow):**

HTTPS provides encrypted communication between browsers and web servers. This rule permits incoming HTTPS connections when an appropriate service is running.

**MySQL (Port 3306 – Deny):**

MySQL is a database management system. Blocking unnecessary external database connections helps protect stored information.

## 8. Firewall Automation Script

A Bash script named `ufw_configuration.sh` was created to automate firewall configuration.

The script performs the following operations:

1. Checks administrator permissions.
2. Configures default incoming and outgoing policies.
3. Adds the SSH allow rule.
4. Adds the HTTP deny rule.
5. Adds the HTTPS allow rule.
6. Adds the MySQL deny rule.
7. Enables UFW.
8. Displays the final firewall status.

Execute the script using:

```bash
chmod +x ufw_configuration.sh
sudo ./ufw_configuration.sh
```

## 9. Firewall Testing and Verification

Firewall configuration was verified using:

```bash
sudo ufw status numbered
```

The network listening services were inspected using:

```bash
sudo ss -lntp
```

HTTP connectivity can be tested from another authorised device:

```bash
curl --connect-timeout 5 http://TARGET_IP
```

MySQL connectivity can be checked using:

```bash
nc -vz -w 5 TARGET_IP 3306
```

A failed connection must be interpreted alongside service and firewall status to confirm that UFW is responsible for blocking the traffic.

## 10. Security Benefits

The configured firewall rules help:

- Restrict unnecessary incoming connections.
- Reduce exposure of database services.
- Control remote administration access.
- Prevent incoming HTTP connections.
- Permit encrypted HTTPS traffic.
- Establish a basic network access control policy.

## 11. Ethical Use Guidelines

- Configure firewalls only on systems you own or are authorised to administer.
- Do not interfere with other users' network connections.
- Review existing firewall policies before applying changes.
- Avoid disabling important security services.
- Protect remote administration services using strong authentication.
- Test network connectivity only within authorised environments.

## 12. Conclusion

This project provided practical experience with Linux firewall configuration using UFW.

Different firewall rules were created to allow SSH and HTTPS traffic while denying HTTP and MySQL traffic.

The project also demonstrated how Bash scripting can automate firewall configuration and how firewall status and network connectivity can be verified.

**Learning Outcomes:**

- Understood the role of firewalls in cybersecurity.
- Learned to install and configure UFW.
- Created allow and deny firewall rules.
- Practised firewall verification.
- Learned basic network connectivity testing.
- Automated firewall configuration using Bash.

---

**Internship:** OASIS INFOBYTE (OIBSIP)  
**Track:** Security Analyst  
**Task:** Basic Firewall Configuration with UFW