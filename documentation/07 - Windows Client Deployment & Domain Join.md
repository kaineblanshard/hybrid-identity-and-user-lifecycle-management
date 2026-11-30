# 04 - Windows Client Deployment & Domain Join

## 1. Overview

I created a Windows 10 Pro virtual machine in TrueNAS to use as a client computer for my Active Directory lab.

The plan is to use it test domain user accounts, policies and permissions.

## 2. Virtual Machine Setup

- Computer name: CLIENT01
- Operating system: Windows 10 Pro
- Platform: TrueNAS virtual machine
- RAM: 4GB
- CPU: 2 vCPUs
- Storage: 64GB

## 3. Network Configuration

CLIENT01 was connected to the isolated lab network through the TrueNAS virtual bridge.

Network settings were configured to use:

- IP address: 10.10.10.20
- Default gateway: 10.10.10.1
- Preferred DNS: 10.10.10.10

DC01 was configured as the DNS server so CLIENT01 could locate the Active Directory domain controller.

## 4. Joining it to the domain

I configured CLIENT01 to use DC01 for DNS and joined it to the lab.practice domain.

The computer was successfully joined using domain administrator credentials and restarted to apply the changes.

## 5. Testing

After joining the domain, I tested connectivity and domain access.

Testing included:

- Confirming CLIENT01 could communicate with DC01.
- Using nltest /dsgetdc:lab.practice to locate the domain controller.
- Signing in using domain user accounts.
- Testing account lockout policies.
- Testing access to departmental shared folders.

## 6. Outcome

CLIENT01 successfully joined the `lab.practice` domain and is now used to test Active Directory users, group policies and file permissions.

This provides a client environment for carrying out realistic user support and troubleshooting exercises.
