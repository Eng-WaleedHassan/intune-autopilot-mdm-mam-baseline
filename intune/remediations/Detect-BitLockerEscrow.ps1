<#
.SYNOPSIS
    Intune Proactive Remediation Detection: checks OS volume BitLocker protection and recovery protector.
#>
try {
    $vol = Get-BitLockerVolume -MountPoint $env:SystemDrive -ErrorAction Stop
    $recoveryKey = $vol.KeyProtector | Where-Object { $_.KeyProtectorType -eq 'RecoveryPassword' }

    if ($vol.ProtectionStatus -eq 'On' -and $null -ne $recoveryKey) {
        Write-Output "Compliant: BitLocker is ON with RecoveryPassword protector."
        exit 0
    }
    else {
        Write-Output "Non-Compliant: ProtectionStatus=$($vol.ProtectionStatus), RecoveryProtectorPresent=$($null -ne $recoveryKey)"
        exit 1
    }
}
catch {
    Write-Error "Detection failed: $($_.Exception.Message)"
    exit 1
}
