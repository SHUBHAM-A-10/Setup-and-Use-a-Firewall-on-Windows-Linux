# Run PowerShell as Administrator.
$ruleName = "Task4-Test-Block-Inbound-TCP-23"

$existing = Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue
if ($existing) {
    Write-Warning "The project rule already exists. No duplicate rule was created."
    $existing | Select-Object DisplayName, Enabled, Direction, Action | Format-Table -AutoSize
    return
}

New-NetFirewallRule `
    -DisplayName $ruleName `
    -Description "Temporary internship exercise rule: block inbound TCP port 23. Remove after testing." `
    -Direction Inbound `
    -Protocol TCP `
    -LocalPort 23 `
    -Action Block `
    -Profile Any `
    -Enabled True

Write-Host "`nCreated the temporary inbound TCP/23 block rule." -ForegroundColor Green
Get-NetFirewallRule -DisplayName $ruleName |
    Select-Object DisplayName, Enabled, Direction, Action, Profile |
    Format-Table -AutoSize
