param(
    [string]$TargetHost = "8.8.8.8",
    [string]$DnsTestName = "google.com"
)

Write-Host "=== L1 HÁLÓZATI DIAGNOSZTIKA ===" -ForegroundColor Cyan
Write-Host "Időpont: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host "Gépnév:  $env:COMPUTERNAME"

Write-Host "`n--- IP és átjáró (aktív adapterek) ---" -ForegroundColor Yellow
Get-NetIPConfiguration | Where-Object { $_.IPv4Address -ne $null } |
    Select-Object InterfaceAlias, @{Name="IPv4";Expression={$_.IPv4Address.IPAddress}}, @{Name="Gateway";Expression={$_.IPv4DefaultGateway.NextHop}}, @{Name="DNS";Expression={$_.DNSServer.ServerAddresses -join ", "}} |
    Format-Table -AutoSize

Write-Host "--- Ping teszt ($TargetHost) ---" -ForegroundColor Yellow
Test-Connection -ComputerName $TargetHost -Count 2 -Quiet

Write-Host "--- DNS névfeloldás ($DnsTestName) ---" -ForegroundColor Yellow
try {
    Resolve-DnsName -Name $DnsTestName -ErrorAction Stop |
        Select-Object -First 3 Name, Type, IPAddress |
        Format-Table -AutoSize
} catch {
    Write-Host "DNS hiba: $($_.Exception.Message)" -ForegroundColor Red
}
