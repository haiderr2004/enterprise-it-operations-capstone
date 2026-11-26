<#
.SYNOPSIS
    Creates a new Active Directory employee and assigns department access.

.DESCRIPTION
    Validates the requested department, OU, security group, and username.
    Prompts for a temporary password without displaying or saving it.
    Supports -WhatIf testing before making changes.

.EXAMPLE
    .\New-Employee.ps1 `
        -GivenName Alice `
        -Surname Smith `
        -SamAccountName alice.smith `
        -Department IT `
        -WhatIf

.EXAMPLE
    .\New-Employee.ps1 `
        -GivenName Alice `
        -Surname Smith `
        -SamAccountName alice.smith `
        -Department IT
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$GivenName,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Surname,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z]+\.[a-z]+$')]
    [string]$SamAccountName,

    [Parameter(Mandatory = $true)]
    [ValidateSet("IT", "HR")]
    [string]$Department
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    $domain = Get-ADDomain

    $displayName = "$GivenName $Surname"
    $userPrincipalName = "$SamAccountName@$($domain.DNSRoot)"
    $targetOu = "OU=$Department,OU=HaiderCorp,$($domain.DistinguishedName)"
    $targetGroup = "$Department-Staff"

    Write-Host "Validating Active Directory targets..." -ForegroundColor Cyan

    Get-ADOrganizationalUnit `
        -Identity $targetOu `
        -ErrorAction Stop | Out-Null

    Get-ADGroup `
        -Identity $targetGroup `
        -ErrorAction Stop | Out-Null

    $existingUser = Get-ADUser `
        -Identity $SamAccountName `
        -ErrorAction SilentlyContinue

    if ($null -ne $existingUser) {
        throw "The account '$SamAccountName' already exists."
    }

    if ($WhatIfPreference) {
        Write-Host "Validation passed. No changes will be made because -WhatIf was specified." `
            -ForegroundColor Yellow
        return
    }

    $temporaryPassword = Read-Host `
        "Enter a temporary password for $displayName" `
        -AsSecureString

    if ($PSCmdlet.ShouldProcess($displayName, "Create Active Directory account")) {
        New-ADUser `
            -Name $displayName `
            -GivenName $GivenName `
            -Surname $Surname `
            -DisplayName $displayName `
            -SamAccountName $SamAccountName `
            -UserPrincipalName $userPrincipalName `
            -Path $targetOu `
            -AccountPassword $temporaryPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true

        Add-ADGroupMember `
            -Identity $targetGroup `
            -Members $SamAccountName

        Write-Host ""
        Write-Host "Employee account created successfully." -ForegroundColor Green
        Write-Host "Name: $displayName"
        Write-Host "Username: $SamAccountName"
        Write-Host "Department: $Department"
        Write-Host "OU: $targetOu"
        Write-Host "Group: $targetGroup"
        Write-Host "Password change required at first sign-in."
    }
}
catch {
    Write-Error "Onboarding failed: $($_.Exception.Message)"
    exit 1
}
