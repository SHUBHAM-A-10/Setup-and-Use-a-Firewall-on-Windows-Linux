# Task 4 – Setup and Use a Firewall on Windows

**Cyber Security Internship | Windows 11 implementation**

## Objective
Configure and test basic Windows Firewall rules to allow or block network traffic.

This repository follows the supplied Task 4 PDF: inspect existing rules, create a rule blocking inbound TCP port 23 (Telnet), test the rule, remove the temporary test rule, document the commands/GUI steps, and explain how a firewall filters traffic.

## Requirements
- Windows 10/11
- PowerShell (Run as Administrator for rule changes)
- Windows Defender Firewall enabled
- No paid tools required

## Safety notes
- This project creates a narrowly scoped **inbound TCP port 23 block rule** and then removes that exact rule.
- It does not disable Windows Firewall.
- Run the cleanup script even if the test does not behave as expected.
- Do not expose port 23 to the internet. Only test against a machine/network you own or are authorized to assess.
- A local connection test may report failure because no Telnet service is listening. That alone does **not** prove the firewall blocked it. Use the firewall rule state and, if available, a second authorized machine for a stronger test.

## Repository contents
| File | Purpose |
|---|---|
| `scripts/01-inspect-firewall.ps1` | Shows firewall profiles and existing rules involving port 23 |
| `scripts/02-block-inbound-port23.ps1` | Creates the temporary inbound block rule |
| `scripts/03-test-port23.ps1` | Performs a local TCP connection test and reports the result |
| `scripts/04-remove-test-rule.ps1` | Removes only this project's test rule |
| `evidence/README.md` | What screenshots/evidence to capture |
| `report/RESULTS-TEMPLATE.md` | Fill-in report; do not claim results you did not observe |

## Steps

### 1. Clone or download this repository
```powershell
git clone https://github.com/YOUR-USERNAME/task4-windows-firewall.git
cd task4-windows-firewall
```
Or download the ZIP from GitHub and extract it.

### 2. Open PowerShell as Administrator
Search for **PowerShell**, right-click it, and select **Run as administrator**. Move to the extracted repository folder.

### 3. Inspect the current firewall configuration
```powershell
.\scripts\01-inspect-firewall.ps1
```
Record the profile status and any existing port 23 rules in `report/RESULTS-TEMPLATE.md`.

### 4. Create the temporary block rule
```powershell
.\scripts\02-block-inbound-port23.ps1
```
The script creates an enabled inbound TCP block rule named `Task4-Test-Block-Inbound-TCP-23`.

### 5. Test and record
```powershell
.\scripts\03-test-port23.ps1
```
The default test target is `127.0.0.1:23`. If you have a second computer you own or are authorized to test, you may run the script with that computer's IP address:
```powershell
.\scripts\03-test-port23.ps1 -TargetAddress "192.168.1.25"
```
Replace the example with the actual authorized target. The test uses a short timeout. A failed connection can mean either filtering or simply that no service is listening; document this limitation.

### 6. Remove the temporary rule
```powershell
.\scripts\04-remove-test-rule.ps1
```
Verify that the project rule is gone:
```powershell
Get-NetFirewallRule -DisplayName "Task4-Test-Block-Inbound-TCP-23" -ErrorAction SilentlyContinue
```
No output means the named rule was not found. Do not delete unrelated firewall rules.

### 7. Complete your report and capture evidence
Follow `evidence/README.md`. Enter only observed outputs in `report/RESULTS-TEMPLATE.md`.

## GUI alternative
1. Open **Windows Defender Firewall with Advanced Security** (`wf.msc`).
2. Select **Inbound Rules** → **New Rule…**.
3. Choose **Port** → **TCP** → Specific local ports: `23`.
4. Choose **Block the connection**.
5. Apply to the profiles appropriate for your test environment.
6. Name it `Task4-Test-Block-Inbound-TCP-23`.
7. After testing, locate that exact rule, right-click it, and choose **Delete**.

## How a firewall filters traffic
A firewall evaluates network traffic against rules such as direction (inbound/outbound), protocol (TCP/UDP), port, profile, and action (allow/block). Windows Defender Firewall is stateful: it tracks permitted connection state so response traffic for an allowed connection can be handled without a separate broad inbound allow rule.

## Interview questions – short answers
1. **What is a firewall?** A security control that allows or blocks network traffic according to configured rules.
2. **Stateful vs stateless?** A stateful firewall tracks connection state; a stateless filter evaluates packets individually against rules.
3. **Inbound vs outbound rules?** Inbound rules govern traffic arriving at the computer; outbound rules govern traffic leaving it.
4. **How does UFW simplify management?** UFW provides a simpler command-line interface for managing Linux Netfilter firewall rules.
5. **Why block port 23?** Port 23 is commonly associated with Telnet, which does not encrypt credentials or session data.
6. **Common firewall mistakes?** Overly broad allow rules, leaving unused ports open, wrong profiles/directions, duplicate/conflicting rules, and failing to verify changes.
7. **How does a firewall improve security?** It reduces unwanted network exposure and restricts traffic to approved services.
8. **What is NAT?** Network Address Translation rewrites IP address information as traffic passes through a router/firewall; it is distinct from a firewall's filtering function.

## Cleanup
Run `.\scripts\04-remove-test-rule.ps1` after testing. Confirm the rule no longer exists. If you created a rule manually in the GUI, delete only the rule with the exact project name.

## Submission checklist
- [ ] Repository is public (or shared as required by the internship)
- [ ] README reviewed
- [ ] Results template filled with real observations
- [ ] Screenshots added under `evidence/`
- [ ] Temporary test rule removed
- [ ] GitHub repository URL submitted through the internship submission link

**Important:** This repository contains procedures and a blank report template, not fabricated scan/test results. Add your own screenshots and observed results before submission.
