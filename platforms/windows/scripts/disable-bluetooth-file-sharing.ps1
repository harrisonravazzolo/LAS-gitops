# Disable Bluetooth file sharing (OBEX Object Push Profile) on Windows.
# Sets the AllowOBEXProtocol Group Policy registry value to 0, which prevents
# Windows from accepting or initiating file transfers over Bluetooth.
#
# This is equivalent to disabling:
#   Computer Configuration > Administrative Templates >
#   Windows Components > Bluetooth > Allow Bluetooth Device File Transfer

$RegPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Bluetooth"

if (-not (Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

Set-ItemProperty -Path $RegPath -Name "AllowOBEXProtocol" -Value 0 -Type DWord

Write-Host "Bluetooth file sharing disabled."
