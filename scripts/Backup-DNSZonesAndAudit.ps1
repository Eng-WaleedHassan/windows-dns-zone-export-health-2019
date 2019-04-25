# Backup primary DNS zones and check forwarders
Import-Module DnsServer
Get-DnsServerZone | Where-Object { -not $_.IsAutoCreated } | Select-Object ZoneName, ZoneType, IsDsIntegrated | Format-Table -AutoSize
Get-DnsServerForwarder | Select-Object -ExpandProperty IPAddress
