
# Lab Setup and Configuration

## Objective

Establish a Windows virtual environment to simulate authentication activity, monitor security events, and investigate suspicious login patterns.

## Lab Architecture

Physical Computer
    → Windows Virtual Machine
    → Local Test Account
    → Windows Security Event Logs
    → Event Viewer and PowerShell
    → Incident Investigation

## Step 1: Create a Test User Account

Opened Command Prompt with administrator privileges and created a dedicated local user.

```cmd
net user labuser01 * /add
```

Verified the user account:

```cmd
net user labuser01
```

## Step 2: Troubleshooting Access Denied

During initial account creation, the following error occurred:

```text
System error 5 has occurred.
Access is denied.
```

### Root Cause

Insufficient administrative privileges.

### Resolution

Executed Command Prompt as Administrator and successfully created the test account.

### Security Concepts

- User Account Control (UAC)
- Administrative privileges
- Principle of Least Privilege (PoLP)

## Step 3: Verify Security Audit Policy

```cmd
auditpol /get /subcategory:"Logon"
```

Verified that successful and unsuccessful authentication auditing was enabled.

| Audit Category | Configuration |
|---|---|
| Logon | Success and Failure |

## Step 4: Review Account Security Policies

```cmd
net accounts
```

### Observed Configuration

| Policy | Value |
|---|---|
| Minimum Password Age | 0 days |
| Maximum Password Age | 42 days |
| Minimum Password Length | 0 characters |
| Password History | None |
| Account Lockout Threshold | 10 attempts |
| Account Lockout Duration | 10 minutes |
| Lockout Observation Window | 10 minutes |

## Step 5: Generate Authentication Events

- Switched to the dedicated test user.
- Entered an incorrect password three times.
- Authenticated successfully using the correct password.
- Returned to the administrator account for analysis.

## Step 6: Analyze Windows Security Logs

Launched Windows Event Viewer:

```cmd
eventvwr.msc
```

Navigated to:

Windows Logs → Security → Filter Current Log

Filtered the following event IDs:

| Event ID | Description |
|---|---|
| 4624 | Successful authentication |
| 4625 | Failed authentication |

## Step 7: Correlate Authentication Events

Used PowerShell to extract authentication events associated with the test account and arrange them chronologically.

The script is available in the Scripts directory.

## Conclusion

The lab successfully generated and captured Windows authentication activity for security monitoring and incident investigation.

All activities were conducted within a personally controlled virtual environment.
