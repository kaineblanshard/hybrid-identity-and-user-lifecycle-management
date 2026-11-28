# Connecting Active Directory to Microsoft Entra ID

## Project Overview

After deploying my on-premises Active Directory environment, I moved on to connecting it to Microsoft Entra ID to create a basic hybrid identity environment.

The aim was to synchronise users from my local Active Directory domain into Microsoft Entra ID, allowing me to manage identities across both environments.

I used Microsoft Entra Connect Sync to establish the connection.

## What I Did

- Installed Microsoft Entra Connect Sync on my Windows Server 2022 domain controller (DC01).
- Connected my existing Active Directory forest to my Microsoft Entra tenant.
- Created a new Global Administrator account in Entra ID for the cloud connection.
- Used my domain administrator credentials to configure the Active Directory connection.
- Selected Express Settings during installation.
- Used my verified custom domain (`kbtechnology.uk`) for user sign-in names.
- Completed the synchronisation which didn't have any errors in Synchronization Service Manager

## Troubleshooting and Issues

The setup didn't really go to plan initially, and I encountered a few issues along the way.

### Connecting to the wrong Entra tenant

Initially, I had been working with two separate Microsoft Entra tenants without realising they were different directories.

One was associated with my personal Microsoft account and had my Microsoft Entra ID P2 licence. The other was the original tenant I had been using inside my virtual machine.

Although both tenants had my custom domain added, they contained different users and had different tenant ID's

This meant I had initially configured Entra Connect against the wrong tenant.

I identified the issue by comparing the accounts, tenant information and available licences.

### Synchronisation permission errors

During my earlier attempts, I encountered error 8344 in Synchronization Service Manager.

The error reported insufficient access rights when Entra Connect attempted to perform an operation against Active Directory.

I investigated the connector account permissions and used the Entra Connect configuration tools to configure the required permissions.

I also discovered that inheritance was disabled on the service account I had originally created, I enabled this and after a sync cycle there was less errors and mostly the issue seemed resolved, just not on the correct tenant. 

### Reinstalling Entra Connect

Rather than continue troubleshooting a configuration connected to the wrong tenant, I decided to remove the existing Entra Connect installation and start again.

I installed Entra Connect again, this time making sure I authenticated against the correct Entra tenant containing my P2 licence.

This resolved the tenant mismatch and allowed me to complete the initial synchronisation successfully.

## Monitoring Synchronisation

I used Synchronization Service Manager to monitor the synchronisation

This allowed me to inspect the different stages of synchronisation and check whether any errors had occurred.

I became familiar with:

- The Operations tab.
- Import operations.
- Synchronisation operations.
- Export operations.
- The Active Directory and Entra ID connectors.
- Checking for permission errors and failed exports.

After the successful installation, I checked the Operations tab and confirmed that synchronisation was completing without errors.

## Verifying the Results

I checked the Microsoft Entra admin centre and confirmed that my Active Directory users were appearing in the correct tenant.

I also checked individual user properties to confirm that:

- Users were showing as synchronised from on-premises Active Directory.
- The correct UPNs were being displayed.
- Entra recognised the accounts as synchronised identities.

For example, Sarah Jones appeared with the UPN:

`Sarah.Jones@kbtechnology.uk` whereas previously on my first attempt the incorrect UPN was showing even when I had changed it in AD

Her account also showed that on-premises synchronisation was enabled.

## What I Learned

This part of the project helped me understand how on-premises Active Directory connects with Microsoft Entra ID. I had learned a lot of the concepts in sc-300, but was able to understand it much more doing it practically. 

I gained practical experience with:

- Microsoft Entra Connect Sync.
- User synchronisation between Active Directory and Entra ID.
- UPN suffixes and verified custom domains.
- Service accounts and permissions.
- Troubleshooting synchronisation errors.
- Using Synchronization Service Manager to investigate failed operations.

One of the biggest lessons was understanding that having the same custom domain verified in two separate Entra tenants does not mean they share users or synchronisation.

I also learned the importance of checking which tenant I am connected to before configuring synchronisation. 

## Current Status

**Successfully configured.**

My on-premises Active Directory domain 'lab.practice' is now connected to my Microsoft Entra tenant with the P2 licence.

Initial synchronisation completed successfully, users are appearing in the correct tenant, and Synchronization Service Manager is reporting no errors.


