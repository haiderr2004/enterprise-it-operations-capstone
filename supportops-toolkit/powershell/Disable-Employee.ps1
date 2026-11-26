<#
.SYNOPSIS
    Disables an Active Directory employee and removes department access.

.DESCRIPTION
    Locates an account, identifies managed department groups,
    disables the account, and removes IT or HR group membership.
    Supports -WhatIf testing before changes are made.

.EXAMPLE
    .\Disable-Employee.ps1 `
        -SamAccountName test.user `
        -Reason "Test offboarding" `
        -WhatIf
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z]+\.[a-z]+$')]
    [string]$SamAccountName,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Reason
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    $user = Get-ADUser `
        -Identity $SamAccountName `
        -Properties Enabled,MemberOf

    $managedGroups = @(
        "IT-Staff",
        "HR-Staff"
    )

    $userGroups = foreach ($groupName in $managedGroups) {
        $groupMembers = Get-ADGroupMember `
            -Identity $groupName

        if ($groupMembers.SamAccountName -contains $SamAccountName) {
            $groupName
        }
    }

    Write-Host "Account found: $($user.Name)" -ForegroundColor Cyan
    Write-Host "Current enabled state: $($user.Enabled)"
    Write-Host "Managed groups: $($userGroups -join ', ')"

    if ($WhatIfPreference) {
        Write-Host ""
        Write-Host "Validation passed. No changes will be made because -WhatIf was specified." `
            -ForegroundColor Yellow
        return
    }

    if ($PSCmdlet.ShouldProcess($SamAccountName, "Disable Active Directory account")) {
        Disable-ADAccount `
            -Identity $SamAccountName

        foreach ($groupName in $userGroups) {
            if ($PSCmdlet.ShouldProcess($groupName, "Remove employee membership")) {
                Remove-ADGroupMember `
                    -Identity $groupName `
                    -Members $SamAccountName `
                    -Confirm:$false
            }
        }

        Set-ADUser `
            -Identity $SamAccountName `
            -Description "Offboarded: $Reason"

        Write-Host ""
        Write-Host "Employee offboarding completed." -ForegroundColor Green
        Write-Host "Account disabled: $SamAccountName"
        Write-Host "Removed groups: $($userGroups -join ', ')"
        Write-Host "Reason: $Reason"
    }
}
catch {
    Write-Error "Offboarding failed: $($_.Exception.Message)"
    exit 1
}
