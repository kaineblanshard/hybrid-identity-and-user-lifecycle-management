# PowerShell & Active Directory Administration

# Overview

Started learning PowerShell for day-to-day Active Directory administration. Practised using built-in help, understanding parameters, retrieving information and managing user accounts.

The aim was to become more comfortable carrying out common IT support and IAM tasks through PowerShell

#1. PowerShell Help & Commands

Practised using PowerShell's built-in help system to understand commands and their parameters.

Commands used:

powershell
Get-Help Get-ADUser
Get-Help Get-ADUser -Examples
Get-Help Get-ADUser -Full
Get-Command Get-ADUser -Syntax


Learned:
- How to use Get-Help to understand unfamiliar commands.
- How to find examples of commands.
- How to identify optional and mandatory parameters.
- How different parameter sets can change how a command is used.
- How to use positional parameters.

# 2. Retrieving Active Directory Information

Practised retrieving user information and searching Active Directory using different parameters.

Examples:

Get-ADUser -Identity "Adam White"

Get-ADUser -Filter *

Get-ADUser -Filter "Department -eq 'IT'"

Get-ADUser -Filter "Enabled -eq 'False'"

Learned:
- `-Identity` can be used to find a specific AD account.
- `-Filter` searches for accounts matching certain conditions.
- `*` acts as a wildcard.
- `-eq` checks whether a value equals something.

Also practised using `Get-Member` to inspect the properties and methods available on returned objects.

powershell
Get-ADUser -Filter * | Get-Member
```

# 3. Exporting Information to CSV

Practised exporting PowerShell command output into CSV files.

powershell
Get-Process | Export-Csv "C:\PowerShell Practice.csv" -NoTypeInformation


Also looked at:
- Using the pipeline (`|`) to pass information between commands.
- Using `-NoTypeInformation` to remove additional type metadata from exported CSV files.
- Using `Get-Location` to identify the current working directory.
- Exporting files directly into shared folders using UNC paths.

# 4. Active Directory User Creation

Practised creating new AD accounts using `New-ADUser`.

Worked through new starter scenarios involving:

- Creating user accounts.
- Setting first name and surname.
- Configuring SamAccountName and UserPrincipalName.
- Setting department and job title.
- Assigning an email address.
- Selecting the correct OU.
- Setting temporary passwords.
- Enabling accounts.
- Requiring a password change at next login.
- Adding users to the correct security groups.

Commands used:


New-ADUser
Set-ADAccountPassword
Enable-ADAccount
Set-ADUser
Add-ADGroupMember


Also practised using `Read-Host` to enter passwords securely.

$Password = Read-Host "Enter temporary password" -AsSecureString
```

# 5. Moving Users Between OUs

Practised moving existing user accounts between organisational units.


Move-ADObject


Used Distinguished Names to identify the correct OU locations.

Retrieved OU information using:

Get-ADOrganizationalUnit -Filter * |
Select-Object Name, DistinguishedName


Learned that group membership and OU location are separate parts of Active Directory.

# 6. Leaver Administration

Completed a practical leaver scenario involving an employee leaving the organisation.

Tasks completed:

- Disabled the user's AD account.
- Removed the user from their departmental security group.
- Moved the account into the Disabled_Objects OU.
- Verified the account status.
- Checked group membership and OU location.

Commands used:

Disable-ADAccount

Remove-ADGroupMember

Move-ADObject

Get-ADUser

Get-ADPrincipalGroupMembership


# 7. Department Transfers

Completed a department transfer scenario involving an employee moving from Finance to IT.

completed:

- Updated the Department attribute.
- Updated the Job Title attribute.
- Moved the user into the IT OU.
- Removed the user from Finance GG.
- Added the user to IT GG.
- Verified the updated account information and group membership.

Commands used:


Set-ADUser

Move-ADObject

Remove-ADGroupMember

Add-ADGroupMember

Get-ADUser


# 8. Verification & Troubleshooting

Throughout the exercises, practised checking changes 

Examples:


Get-ADUser -Identity "ewilson" -Properties Department,Title

Get-ADPrincipalGroupMembership -Identity "ewilson"

Get-ADUser -Identity "ewilson" | Select-Object Name,DistinguishedName

Get-ADOrganizationalUnit -Filter *
