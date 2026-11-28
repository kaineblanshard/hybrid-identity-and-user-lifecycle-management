# 02 - Active Directory Deployment & Validation

## 1. Overview

I installed Active Directory Domain Services (AD DS)
on my Windows Server 2022 virtual machine running
within TrueNAS.

I then promoted the server to a domain controller
and created the 'lab.practice' domain.

## 2. Domain Setup

The following configuration was used:

- Server name: DC01
- Operating system: Windows Server 2022
- Domain: lab.practice
- Domain services: Active Directory Domain Services
- DNS: Active Directory DNS
- IP address: 10.10.10.10
- Network: Isolated virtual bridge

## 3. Testing and Validation

After setting up the domain controller, I used
PowerShell to check that Active Directory was
working correctly.

I used the following commands:

Check domain information-

Get-ADDomain


check forest information-

Get-ADForest

Check essential services-

Get-Service NTDS,DNS,Netlogon,KDC


Run domain controller diagnostics

dcdiag


## 4. Results

The checks completed successfully.

- Domain and forest information displayed correctly.
- Essential Active Directory services were running.
- Domain controller diagnostic checks completed successfully.

## 5. Network Configuration

DC01 was connected to an isolated virtual bridge
within TrueNAS.

This keeps the lab separate from my home network


## 6. Outcome

The Windows Server 2022 virtual machine is now
running as a domain controller for 'lab.practice'.

Active Directory and DNS are working correctly,
providing the foundation for creating users,
organising accounts and managing permissions.
