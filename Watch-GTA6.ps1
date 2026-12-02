# Real-time RAM & Log Monitor for Leonida (GTA 6)
# Gently trims working sets of non-game user apps when free physical RAM drops below 3072 MB,
# and tails Leonida logs & crashes.log in real time.

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class MemTrim {
    [DllImport("psapi.dll", SetLastError = true)]
    public static extern bool EmptyWorkingSet(IntPtr hProcess);
}
"@

$skipNames = @(
    'leonida', 'victory', 'victory-3d-rtx-pareto-residency',
    'System', 'Idle', 'Registry', 'smss', 'csrss', 'wininit', 'services',
    'lsass', 'svchost', 'dwm', 'winlogon', 'fontdrvhost', 'Memory Compression',
    'audiodg', 'spoolsv', 'SearchIndexer', 'MsMpEng', 'NisSrv'
)

$logDir = Join-Path $env:LOCALAPPDATA "Leonida\logs"
$crashFile = Join-Path $env:LOCALAPPDATA "Leonida\d3d12\data\7952987A\crashes.log"
$lastTrim = [DateTime]::MinValue
$lastCrashSize = if (Test-Path $crashFile) { (Get-Item $crashFile).Length } else { 0 }
$seenLogLines = @{}
$sawLeonida = $false
$zeroChecks = 0

Write-Output "[$(Get-Date -Format 'HH:mm:ss')] Monitor started. Watching Leonida & free RAM (threshold: 3072 MB)..."

while ($true) {
    $os = Get-CimInstance Win32_OperatingSystem
    $freeMB = [math]::Round($os.FreePhysicalMemory / 1024, 0)
    $leonidaProcs = @(Get-Process -Name "leonida*" -ErrorAction SilentlyContinue)
    $leonidaMB = [math]::Round((($leonidaProcs | Measure-Object -Property WorkingSet64 -Sum).Sum) / 1MB, 0)

    if ($leonidaProcs.Count -gt 0) {
        $sawLeonida = $true
        $zeroChecks = 0
    } else {
        $zeroChecks++
    }

    if ($freeMB -lt 3072 -and ((Get-Date) - $lastTrim).TotalSeconds -ge 20) {
        $trimmed = 0
        Get-Process -ErrorAction SilentlyContinue | Where-Object {
            ($_.Name -notin $skipNames) -and (
                ($_.WorkingSet64 -gt 80MB -and $_.MainWindowHandle -eq 0) -or
                ($_.Name -in @('chrome','msedge','firefox','opera','brave','Discord','Telegram','Steam','epicgameslauncher'))
            )
        } | ForEach-Object {
            if ($_.Name -notin $skipNames) {
                try {
                    if ([MemTrim]::EmptyWorkingSet($_.Handle)) { $trimmed++ }
                } catch {}
            }
        }
        $lastTrim = Get-Date
        $osAfter = Get-CimInstance Win32_OperatingSystem
        $freeAfterMB = [math]::Round($osAfter.FreePhysicalMemory / 1024, 0)
        Write-Output "[$(Get-Date -Format 'HH:mm:ss')] LOW RAM ($freeMB MB free) -> trimmed $trimmed background processes -> now $freeAfterMB MB free (Leonida: $leonidaMB MB, $($leonidaProcs.Count) procs)"
    } else {
        Write-Output "[$(Get-Date -Format 'HH:mm:ss')] OK | Free RAM: $freeMB MB | Leonida: $leonidaMB MB ($($leonidaProcs.Count) procs)"
    }

    if (Test-Path $crashFile) {
        $curSize = (Get-Item $crashFile).Length
        if ($curSize -gt $lastCrashSize) {
            Write-Output "[$(Get-Date -Format 'HH:mm:ss')] !!! NEW CRASH DETECTED in crashes.log !!!"
            Get-Content $crashFile -Tail 15
            $lastCrashSize = $curSize
        }
    }

    if (Test-Path $logDir) {
        $latestLog = Get-ChildItem $logDir -File -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if ($latestLog) {
            $lines = Get-Content $latestLog.FullName -Tail 20 -ErrorAction SilentlyContinue
            foreach ($line in $lines) {
                if ($line -match "ERROR|host memory pressure|0x8007000E|device removed|0xc0000094" -and -not $seenLogLines.ContainsKey($line)) {
                    $seenLogLines[$line] = $true
                    Write-Output "[$(Get-Date -Format 'HH:mm:ss')] LOG ALERT: $line"
                }
            }
        }
    }

    if ($sawLeonida -and $zeroChecks -ge 2) {
        Write-Output "[$(Get-Date -Format 'HH:mm:ss')] Leonida exited. Monitor stopping automatically."
        break
    }
    if (-not $sawLeonida -and $zeroChecks -ge 30) {
        Write-Output "[$(Get-Date -Format 'HH:mm:ss')] Leonida did not start within 5 minutes. Monitor stopping."
        break
    }

    Start-Sleep -Seconds 10
}
