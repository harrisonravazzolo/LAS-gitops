# Set DNS to Cloudflare (1.1.1.1) on all active Ethernet and Wi-Fi adapters.
# Skips loopback, virtual, and tunnel adapters.

$adapters = Get-NetAdapter | Where-Object {
    $_.Status -eq 'Up' -and
    $_.InterfaceDescription -notmatch 'Loopback|Virtual|Hyper-V|VMware|VPN|Tunnel|Bluetooth'
}

foreach ($adapter in $adapters) {
    Set-DnsClientServerAddress -InterfaceIndex $adapter.InterfaceIndex -ServerAddresses '1.1.1.1', '1.0.0.1'
    Write-Host "Set DNS on $($adapter.Name) ($($adapter.InterfaceDescription)) to 1.1.1.1, 1.0.0.1"
}

if (-not $adapters) {
    Write-Host "No active adapters found to configure."
}
