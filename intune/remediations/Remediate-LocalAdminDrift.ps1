<#
.SYNOPSIS
    Removes unauthorized local user accounts from the local Administrators group.
#>
try {
    $members = Get-LocalGroupMember -Group 'Administrators' -ErrorAction Stop
    foreach ($m in $members) {
        $shortName = $m.Name.Split('')[-1]
        if ($shortName -ne 'Administrator' -and $m.PrincipalSource -eq 'Local') {
            Remove-LocalGroupMember -Group 'Administrators' -Member $m.Name -ErrorAction Stop
            Write-Output "Removed unauthorized local admin: $($m.Name)"
        }
    }
    exit 0
}
catch {
    Write-Error $_.Exception.Message
    exit 1
}
