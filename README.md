# Windows-Endpoint-Triage
15-second PowerShell security and health triage script for Windows endpoints

# Windows Endpoint Security & Health Triage (`Invoke-EndpointTriage.ps1`)

A lightweight, zero-dependency **PowerShell** script built for **IT Support Engineers, SysAdmins, and Blue Team Analysts** to audit Windows endpoint security and health in under 15 seconds.

## What It Checks
* **System Uptime & OS Build:** Identifies unrebooted machines with pending updates.
* **Local Administrators Audit:** Lists all members of the local `Administrators` group to spot unauthorized privilege escalation.
* **Windows Defender Status:** Verifies Antivirus, Real-Time Protection, Tamper Protection, and signature freshness.
* **Firewall Profiles:** Audits Domain, Private, and Public firewall states and default inbound policies.
* **BitLocker Encryption:** Confirms whether the OS volume (`C:`) is encrypted and protected.
* **Listening TCP Ports:** Maps active listening ports to their owning process names.
* **Recent Hotfixes:** Displays the 5 most recently installed Windows security updates.

## Quick Usage
Open an **elevated (Administrator) PowerShell** window and run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Invoke-EndpointTriage.ps1
```

## Full Technical Walkthrough
Read the full breakdown on my blog: [My 15-Second Windows Security & Health Triage Script](https://github.io)

---
**Author:** [Patrick Kwakye](https://github.io) | IT Support & Cybersecurity
[Uploading Invoke-EndpointTriage.ps1…]()
