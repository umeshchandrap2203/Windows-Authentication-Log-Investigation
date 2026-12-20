
# Windows Authentication Log Investigation

## Project Overview

A hands-on cybersecurity home lab focused on investigating failed and successful Windows authentication events using Event Viewer and PowerShell.

## Objectives

- Configure and verify Windows security auditing.
- Analyze Windows authentication events.
- Investigate repeated failed login attempts.
- Correlate security events using PowerShell.
- Assess password and account lockout policies.
- Document security investigation findings.

## Lab Environment

| Component | Technology |
|---|---|
| Operating System | Windows |
| Environment | Virtual Machine |
| Monitoring Tool | Windows Event Viewer |
| Command-Line Tools | CMD, PowerShell |
| Log Source | Windows Security Logs |
| Test Account | labuser01 |

## Investigation Results

| Parameter | Finding |
|---|---|
| Failed Login Events | 4 |
| Successful Login Events | 1 |
| Consecutive Failures Before Success | 3 |
| Time Window | 38 seconds |
| Event IDs | 4624, 4625 |
| Logon Type | 2 - Interactive |
| Primary Classification | Benign - Controlled Simulation |
| Additional Failed Event | Cause unverified |

## Project Workflow

Windows VM → Account Configuration → Security Auditing → Authentication Simulation → Log Analysis → Event Correlation → Incident Reporting

## Project Documentation

- [Lab Setup](Lab-Setup.md)
- [Incident Investigation Report](Investigation-Report.md)
- [Security Recommendations](Security-Recommendations.md)
- [PowerShell Scripts](Scripts/)
- [Investigation Evidence](Evidence/)

## Skills Demonstrated

- Windows Security Administration
- Security Monitoring
- Authentication Analysis
- PowerShell Scripting
- Event Correlation
- Incident Investigation
- Security Policy Assessment
- Technical Documentation

## Disclaimer

This project was conducted within a personally controlled virtual environment for educational purposes. No production systems or confidential organizational information were involved.

