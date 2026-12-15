# Task 4 – Firewall Configuration and Testing Report

**Name:** [Your name]  
**Operating system:** Windows 11 [edition/build if known]  
**Date:** [YYYY-MM-DD]  
**Tool:** Windows Defender Firewall / PowerShell

## 1. Objective
Configure and test a basic inbound firewall rule that blocks TCP port 23, document the result, and remove the temporary rule.

## 2. Initial firewall state
- Domain profile enabled: [Yes/No]
- Private profile enabled: [Yes/No]
- Public profile enabled: [Yes/No]
- Existing port 23 rule(s): [Describe actual output, or state none were returned]

## 3. Rule applied
- Display name: `Task4-Test-Block-Inbound-TCP-23`
- Direction: Inbound
- Protocol: TCP
- Local port: 23
- Action: Block
- Enabled: [Yes/No – verify from output]
- Profile: Any (as configured by the script)

## 4. Test details and actual result
- Test target: [127.0.0.1 or authorized second machine IP]
- Port: 23/TCP
- Observed result: [Connected / Connection failed / Timed out]
- Exact output or error: [Paste actual output]
- Interpretation: [Explain cautiously. A failed connection may mean no service is listening, not necessarily that the firewall blocked it.]

## 5. Cleanup
- Cleanup script executed: [Yes/No]
- Rule absent after cleanup verification: [Yes/No]
- Any unexpected changes: [Describe]

## 6. Screenshots
- Initial firewall state: [filename]
- Rule created: [filename]
- Test result: [filename]
- Rule removed: [filename]

## 7. Conclusion
[Write 3–5 sentences based on what you actually observed. Explain what the rule was configured to do, what the test showed, and confirm whether the temporary rule was removed.]

## 8. Learning
A firewall filters traffic using rules that can consider direction, protocol, port, profile, and action. Inbound rules control traffic arriving at the host; outbound rules control traffic leaving it. Blocking Telnet's conventional TCP port 23 can reduce exposure to an unencrypted remote-login service.
