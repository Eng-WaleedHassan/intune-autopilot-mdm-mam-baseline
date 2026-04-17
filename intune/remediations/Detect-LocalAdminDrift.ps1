<#
.SYNOPSIS
    Detects unauthorized accounts added to the local Administrators group on Intune-managed workstations.
#>
$allowedExact = @(
    'Administrator',
    'AzureAD\GlobalAdminRole',
    'AzureAD\DeviceAdminRole'
)

try {
    $members = Get-LocalGroupMember -Group 'Administrators' -ErrorAction Stop
    $unauthorized = foreach ($m in $members) {
        $shortName = $m.Name.Split('')[-1]
        if ($m.Name -notin $allowedExact -and $shortName -ne 'Administrator' -and $m.PrincipalSource -ne 'AzureAD') {
            $m.Name
        }
    }

    if (@($unauthorized).Count -gt 0) {
        Write-Output "Drift detected. Unauthorized local admins: $($unauthorized -join ', ')"
        exit 1
    }
    Write-Output "Compliant: No unauthorized local Administrators detected."
    exit 0
}
catch {
    Write-Error $_.Exception.Message
    exit 1
}
