<img width="1661" height="370" alt="image" src="https://github.com/user-attachments/assets/a4046229-bd3d-444a-86c4-fb9b15abe026" /># Firewall Configuration and Testing Report

**Name:** Shubham Awati 
**Operating System:** Windows 11  
**Date:** 2026-12-15  
**Tool:** Windows Defender Firewall / PowerShell

## 1. Objective

The objective of this task was to configure and test a basic inbound firewall rule on Windows 11. The task involved inspecting existing firewall rules, creating a rule to block inbound TCP traffic on port 23 (Telnet), testing connectivity, and removing the temporary rule after testing.

## 2. Initial Firewall State

- Domain profile enabled:Yes (True)
- Private profile enabled: Yes (True)
- Public profile enabled: Yes (True)
- Existing port 23 rules:No existing rules matching local port 23 were returned.


**Command used to inspect firewall profiles:**
```powershell
Get-NetFirewallProfile
```

**Command used to inspect port 23 rules:**
```powershell
Get-NetFirewallRule -PolicyStore ActiveStore |
Get-NetFirewallPortFilter |
Where-Object {$_.LocalPort -eq "23"}
```

## 3. Firewall Rule Configuration

The following temporary firewall rule was prepared for the practical:

- Display Name: `Test-Block-Inbound-TCP-23`
- Direction: Inbound
- Protocol: TCP
- Local Port: 23
- Action: Block
- Enabled: Yes (as configured by the creation script)
- Profile: Any

**PowerShell command:**
```powershell
New-NetFirewallRule `
-DisplayName "Test-Block-Inbound-TCP-23" `
-Direction Inbound `
-Protocol TCP `
-LocalPort 23 `
-Action Block `
-Profile Any `
-Enabled True
```

The rule is designed to block incoming TCP connections to port 23.

## 4. Firewall Testing

**Test target:** 127.0.0.1 (localhost)  
**Port:** 23/TCP  
**Test status:** completed  
**Observed result:** Connection unsuccessful (TcpTestSucceeded: False). 
**Exact output:** TcpTestSucceeded : False

The connectivity test is performed using PowerShell:

```powershell
Test-NetConnection 127.0.0.1 -Port 23
```

A failed connection does not necessarily prove that the firewall blocked the connection. It may also indicate that no service is listening on port 23.

Therefore, the actual test output must be recorded before confirming the firewall's filtering effectiveness.

## 5. Cleanup

The temporary firewall rule is designed to be removed after testing.

**Cleanup command:**
```powershell
Remove-NetFirewallRule `
-DisplayName "Test-Block-Inbound-TCP-23"
```

Verification command:

```powershell
Get-NetFirewallRule -DisplayName "Test-Block-Inbound-TCP-23" -ErrorAction SilentlyContinue
```

- Cleanup script executed: Yes
- Rule absent after cleanup: Yes
- Unexpected changes: None observed
## 6. Screenshots

The following screenshots should be captured from the actual Windows 11 system:

1. `01-firewall-profiles.png` – Initial firewall profile configuration.
2. `02-block-rule-created.png` – Successfully created inbound TCP port 23 block rule.
3. `03-connection-test.png` – Actual port 23 connectivity test result.
4. `04-rule-removed.png` – Confirmation that the temporary firewall rule was removed.

## 7. Conclusion

This practical demonstrates the basic configuration and management of Windows Defender Firewall using PowerShell. An inbound firewall rule was prepared to block TCP traffic on port 23, which is commonly associated with the Telnet service. The connectivity test and cleanup must be verified on the Windows 11 computer to establish the actual outcome. This exercise demonstrates how firewall rules can help reduce unnecessary network exposure and improve system security.

## 8. Learning

During this task, I learned that a firewall is an important security mechanism used to monitor and control incoming and outgoing network traffic.

I learned the following concepts:

- Inbound rules control network traffic entering a computer.
- Outbound rules control network traffic leaving a computer.
- TCP port 23 is commonly associated with Telnet.
- Blocking unnecessary ports can reduce security risks.
- Windows Defender Firewall can be managed using PowerShell.
- Firewall rules should be tested and verified after configuration.
- Temporary firewall rules should be removed after testing.

