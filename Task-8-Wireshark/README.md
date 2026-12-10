# Task 8: Network Traffic Analysis Using Wireshark

## OIBSIP – Cybersecurity Internship

### 1. Project Overview

This project focuses on analyzing network traffic using Wireshark, an open-source network protocol analyzer.

Wireshark captures and examines network packets to help understand network communication, identify unusual traffic patterns, and investigate potential security issues.

The practical exercise is performed on my own Ubuntu Linux system and authorized network traffic.

### 2. Objectives

- Understand network packet analysis.
- Capture live network traffic using Wireshark.
- Identify common network protocols.
- Analyze packet details and communication patterns.
- Understand how packet analysis supports cybersecurity monitoring.
- Identify potentially suspicious network activity.

### 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Ubuntu Linux | Operating system |
| Wireshark | Network protocol analyzer |
| Terminal | Command-line operations |
| Tshark | Command-line packet analysis |

### 4. Environment

- Operating System: Ubuntu Linux
- Network Analyzer: Wireshark
- Analysis Type: Network traffic monitoring
- Network Interface: To be documented from the actual capture

### 5. Installation

Update the package repository:

```bash
sudo apt update
```

Install Wireshark:

```bash
sudo apt install wireshark -y
```

Verify installation:

```bash
wireshark --version
```

### 6. Network Interface Identification

List available network interfaces:

```bash
ip a
```

Alternatively:

```bash
tshark -D
```

Select an appropriate active network interface for packet capture.

### 7. Network Traffic Capture

Launch Wireshark:

```bash
wireshark
```

Select the active network interface and start capturing authorized network traffic.

Alternatively, use Tshark:

```bash
sudo tshark -i <interface> -w network_capture.pcapng
```

Replace `<interface>` with the actual interface name.

Stop the capture using Ctrl+C.

### 8. Packet Analysis

Use Wireshark display filters to examine different types of traffic:

**DNS traffic:**

```text
dns
```

**TCP traffic:**

```text
tcp
```

**HTTP traffic:**

```text
http
```

**TLS traffic:**

```text
tls
```

**ICMP traffic:**

```text
icmp
```

These filters help isolate specific protocols for analysis.

### 9. Observations and Findings

The captured packets should be examined for:

- Source and destination IP addresses.
- Communication protocols.
- Source and destination ports.
- Packet sizes and timestamps.
- DNS queries and responses.
- TCP connection behavior.
- Unusual or unexpected communication patterns.

Actual observations must be added based on the captured network traffic.

### 10. Security Recommendations

1. Use encrypted protocols such as HTTPS and SSH.
2. Avoid transmitting sensitive information over unencrypted connections.
3. Monitor unusual network communication.
4. Investigate unexpected connections and repeated connection attempts.
5. Use firewalls to restrict unnecessary network access.
6. Review network traffic periodically.
7. Protect packet capture files because they may contain sensitive information.



### 11. Learning Outcomes

Through this task, I learned:

- How to install and use Wireshark.
- How network packet capturing works.
- How to identify common network protocols.
- How to apply display filters.
- How to inspect packet headers and communication details.
- How network traffic analysis supports security monitoring and incident investigation.

### 12. Conclusion

This task provided practical experience in network traffic analysis using Wireshark. Capturing and examining network packets helped me understand network communication, common protocols, and the importance of monitoring network activity for cybersecurity purposes.

---

**Internship:** OIBSIP Cybersecurity Internship  
**Task:** Task 8 – Network Traffic Analysis Using Wireshark  
**Platform:** Ubuntu Linux