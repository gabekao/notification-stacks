<#
.SYNOPSIS
  Sends a burst of test toast notifications, to see how a pile-up of notifications is
  shown. Logs, for every toast, the "can I show notifications now?" state Windows reports
  (the state Compact Notifications checks before making a card).

.EXAMPLE
  # Baseline: 15 toasts right away, screen on.
  .\Send-NotificationBurst.ps1

.EXAMPLE
  # Screen-idle test: turns the displays off, sends 10 toasts over 3 minutes, then beeps.
  # Don't touch the mouse or keyboard until the beep, then wake the screen and watch.
  .\Send-NotificationBurst.ps1 -TurnDisplayOff

.EXAMPLE
  # Busy group chat the way Discord sends it: each message replaces the previous toast in place.
  .\Send-NotificationBurst.ps1 -Count 6 -SpreadSeconds 10 -ReplaceInPlace

.EXAMPLE
  # The same burst from another app (File Explorer), e.g. alongside a PowerShell one, to see two stacks.
  .\Send-NotificationBurst.ps1 -Count 4 -AppId Microsoft.Windows.Explorer
#>
param(
    [int]$Count = 15,           # how many toasts to send
    [int]$DelaySeconds = 0,     # wait before the first one
    [int]$SpreadSeconds = 0,    # spread the toasts evenly over this many seconds (0 = 250 ms apart)
    [switch]$TurnDisplayOff,    # turn the displays off first (defaults: 10 toasts over 180 s)
    [switch]$ReplaceInPlace,    # same tag for every toast, so each replaces the one before (as Discord does)
    [string]$AlsoAsAppId = '',  # also send each toast at once as this app, so the two often get the same arrival time
    [string]$AppId = '{1AC14E77-02E7-4E5D-B744-2EB1AE5198B7}\WindowsPowerShell\v1.0\powershell.exe'  # sender app (AUMID)
)

# WinRT toast types are only available in Windows PowerShell 5.1; re-run there from PowerShell 7.
if ($PSVersionTable.PSEdition -eq 'Core') {
    $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $PSCommandPath)
    foreach ($p in $PSBoundParameters.GetEnumerator()) {
        if ($p.Value -is [switch]) { if ($p.Value) { $argList += "-$($p.Key)" } }
        else { $argList += "-$($p.Key)", $p.Value }
    }
    & "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" @argList
    return
}

if ($TurnDisplayOff) {
    if (-not $PSBoundParameters.ContainsKey('Count')) { $Count = 10 }
    if (-not $PSBoundParameters.ContainsKey('SpreadSeconds')) { $SpreadSeconds = 180 }
    if (-not $PSBoundParameters.ContainsKey('DelaySeconds')) { $DelaySeconds = 3 }
}

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class BurstTestNative {
    [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam);
    [DllImport("shell32.dll")] public static extern int SHQueryUserNotificationState(out int state);
}
'@

$stateNames = @{ 1 = 'NOT_PRESENT (locked/screensaver)'; 2 = 'BUSY'; 3 = 'FULLSCREEN_D3D'; 4 = 'PRESENTATION';
                 5 = 'ACCEPTS_NOTIFICATIONS'; 6 = 'QUIET_TIME'; 7 = 'APP' }
function Get-NotifyState {
    $s = 0
    [void][BurstTestNative]::SHQueryUserNotificationState([ref]$s)
    if ($stateNames.ContainsKey($s)) { "$s $($stateNames[$s])" } else { "$s" }
}

$logPath = Join-Path $PSScriptRoot ("burst-test-{0}.log" -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
function Write-Log([string]$msg) {
    $line = '{0}  {1}' -f (Get-Date -Format 'HH:mm:ss.fff'), $msg
    Add-Content -Path $logPath -Value $line
    Write-Host $line
}

[void][Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
[void][Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime]

# By default Windows PowerShell's own app ID, so the toasts show up as "Windows PowerShell".
$notifier = [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($AppId)
$alsoNotifier = if ($AlsoAsAppId) { [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($AlsoAsAppId) }

$senders = 'Alice', 'Bob', 'Team chat'
$lines = 'Are you around later?', 'Pushed the fix, can you look?', 'Lunch at 12:30?',
         'Build finished', 'See the doc I shared', 'Running 5 min late'
$intervalMs = if ($SpreadSeconds -gt 0 -and $Count -gt 1) { [int]($SpreadSeconds * 1000 / ($Count - 1)) } else { 250 }

Write-Log "Start: Count=$Count Delay=${DelaySeconds}s Spread=${SpreadSeconds}s DisplayOff=$TurnDisplayOff ReplaceInPlace=$ReplaceInPlace App=$AppId state=$(Get-NotifyState)"
if ($DelaySeconds -gt 0) {
    Write-Host "First notification in $DelaySeconds s."
    Start-Sleep -Seconds $DelaySeconds
}
if ($TurnDisplayOff) {
    Write-Log 'Turning displays off. Do not touch mouse/keyboard until the beep.'
    # HWND_BROADCAST, WM_SYSCOMMAND, SC_MONITORPOWER, 2 = off
    [void][BurstTestNative]::PostMessage([IntPtr]0xFFFF, 0x0112, [IntPtr]0xF170, [IntPtr]2)
    Start-Sleep -Seconds 3
}

$runTag = Get-Date -Format 'HH:mm:ss'
for ($i = 1; $i -le $Count; $i++) {
    $sender = $senders[($i - 1) % $senders.Count]
    $text = $lines[($i - 1) % $lines.Count]
    $xml = New-Object Windows.Data.Xml.Dom.XmlDocument
    $xml.LoadXml(@"
<toast>
  <visual>
    <binding template="ToastGeneric">
      <text>$sender</text>
      <text>[$runTag] #$i of $Count - $text</text>
    </binding>
  </visual>
</toast>
"@)
    $toast = [Windows.UI.Notifications.ToastNotification]::new($xml)
    if ($ReplaceInPlace) {
        $toast.Tag = 'chat'
        $toast.Group = 'burst-test'
    }
    $notifier.Show($toast)
    if ($alsoNotifier) {
        $alsoNotifier.Show([Windows.UI.Notifications.ToastNotification]::new($xml))
    }
    Write-Log "Sent #$i  state=$(Get-NotifyState)"
    if ($i -lt $Count) { Start-Sleep -Milliseconds $intervalMs }
}

Write-Log "Done. Log: $logPath"
if ($TurnDisplayOff) {
    1..3 | ForEach-Object { [console]::Beep(880, 300); Start-Sleep -Milliseconds 200 }
    Write-Host 'Wake the screen now and watch how the notifications appear.'
}
