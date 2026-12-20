
# INC-001 - Windows Authentication Investigation

## Incident Overview

| Attribute | Details |
|---|---|
| Incident ID | INC-001 |
| Investigation Date | December 19, 2026 |
| Category | Authentication Activity |
| Environment | Windows Home Lab |
| Target Account | labuser01 |
| Detection Method | Manual Log Analysis |
| Tools | Event Viewer, PowerShell |
| Severity | Low |
| Primary Scenario Status | Closed |

## Executive Summary

Investigated multiple failed authentication attempts followed by a successful login to identify potentially suspicious authentication patterns within a controlled Windows virtual environment.

## Authentication Timeline

| Timestamp | Event ID | Source IP | Logon Type | Result |
|---|---|---|---|---|
| 21:43:19 | 4625 | 127.0.0.1 | 2 | Failure |
| 21:43:32 | 4625 | 127.0.0.1 | 2 | Failure |
| 21:43:37 | 4625 | 127.0.0.1 | 2 | Failure |
| 21:43:57 | 4624 | 127.0.0.1 | 2 | Success |
| 21:49:16 | 4625 | Not recorded | 2 | Failure |

## Technical Findings

- Four failed authentication events were identified.
- One successful authentication event was recorded.
- Three consecutive failures preceded successful authentication within 38 seconds.
- Logon Type 2 indicates interactive authentication.
- The loopback address 127.0.0.1 indicates local authentication activity.
- The observed failure sub-status 0xC000006A indicates an incorrect password.

## Additional Observation

A subsequent failed authentication event occurred at 21:49:16.

Its relationship to the original simulation could not be established using the available evidence.

## MITRE ATT&CK Mapping

| Attribute | Details |
|---|---|
| Tactic | Credential Access |
| Technique | Brute Force |
| Technique ID | T1110 |
| Potential Sub-technique | Password Guessing - T1110.001 |

This mapping describes a potential detection pattern and does not establish that an actual attack occurred.

## Incident Classification

The initial authentication sequence was classified as benign activity because it was intentionally generated within a controlled laboratory environment.

- Confirmed compromise: None established
- Escalation: Not required for the controlled scenario
- Additional failed authentication: Unverified

## Lessons Learned

Repeated authentication failures followed by a successful login can indicate suspicious activity, but additional investigation is required before confirming malicious behavior.

Event correlation, authentication context, source information, and timestamp analysis are essential for accurate incident classification.
