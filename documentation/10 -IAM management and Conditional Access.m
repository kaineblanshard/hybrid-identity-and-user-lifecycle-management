# 05 - Identity and Access Management

## Overview

 I practised managing user accounts and access permissions using Active Directory and Microsoft Entra ID.

I made an account in AD called Emma Wilson, changing departments and accessing different resources.

## 1. User Onboarding

- Created Emma Wilson in the Finance OU.
- Set her username and department.
- Configured a temporary password.
- Enabled the option to change the password at next logon.
- Added Emma to the `GG_Finance_Staff` security group.

The Finance group was nested inside `DL_Share_Finance_RW`.

I logged into the vm as Emma and confirmed she could access the Finance shared folder.

## 2. Employee Department Change

I moved the account from Finance to IT.

- Removed Emma from `GG_Finance_Staff`.
- Added her to `GG_IT_Support`.
- Updated her department in Active Directory.
- Signed out and back into the client machine to refresh her group memberships. User could not access Finance but was able to access IT shared files

## 3. Hybrid Identity – Entra Connect

I checked that Emma's account was synchronised from my on-premises Active Directory into Microsoft Entra ID

The account appeared in Entra ID and showed it was synced from AD
Her `GG_IT_Support` group membership was showing in Entra

## 4. Conditional Access

I created and tested Conditional Access policies in Microsoft Entra ID using the same account

### Blocking access

Created a policy called to block from accessing m365

Configured the policy to:

- Target Emma's account.
- Target Office 365.
- Use Block access as the grant control.

used Report-only mode to test the policy before enabling it.

After enabling the policy, I confirmed that Emma was blocked from accessing Office 365.

### Requiring MFA

I also created and tested a Conditional Access policy using the MFA grant control.

I set it to require multifactor authentication and checked that the MFA requirement worked during sign-in.

I could also see this in Entra sign in logs

