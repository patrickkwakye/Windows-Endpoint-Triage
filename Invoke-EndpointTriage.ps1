<#
.SYNOPSIS
    15-Second Windows Security & Health Triage Script
.DESCRIPTION
    Audits system uptime, local Administrators group membership, Windows Defender status,
    Firewall profiles, BitLocker encryption, listening TCP ports, and recent Windows updates.
.AUTHOR
    Patrick Kwakye (https://github.io)
.EXAMPLE
    .\Invoke-EndpointTriage.ps1
#>

Write-Host "====================================================" -ForegroundColor Cyan
Write-Host " WINDOWS SECURITY & HEALTH TRIAGE REPORT" -ForegroundColor Cyan
Write-Host " Host: $env:COMPUTERNAME | Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm')" -ForegroundColor Cyan
Write-Host "====================================================`n" -ForegroundColor Cyan

# 1. OS Info & Last Boot Time
Write-Host " SYSTEM & UPTIME" -ForegroundColor Yellow
$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime
[PSCustomObject]@{
    OSVersion   = $os.Caption
    BuildNumber = $os.BuildNumber
    LastBoot    = $os.LastBootUpTime
    UptimeDays  = [math]::Round($uptime.TotalDays, 1)
} | Format-Table -AutoSize

# 2. Local Administrators Audit
Write-Host " LOCAL ADMINISTRATORS GROUP" -ForegroundColor Yellow
Get-LocalGroupMember -Group "Administrators" | Select-Object Name, ObjectClass, PrincipalSource | Format-Table -AutoSize

# 3. Windows Defender Status
Write-Host " WINDOWS DEFENDER STATUS" -ForegroundColor Yellow
try {
    $mp = Get-MpComputerStatus
    [PSCustomObject]@{
        AntivirusEnabled      = $mp.AntivirusEnabled
        RealTimeProtection    = $mp.RealTimeProtectionEnabled
        TamperProtection      = $mp.IsTamperProtected
        SignatureLastUpdated  = $mp.AntivirusSignatureLastUpdated
    } | Format-Table -AutoSize
} catch {
    Write-Host "Unable to query Windows Defender status." -ForegroundColor Red
}

# 4. Windows Firewall Profiles
Write-Host " FIREWALL PROFILES" -ForegroundColor Yellow
Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction | Format-Table -AutoSize

# 5. BitLocker Encryption Status
Write-Host " BITLOCKER DRIVE ENCRYPTION (C:)" -ForegroundColor Yellow
try {
    Get-BitLockerVolume -MountPoint "C:" | Select-Object MountPoint, VolumeStatus, ProtectionStatus | Format-Table -AutoSize
} catch {
    Write-Host "BitLocker module unavailable or requires elevation." -ForegroundColor DarkGray
}

# 6. Listening TCP Ports
Write-Host " LISTENING TCP PORTS" -ForegroundColor Yellow
Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess, @{
    Name="ProcessName"; Expression={(Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue).ProcessName}
} | Sort-Object LocalPort -Unique | Format-Table -AutoSize

# 7. Last 5 Installed Updates
Write-Host " RECENT WINDOWS UPDATES (TOP 5)" -ForegroundColor Yellow
Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 5 HotFixID, Description, InstalledOn | Format-Table -AutoSize
