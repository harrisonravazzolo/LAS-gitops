# Enforce BitLocker startup PIN by configuring the Group Policy registry keys
# that require additional authentication (TPM + PIN) at startup.
#
# Equivalent Group Policy:
#   Computer Configuration > Administrative Templates >
#   Windows Components > BitLocker Drive Encryption >
#   Operating System Drives > Require additional authentication at startup
#     - Configure TPM startup PIN: Require startup PIN with TPM
#
# Registry path: HKLM\SOFTWARE\Policies\Microsoft\FVE
#   UseAdvancedStartup = 1  (enable additional authentication at startup)
#   UseTPMPIN           = 1  (require startup PIN with TPM)
#
# After these keys are set, Windows will prompt the user to configure a
# startup PIN at the next reboot. BitLocker encryption must already be
# enabled (Fleet's enable_disk_encryption handles this).

$RegPath = "HKLM:\SOFTWARE\Policies\Microsoft\FVE"

if (-not (Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Require additional authentication at startup (parent setting)
Set-ItemProperty -Path $RegPath -Name "UseAdvancedStartup" -Value 1 -Type DWord

# Require startup PIN with TPM (1 = require, 2 = allow, 0 = disallow)
Set-ItemProperty -Path $RegPath -Name "UseTPMPIN" -Value 1 -Type DWord

Write-Host "BitLocker startup PIN policy applied. User will be prompted to set a PIN at next reboot."
