# Run PowerShell as Administrator for the most complete view.
Write-Host "`n=== Windows Firewall profiles ===" -ForegroundColor Cyan
Get-NetFirewallProfile |
    Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction |
    Format-Table -AutoSize

Write-Host "`n=== Existing firewall rules mentioning local port 23 ===" -ForegroundColor Cyan
$port23Rules = Get-NetFirewallRule -PolicyStore ActiveStore -ErrorAction SilentlyContinue |
    Get-NetFirewallPortFilter |
    Where-Object { $_.LocalPort -eq "23" }

if ($port23Rules) {
    $port23Rules | Format-List Protocol, LocalPort, RemotePort, InstanceID
} else {
    Write-Host "No active rule with LocalPort exactly equal to 23 was returned."
}

Write-Host "`n=== Project test rule (if it already exists) ===" -ForegroundColor Cyan
Get-NetFirewallRule -DisplayName "Task4-Test-Block-Inbound-TCP-23" -ErrorAction SilentlyContinue |
    Select-Object DisplayName, Enabled, Direction, Action, Profile |
    Format-Table -AutoSize
