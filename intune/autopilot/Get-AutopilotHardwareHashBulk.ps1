<#
.SYNOPSIS
    Extracts the 4K Windows Autopilot Hardware Hash and appends it to a CSV ready for Intune import.
.NOTES
    Author: Waleed Abdel Wanis Hassan (Eng-WaleedHassan)
#>
[CmdletBinding()]
param(
    [string]$GroupTag = "CORP-WIN11-STANDARD",
    [string]$OutputCsv = "./AutopilotHashes.csv"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$session = New-CimSession
try {
    $serial = (Get-CimInstance -CimSession $session -ClassName Win32_BIOS).SerialNumber.Trim()
    $devDetail = Get-CimInstance -CimSession $session -Namespace root/cimv2/mdm/dmmap -ClassName MDM_DevDetail_Ext01 -Filter "InstanceID='Ext' AND ParentID='./DevDetail'"

    if (-not $devDetail -or -not $devDetail.DeviceHardwareData) {
        throw "Unable to retrieve MDM_DevDetail_Ext01 hardware hash. Ensure script runs elevated on Windows 10/11."
    }

    $row = [PSCustomObject]@{
        'Device Serial Number' = $serial
        'Windows Product ID'   = ''
        'Hardware Hash'        = $devDetail.DeviceHardwareData
        'Group Tag'            = $GroupTag
    }

    $row | Export-Csv -Path $OutputCsv -Append -NoTypeInformation -Encoding ASCII
    Write-Output "Captured Autopilot hash for serial '$serial' with GroupTag '$GroupTag' -> $OutputCsv"
}
finally {
    Remove-CimSession -CimSession $session
}
