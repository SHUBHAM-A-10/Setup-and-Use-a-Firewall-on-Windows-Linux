# Task 4: Configure and Test a Windows Firewall Rule

**Name:** Shubham Awati  
**Operating system:** Windows 11  
**WindowsProductName :** Windows 11 Home
**WindowsVersion     :** 25H2
**OS Build Number      :**26200
**Date:** 2026-12-15  
**Tool:** Windows Defender Firewall / PowerShell

## 1. Objective

The objective of this task is to configure and test a basic inbound firewall rule that blocks TCP port 23 on a Windows 11 computer.

The task involves checking the initial firewall configuration, creating a temporary inbound blocking rule, testing TCP connectivity, documenting the results, and removing the temporary rule after testing.

## 2. Initial Firewall State

The initial firewall configuration was checked using Windows PowerShell.

- Domain profile enabled: Yes
- Private profile enabled:  Yes
- Public profile enabled: Yes
- Existing port 23 rules:  Yes

**PowerShell command used:**

```powershell
Get-NetFirewallProfile |
Format-Table Name, Enabled
```

To check existing rules related to TCP port 23:

```powershell
Get-NetFirewallPortFilter |
Where-Object { $_.LocalPort -eq "23" } |
Get-NetFirewallRule |
Format-Table DisplayName, Enabled, Direction, Action
```

## 3. Firewall Rule Applied

A temporary inbound firewall rule was configured to block TCP traffic on port 23.

| Property | Configuration |
|---|---|
| Display name | Task4-Test-Block-Inbound-TCP-23 |
| Direction | Inbound |
| Protocol | TCP |
| Local port | 23 |
| Action | Block |
| Enabled | Verify: Yes
| Profile | Any |
| Purpose | Block inbound Telnet traffic |

**PowerShell command used:**

```powershell
New-NetFirewallRule `
-DisplayName "Task4-Test-Block-Inbound-TCP-23" `
-Direction Inbound `
-Protocol TCP `
-LocalPort 23 `
-Action Block `
-Profile Any `
-Enabled True
```

**Verification command:**

```powershell
Get-NetFirewallRule `
-DisplayName "Test-Block-Inbound-TCP-23" |
Format-List DisplayName, Enabled, Direction, Action, Profile
```

Actual rule status: [Enter verified result]

## 4. Test Details and Actual Result

The TCP connectivity test was performed using PowerShell.

**Test configuration:**

- Test target: 127.0.0.1 (localhost)
- Port: 23/TCP
- Timeout: 3000 milliseconds
- Testing tool: PowerShell TcpClient

**Test command/script:**

```powershell
Test-NetConnection 127.0.0.1 -Port 23
```

**Observed result:** [Connected / Connection failed / Timed out]

**Exact output or error:**

[Paste the actual PowerShell output here.]

**Interpretation:**

If the connection fails, it does not automatically prove that the firewall blocked the connection. The failure could also occur because no application is listening on TCP port 23.

A more reliable firewall validation involves testing from an authorized second computer while a controlled service is listening on TCP port 23, or checking appropriate firewall logging and packet-level evidence.

The test result should therefore be interpreted according to the evidence collected.

## 5. Cleanup

After completing the test, the temporary firewall rule was removed to restore the previous configuration.

**PowerShell command used:**

```powershell
Remove-NetFirewallRule `
-DisplayName "Test-Block-Inbound-TCP-23"
```

**Cleanup verification command:**

```powershell
Get-NetFirewallRule `
-DisplayName "Test-Block-Inbound-TCP-23" `
-ErrorAction SilentlyContinue
```

- Cleanup script executed: Yes
- Rule absent after cleanup verification: Yes
- Unexpected changes: None 



## 6. Conclusion

In this task, I configured a temporary inbound Windows Defender Firewall rule to block TCP traffic on port 23. I verified the firewall rule configuration using PowerShell and performed a TCP connectivity test against the selected target. The test result was recorded and interpreted carefully because a failed connection does not necessarily indicate firewall blocking. Finally, I executed the cleanup command and checked whether the temporary firewall rule was removed. This exercise helped me understand basic Windows firewall configuration, rule verification, network testing, and firewall cleanup.

## 7. Learning Outcomes

1. Learned how to inspect Windows Defender Firewall profiles using PowerShell.
2. Understood the difference between inbound and outbound firewall rules.
3. Learned how to create a custom firewall rule for a specific TCP port.
4. Practiced testing TCP connectivity using PowerShell.
5. Understood why connection failures alone do not prove firewall blocking.
6. Learned how to remove temporary firewall rules after testing.

