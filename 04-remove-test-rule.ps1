# Run PowerShell as Administrator.
$ruleName = "Task4-Test-Block-Inbound-TCP-23"
$rule = Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue

if ($rule) {
    $rule | Remove-NetFirewallRule
    Write-Host "Removed the project test rule: $ruleName" -ForegroundColor Green
} else {
    Write-Host "Project test rule was not present; nothing was removed."
}

$remaining = Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue
if ($remaining) {
    Write-Warning "A rule with the project name still exists. Verify manually."
} else {
    Write-Host "Verification: project test rule is absent." -ForegroundColor Green
}
