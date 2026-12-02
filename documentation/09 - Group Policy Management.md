# 04 - Group Policy Management

## 1. Overview

In this part of my lab, I worked with Group Policy Management on my Windows Server 2022 domain controller (DC01).

The aim was to learn how Group Policy can be used to apply settings to domain users and how to check and troubleshoot policies when they don't work 

## 2. Creating a Group Policy

I created a new Group Policy Object and linked it to my IT OU.

I configured a policy to prevent users from accessing Control Panel and PC settings.

Policy used:
- User Configuration
- Policies
- Administrative Templates
- Control Panel
- Prohibit access to Control Panel and PC settings

I enabled the policy and tested it by logging into CLIENT01 using my test IT account

The restriction worked as expected.

## 3. Testing Group Policy

I also tested the policy using Sarah's account, which is in the Sales OU.

Sarah could still access Control Panel, confirming that the policy was only applying to the OU I applied it to

I used the following command to refresh Group Policy:

cmd prompt-
gpupdate /force


I then used this gpresult /r to check which policies had been applied:


## 4. Group Policy Security Filtering

I then looked at Security Filtering to understand how a GPO can be applied to specific security groups rather than all users.

I used my existing GG_IT_Support security group.

After changing the filtering settings, Adam stopped receiving the policy.

I investigated this and found that the GPO also needed Read permissions for Authenticated Users.

I changed the permissions so that:

- Authenticated Users had Read permission.
- GG_IT_Support had Read and Apply Group Policy permissions.

I ran gpupdate /force again so the policy applied successfully.

## 5. Group Policy Inheritance

I created a separate OU called GPO_Troubleshooting with a child OU called Blocked_Users.

I created a test user called gpo.test and linked the Control Panel restriction to the parent OU.

I logged into CLIENT01 using the test account and confirmed that the policy was applied.

I then enabled Block Inheritance on the child OU.

After refreshing Group Policy, the parent policy was no longer applied to the test user and they could access control panel again

I also looked at the Enforced setting on the gpo and enabled this to see how it overrides block inheritance

## 6. Group Policy Troubleshooting

I used the Group Policy Results Wizard in Group Policy Management to check which policies were being applied to my test account.

This gave me a better understanding of how to investigate Group Policy issues and check why a policy might not be applying.

This gave me more experience with managing domain users and troubleshooting access and policy issues in an AD
