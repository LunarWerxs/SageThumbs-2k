# Drive the REAL one-click self-update pipeline end to end against a built installer, and
# fail unless the upgrade actually lands on disk.
#
# Why this exists: 1.3.3..=1.10.0 shipped an updater whose own write-mode file lock made
# Windows refuse to launch every downloaded installer (SE_ERR_SHARE), reported to users as
# "installing an update needs an administrator". Twenty releases, 100% failure rate, zero
# test coverage - because every existing test checked pieces and nothing ever ran the real
# pipeline against a real executable. This script is that missing test. The updater must
# NEVER ship broken again (owner directive, 2026-08-10); it gates CI on every push
# (the self-update smoke in .public-builder/windows.sh) and the release ritual on the exact artifact being published
# (release.ps1 [4d/6]).
#
# What it does:
#   1. If SageThumbs 2K is not installed, silent-install $Setup as the baseline.
#   2. Run `$App --update-selftest $Setup` - the app-side verify -> locked-temp-copy ->
#      elevated-silent-launch pipeline, through the same functions the About-card updater
#      calls (only the network download is substituted). If the app answers that Windows must
#      restart first (this machine still has an earlier update's files queued), exit 3.
#   3. Poll until the INSTALLED exe is replaced and its version matches $App's, i.e. the
#      in-place upgrade genuinely completed. Throw on timeout or mismatch.
#
# -Hold (issue #60, needs an elevated shell): before step 2, hold install files the way the
# reporter's PC did. A SYSTEM process in session 0 maps the shell extension DLL and a second
# binary (a holder Restart Manager cannot close: under 3.6.0 setup answered its own
# Abort/Retry/Ignore with Abort and rolled the update back without a word), and a handle
# WITHOUT delete sharing pins a third file (a scanner's grip: not even renameable). The upgrade
# must land anyway, and every holder must still be alive afterwards: an update that works by
# killing the user's programs is not a fix. It also starts from what that failed 3.6.0 update
# LEFT behind (reproduced 2026-10-06): the shell extension renamed to `.old<N>`, still mapped,
# and its own name empty, because the rollback never put it back. Baseline and upgrade are the
# same version here, so "the DLL is version X afterwards" cannot tell a replaced DLL from an
# untouched one; "the DLL exists afterwards" can, and it is what the user needs. The pinned file
# can only be queued for the restart, so -Hold then also proves setup reports it, and that a
# second update before that restart is refused up front by the app ("restart Windows first",
# exit 3) instead of launching a setup that stops on Inno's own "previous installation was not
# completed" box.
#
# Elevation: the launched setup elevates via the `runas` verb. On GitHub-hosted runners and
# on dev boxes with silent admin consent this shows no prompt. It INSTALLS/UPGRADES the
# machine it runs on - that is the point (CI runners are disposable; the release gate
# doubles as the owner's own upgrade to the build being shipped).
param(
    # The built installer to update to (e.g. dist\SageThumbs2K-Setup-<ver>.exe).
    [Parameter(Mandatory)][string]$Setup,
    # The freshly built app exe that performs the update. Defaults to the x64 release build.
    [string]$App,
    [int]$TimeoutSec = 300,
    [switch]$Hold
)
$ErrorActionPreference = 'Stop'
if (-not $App) {
    $App = Join-Path (Join-Path (& "$PSScriptRoot\_targetdir.ps1") 'release') 'SageThumbs2K.exe'
}
$Setup = (Resolve-Path -LiteralPath $Setup).Path

$installDir = Join-Path $env:ProgramFiles 'SageThumbs2K'
$installedExe = Join-Path $installDir 'SageThumbs2K.exe'
$installedDll = Join-Path $installDir 'sagethumbs2k.dll'
# --update-selftest's exit for "Windows has to restart first" (update.rs SELFTEST_RESTART_FIRST).
$restartFirst = 3
# -App may name the installed EXE itself (the ARM64 release check), which the baseline install
# below creates.
if (-not (Test-Path -LiteralPath $App -PathType Leaf) -and $App -ne $installedExe) { throw "App exe not found: $App" }

# First three version components only: Windows stores four and Inno writes X.Y.Z.0.
function Get-Ver3([string]$path) {
    $v = (Get-Item -LiteralPath $path).VersionInfo
    '{0}.{1}.{2}' -f $v.FileMajorPart, $v.FileMinorPart, $v.FileBuildPart
}

# The app's updater hands setup this log path (update/attempt.rs); its tail is what a failure
# below prints, so a red run says what setup itself saw.
$setupLog = Join-Path $env:LOCALAPPDATA 'SageThumbs2K-setup.log'
function Get-SetupLogTail([string]$Path = $setupLog) {
    if (Test-Path -LiteralPath $Path) { (Get-Content -LiteralPath $Path -Tail 40) -join "`n" } else { '(no setup log)' }
}

# A file's text, '' when it is missing or empty. Not [string](Get-Content ...): an empty
# pipeline casts to $null, not '', and the first CI run of the ready-file wait died on it.
function Read-Text([string]$Path) {
    $text = Get-Content -LiteralPath $Path -Raw -ErrorAction SilentlyContinue
    if ($null -eq $text) { '' } else { $text }
}

# The setup processes started under $Root: the setup copy and the engine Inno unpacks and runs
# beside it, both named after that copy. Found by ancestry, so nobody else's setup is touched,
# and by name, so the app's own notice that setup starts at the end is not waited on.
function Get-SetupUnder([int]$Root) {
    $all = @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name)
    $ids = [Collections.Generic.List[int]]::new()
    $ids.Add($Root)
    for ($i = 0; $i -lt $ids.Count; $i++) {
        foreach ($c in $all) {
            if ($c.ParentProcessId -eq $ids[$i] -and -not $ids.Contains([int]$c.ProcessId)) { $ids.Add([int]$c.ProcessId) }
        }
    }
    @($all | Where-Object { $ids.Contains([int]$_.ProcessId) -and $_.Name -like 'SageThumbs2K-Setup-*' })
}

# The visible windows of these processes, each with the text of its controls: a message box's
# question is one of them, so a setup that waits on one says what it asks.
function Get-WindowTexts([int[]]$Ids) {
    if (-not $Ids) { return @() }
    if (-not ('St2kWindows' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
public static class St2kWindows {
    delegate bool EnumProc(IntPtr h, IntPtr l);
    [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc f, IntPtr l);
    [DllImport("user32.dll")] static extern bool EnumChildWindows(IntPtr p, EnumProc f, IntPtr l);
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    static extern IntPtr SendMessageTimeout(IntPtr h, uint msg, IntPtr w, StringBuilder l, uint flags, uint ms, out IntPtr result);
    // WM_GETTEXT, bounded and skipped when hung: GetWindowText cannot read another process's controls.
    static string Text(IntPtr h) {
        var s = new StringBuilder(2048);
        IntPtr n;
        SendMessageTimeout(h, 0x000D, (IntPtr)s.Capacity, s, 0x0002, 1000, out n);
        return s.ToString().Trim();
    }
    public static List<string> Of(int[] pids) {
        var lines = new List<string>();
        EnumWindows((h, l) => {
            uint pid;
            GetWindowThreadProcessId(h, out pid);
            if (Array.IndexOf(pids, (int)pid) < 0 || !IsWindowVisible(h)) return true;
            var parts = new List<string> { Text(h) };
            EnumChildWindows(h, (c, l2) => {
                var t = Text(c);
                if (t.Length > 0) parts.Add(t);
                return true;
            }, IntPtr.Zero);
            lines.Add(pid + ": " + string.Join(" | ", parts));
            return true;
        }, IntPtr.Zero);
        return lines;
    }
}
'@
    }
    [St2kWindows]::Of($Ids)
}

# Wait for $Proc and the setup it started to finish, for at most $TimeoutSec. Never
# Start-Process -Wait: it waits on every descendant with no limit, and a setup stuck on a box
# nobody could answer held the CI job for its whole hour without printing a line. A stall ends
# what this run started and says what setup was showing.
function Wait-Setup($Proc, [string]$What, [string]$Log = $setupLog) {
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        if ($Proc.HasExited -and -not (Get-SetupUnder $Proc.Id)) { return }
        Start-Sleep -Seconds 1
    }
    $stuck = Get-SetupUnder $Proc.Id
    $windows = (Get-WindowTexts @($stuck | ForEach-Object { [int]$_.ProcessId })) -join "`n"
    if (-not $windows) { $windows = '(none visible)' }
    $stuck | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
    if (-not $Proc.HasExited) { $Proc.Kill() }
    throw "$What did not finish within ${TimeoutSec}s. Setup's windows:`n$windows`nSetup's log ends:`n$(Get-SetupLogTail $Log)"
}

# One entry of Windows' restart-time rename list, as it names a file: "*1\??\C:\...", where "*<n>"
# and "!" are flags. True when the path is under the install folder or is setup's own
# Temp\_iu*.tmp; a rename counts when either end does.
function Test-OwnRestartPath([string]$Path, [string]$Dir) {
    if (-not $Path) { return $false }
    $p = $Path -replace '^[*!\d]+', '' -replace '^\\\?\?\\', ''
    if ($p.StartsWith($Dir.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase)) { return $true }
    return $p -match '(?i)\\Temp\\_iu[^\\]*\.tmp$'
}

# Splits one REG_MULTI_SZ rename list into Keep and Drop. The list is pairs (source, destination)
# and a delete's destination is the empty string, so a pair is kept or dropped whole. An unpaired
# last string is kept as it is.
function Select-OwnRestartEntries([string[]]$Entries, [string]$Dir) {
    $keep = [Collections.Generic.List[string]]::new()
    $drop = [Collections.Generic.List[string]]::new()
    for ($i = 0; $i -lt $Entries.Count; $i += 2) {
        $end = [Math]::Min($i + 1, $Entries.Count - 1)
        $pair = [string[]]$Entries[$i..$end]
        $mine = @($pair | Where-Object { Test-OwnRestartPath $_ $Dir }).Count -gt 0
        if ($mine) { $drop.AddRange($pair) } else { $keep.AddRange($pair) }
    }
    [pscustomobject]@{ Keep = $keep.ToArray(); Drop = $drop.ToArray() }
}

# The uninstaller's second phase in the process snapshot $All: Inno's unins000.exe copies itself
# to Temp\_iu*.tmp, starts that copy and exits, and the copy does the real uninstall. Found by
# ancestry from $Root (the unins000.exe this run started), so nobody else's process matches.
function Select-UninstallPhase([int]$Root, $All) {
    $ids = [Collections.Generic.List[int]]::new()
    $ids.Add($Root)
    for ($i = 0; $i -lt $ids.Count; $i++) {
        foreach ($c in @($All)) {
            if ([int]$c.ParentProcessId -eq $ids[$i] -and -not $ids.Contains([int]$c.ProcessId)) { $ids.Add([int]$c.ProcessId) }
        }
    }
    return , @(@($All) | Where-Object { [int]$_.ProcessId -ne $Root -and $ids.Contains([int]$_.ProcessId) -and $_.Name -like '_iu*.tmp' })
}

# History: the persistent self-hosted CI box (retired 2026-12-05) kept what a restart would clear: setup queues the files it cannot
# replace for the restart, and no restart comes between runs, so the next baseline install fails
# on "a previous installation was not completed". Put the box back to a restarted state: stop our
# own SageThumbs2K processes, uninstall silently, move what is still locked out of the install
# folder into a trash folder beside it, and drop only our entries from the restart list. Other
# programs' entries are kept byte for byte, and the registry is read with the .NET API so an empty
# string (a delete's destination) is not lost.
function Reset-SelfHostedInstall {
    # The tray helper is asked to close before the kill, so it takes its tray icon with it.
    . (Join-Path $PSScriptRoot '_close-tray-helper.ps1')
    $null = Close-TrayHelper -Under $installDir
    Get-Process -ErrorAction SilentlyContinue |
        Where-Object { $_.ProcessName -like 'SageThumbs2K*' -and $_.Path -and $_.Path.StartsWith($installDir + '\', [StringComparison]::OrdinalIgnoreCase) } |
        Stop-Process -Force -ErrorAction SilentlyContinue
    $unins = Join-Path $installDir 'unins000.exe'
    if (Test-Path -LiteralPath $unins -PathType Leaf) {
        Write-Host '  [self-update] self-hosted box: silent uninstall of the earlier install'
        $deadline = (Get-Date).AddSeconds($TimeoutSec)
        $u = Start-Process -FilePath $unins -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru
        if (-not $u.WaitForExit($TimeoutSec * 1000)) { $u.Kill(); throw "The silent uninstall did not finish within ${TimeoutSec}s." }
        # unins000.exe exits once its Temp\_iu*.tmp copy is running; the copy does the deleting.
        # Moving files out of the folder while it still runs raced it ("Could not move").
        while ($true) {
            $phase = Select-UninstallPhase $u.Id @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name)
            if ($phase.Count -eq 0) { break }
            if ((Get-Date) -gt $deadline) {
                $phase | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
                throw "The silent uninstall's second phase ($($phase[0].Name)) did not finish within ${TimeoutSec}s."
            }
            Start-Sleep -Seconds 1
        }
    }
    $trash = Join-Path $env:ProgramData 'st2k-ci-trash'
    Remove-Item -LiteralPath $trash -Recurse -Force -ErrorAction SilentlyContinue
    if (Test-Path -LiteralPath $installDir) {
        New-Item -ItemType Directory -Force -Path $trash | Out-Null
        $n = 0
        foreach ($f in @(Get-ChildItem -LiteralPath $installDir -Recurse -File -Force)) {
            $n++
            try { Move-Item -LiteralPath $f.FullName -Destination (Join-Path $trash ('{0:D3}-{1}' -f $n, $f.Name)) -Force -ErrorAction Stop }
            catch { throw "Could not move $($f.FullName) out of the install folder: $($_.Exception.Message)" }
        }
        Remove-Item -LiteralPath $installDir -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  [self-update] self-hosted box: moved $n locked or leftover file(s) to $trash"
    }
    $key = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey('SYSTEM\CurrentControlSet\Control\Session Manager', $true)
    if (-not $key) { return }
    try {
        foreach ($name in 'PendingFileRenameOperations', 'PendingFileRenameOperations2') {
            $entries = $key.GetValue($name)
            if ($entries -isnot [string[]]) { continue }
            $sel = Select-OwnRestartEntries $entries $installDir
            if ($sel.Drop.Count -eq 0) { continue }
            Write-Host "  [self-update] self-hosted box: $name drops $($sel.Drop.Count / 2) of our entries, keeps $($sel.Keep.Count / 2)"
            if ($sel.Keep.Count) { $key.SetValue($name, [string[]]$sel.Keep, [Microsoft.Win32.RegistryValueKind]::MultiString) }
            else { $key.DeleteValue($name, $false) }
        }
    }
    finally { $key.Close() }
}

# A CI run on a persistent self-hosted box must not inherit an earlier run's leftovers. The
# gate is the runner itself: a developer's PC never gets this reset. The public builder's runners
# are hosted and throwaway, so this does not fire there.
if ($env:GITHUB_ACTIONS -eq 'true' -and $env:RUNNER_ENVIRONMENT -eq 'self-hosted') { Reset-SelfHostedInstall }

if (-not (Test-Path -LiteralPath $installedExe -PathType Leaf)) {
    Write-Host "  [self-update] baseline: fresh silent install of $(Split-Path -Leaf $Setup)"
    $baselineLog = Join-Path ([IO.Path]::GetTempPath()) "st2k-selfupdate-baseline-$PID.log"
    $p = Start-Process -FilePath $Setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', "/LOG=`"$baselineLog`"" -PassThru
    $null = $p.Handle # keeps ExitCode readable once it exits
    Wait-Setup $p 'The baseline install' $baselineLog
    if ($p.ExitCode) { throw "Baseline install failed (setup exit $($p.ExitCode)). Setup's log ends:`n$(Get-SetupLogTail $baselineLog)" }
    if (-not (Test-Path -LiteralPath $installedExe -PathType Leaf)) {
        throw "Baseline install finished but $installedExe does not exist."
    }
}
if (-not (Test-Path -LiteralPath $App -PathType Leaf)) { throw "App exe not found: $App" }
$expected = Get-Ver3 $App

Write-Host "  [self-update] installed: $(Get-Ver3 $installedExe) -> expecting $expected via the app's own updater"

$holdTask = "st2k-selfupdate-hold-$PID"
# A SYSTEM task runs the holder script, so it lives where only administrators and SYSTEM can
# write, under a name nobody can guess and claim first: from the user's %TEMP%, any of the
# user's unelevated programs could have swapped it for its own code before the task ran.
$holdDir = Join-Path $env:ProgramData "st2k-selfupdate-hold-$([guid]::NewGuid().ToString('N'))"
$holdScript = Join-Path $holdDir 'hold.ps1'
function Get-Holders {
    @(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" |
        Where-Object { $_.CommandLine -and $_.CommandLine.Contains($holdScript) })
}
function Stop-Holders {
    schtasks.exe /End /TN $holdTask 2>$null | Out-Null
    schtasks.exe /Delete /TN $holdTask /F 2>$null | Out-Null
    # Only the holders THIS script started: matched by its own per-run script path.
    Get-Holders | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
    Remove-Item -LiteralPath $holdDir -Recurse -Force -ErrorAction SilentlyContinue
}
if ($Hold) {
    $firstPresent = { param($names) $names | ForEach-Object { Join-Path $installDir $_ } |
        Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1 }
    $mapped2 = & $firstPresent @('CORE_RL_MagickCore_.dll', 'st2k_dlghook.dll', 'st2k.exe')
    $pinned = & $firstPresent @('modules\coders\IM_MOD_RL_png_.dll', 'st2k.exe')
    # Created WITH its access list, so there is no moment it inherits ProgramData's "users may
    # add files": Administrators and SYSTEM only.
    $acl = [Security.AccessControl.DirectorySecurity]::new()
    $acl.SetAccessRuleProtection($true, $false)
    foreach ($sid in 'S-1-5-32-544', 'S-1-5-18') {
        $acl.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new(
            [Security.Principal.SecurityIdentifier]::new($sid), 'FullControl',
            'ContainerInherit, ObjectInherit', 'None', 'Allow'))
    }
    [IO.FileSystemAclExtensions]::Create([IO.DirectoryInfo]::new($holdDir), $acl)
    $ready = Join-Path $holdDir 'ready.txt'
    # The paths ride IN the script, not on its command line: schtasks refuses a /TR over 261
    # characters, and four quoted install paths are well past that (the first CI run of -Hold
    # died on exactly this).
    $lit = { param($s) "'" + $s.Replace("'", "''") + "'" }
    $paths = "`$Mapped1 = $(& $lit $installedDll)`n`$Mapped2 = $(& $lit $mapped2)`n" +
        "`$Pinned = $(& $lit $pinned)`n`$Ready = $(& $lit $ready)`n"
    # LOAD_LIBRARY_AS_IMAGE_RESOURCE maps each file as an IMAGE (what blocks an overwrite, as a
    # real load does) without running any of its code in a SYSTEM process.
    Set-Content -LiteralPath $holdScript -Encoding utf8 -Value ($paths + @'
Add-Type -Namespace St2kHold -Name K -MemberDefinition '[DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)] public static extern IntPtr LoadLibraryExW(string p, IntPtr h, uint f);'
$a = [St2kHold.K]::LoadLibraryExW($Mapped1, [IntPtr]::Zero, 0x20)
$b = [St2kHold.K]::LoadLibraryExW($Mapped2, [IntPtr]::Zero, 0x20)
$fs = [System.IO.File]::Open($Pinned, 'Open', 'Read', 'Read')
"mapped=$($a -ne [IntPtr]::Zero),$($b -ne [IntPtr]::Zero) pinned=$($fs.Length)" | Set-Content -LiteralPath $Ready
Start-Sleep -Seconds 900
'@)
    $tr = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$holdScript`""
    $made = schtasks.exe /Create /TN $holdTask /RU SYSTEM /SC ONCE /ST 23:59 /F /TR $tr 2>&1
    if ($LASTEXITCODE) { throw "-Hold could not create the SYSTEM holder task (it needs an elevated shell): $made" }
    schtasks.exe /Run /TN $holdTask | Out-Null
    $until = (Get-Date).AddSeconds(30)
    # Until its whole line is there: Set-Content creates the file before it writes the text.
    $readyText = ''
    while ($readyText -notmatch 'pinned=' -and (Get-Date) -lt $until) {
        Start-Sleep -Milliseconds 500
        $readyText = (Read-Text $ready).Trim()
    }
    if ($readyText -notmatch 'pinned=') { Stop-Holders; throw 'The SYSTEM holder never took hold of the install files.' }
    if ($readyText -notmatch 'mapped=True,True') { Stop-Holders; throw "The SYSTEM holder could not map both files: $readyText" }
    Write-Host "  [self-update] -Hold: SYSTEM maps $(Split-Path -Leaf $installedDll) + $(Split-Path -Leaf $mapped2), pins $(Split-Path -Leaf $pinned) without delete sharing ($readyText)"
}

# Completion signal: Inno stamps every installed PAYLOAD file with its SOURCE timestamp,
# so exe/dll mtimes never change on a same-version reinstall - which is exactly what CI
# does (baseline and upgrade are the same built setup), and exactly how this check failed
# on its first CI run. unins000.dat is different: Inno REWRITES the uninstall log with the
# wall clock at the end of every install, same-version included, so "its mtime moved past
# the moment we launched the updater" is the honest "the install ran to completion" signal.
$uninsDat = Join-Path $installDir 'unins000.dat'
$t0 = (Get-Date).ToUniversalTime()

# The app-side pipeline. It exits as soon as the ELEVATED INSTALLER PROCESS is running
# (mirroring the production caller, which exits so the installer can replace it), so a zero
# exit here means verify + lock + launch all succeeded - the half that was broken for
# twenty releases. Wait-Setup waits for that setup too, and the polling below proves it landed.
$attemptFile = Join-Path $env:LOCALAPPDATA 'SageThumbs2K-update-attempt.txt'
$orphan = $null
try {
    Set-Content -LiteralPath $attemptFile -Value "0`n$expected`n0`n" -Encoding Ascii
    if ($Hold) {
        $orphan = 0..20 | ForEach-Object { "$installedDll.old$_" } |
            Where-Object { -not (Test-Path -LiteralPath $_) } | Select-Object -First 1
        if (-not $orphan) { throw "-Hold: $installedDll.old0 to .old20 all exist; restart Windows (or clear them) first." }
        Rename-Item -LiteralPath $installedDll -NewName (Split-Path -Leaf $orphan)
        Write-Host "  [self-update] -Hold: left the shell extension at $(Split-Path -Leaf $orphan), its own name empty (a failed 3.6.0 update's leftovers)"
    }
    $p = Start-Process -FilePath $App -ArgumentList '--update-selftest', "`"$Setup`"" -PassThru
    $null = $p.Handle
    Wait-Setup $p 'The update the app launched'
    if ($p.ExitCode -eq $restartFirst) {
        # Its own exit code, not a throw: this machine cannot install anything until Windows
        # restarts, which says nothing about the build. release.ps1 [4d/6] hands that case to the
        # draft gate's clean x64 runner; anywhere else it is still a non-zero exit.
        Write-Host "  [self-update] REFUSED: Windows still has to restart to finish an earlier update of this install, and setup would refuse too. Restart Windows, then run this again. See %LOCALAPPDATA%\SageThumbs2K.log (update-selftest lines)." -ForegroundColor Red
        exit $restartFirst
    }
    if ($p.ExitCode) {
        throw "--update-selftest exited $($p.ExitCode): the updater could not verify, lock, or LAUNCH the installer. See %LOCALAPPDATA%\SageThumbs2K.log (update-selftest lines)."
    }
    Write-Host "  [self-update] the app launched setup elevated, and setup has finished"

    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    $landed = $false
    while ((Get-Date) -lt $deadline) {
        Start-Sleep -Seconds 3
        try {
            $unins = Get-Item -LiteralPath $uninsDat -ErrorAction Stop
            if ($unins.LastWriteTimeUtc -gt $t0 -and (Get-Ver3 $installedExe) -eq $expected) {
                $landed = $true
                break
            }
        } catch {
            # Mid-replace the files can be transiently missing/locked; keep polling.
        }
    }
    if (-not $landed) {
        $now = if (Test-Path -LiteralPath $installedExe) { Get-Ver3 $installedExe } else { 'MISSING' }
        throw "Self-update did NOT land within ${TimeoutSec}s: $installedExe is $now (expected $expected), uninstall log fresh: $((Test-Path $uninsDat) -and (Get-Item $uninsDat).LastWriteTimeUtc -gt $t0). The launch succeeded, so the installer itself failed or stalled. Setup's log ($setupLog) ends:`n$(Get-SetupLogTail)"
    }

    # The DLL must land too - a "successful" upgrade that left the shell extension stale is the
    # 2026-08-02 "still on the old version" bug shape. Name the likely holder in the failure.
    if (-not (Test-Path -LiteralPath $installedDll -PathType Leaf)) {
        throw "The update finished but $installedDll is MISSING: thumbnails are off on this machine. Setup's log ends:`n$(Get-SetupLogTail)"
    }
    if ((Get-Ver3 $installedDll) -ne $expected) {
        $holders = (tasklist /m sagethumbs2k.dll 2>$null | Out-String).Trim()
        throw "Installed exe updated but $installedDll is still $(Get-Ver3 $installedDll) (expected $expected) - a process is holding the old DLL mapped. tasklist /m says:`n$holders"
    }

    if ((Get-Item -LiteralPath $uninsDat).LastWriteTimeUtc -gt $t0 -and $attemptFile) {
        $cleared = $false
        $clearDeadline = (Get-Date).AddSeconds(15)
        while ((Get-Date) -lt $clearDeadline) {
            if (-not (Test-Path -LiteralPath $attemptFile)) { $cleared = $true; break }
            Start-Sleep -Milliseconds 500
        }
        if (-not $cleared) {
            throw "Self-update landed, but --updated did not clear $attemptFile within 15s. Setup's log ends:`n$(Get-SetupLogTail)"
        }
        Write-Host "  [self-update] --updated relaunch cleared $(Split-Path -Leaf $attemptFile)" -ForegroundColor Green
    }

    if ($Hold) {
        if (-not (Get-Holders)) {
            throw "The upgrade landed by KILLING the SYSTEM holder: setup must park held files, never close their holders. Setup's log ends:`n$(Get-SetupLogTail)"
        }
        Write-Host '  [self-update] -Hold: upgrade landed with every holder still running' -ForegroundColor Green
        # The pinned file could not even be renamed, so setup queued it for the restart. Setup
        # must SAY so (StaleAfterInstall reads Windows' rename queue): it is what makes the
        # --updated toast ask for the restart instead of claiming the update is done.
        $pinnedName = Split-Path -Leaf $pinned
        $log = if (Test-Path -LiteralPath $setupLog) { Get-Content -LiteralPath $setupLog -Raw } else { '' }
        if ($log -notmatch "Stale after install: $([regex]::Escape($pinnedName)) is queued") {
            throw "Setup did not report $pinnedName as waiting for a restart. Setup's log ends:`n$(Get-SetupLogTail)"
        }
        Write-Host "  [self-update] -Hold: setup reported $pinnedName as waiting for the restart" -ForegroundColor Green

        # A SECOND update before that restart. Setup will not install over a file Windows still
        # has to replace: it stops on "a previous installation was not completed", a box nobody
        # can answer under the updater's silent launch (it held CI for an hour). The app must
        # refuse first, say to restart Windows, and launch nothing.
        Stop-Holders
        $appLog = Join-Path $env:LOCALAPPDATA 'SageThumbs2K.log'
        $seen = (Read-Text $appLog).Length
        $t1 = (Get-Date).ToUniversalTime()
        $p = Start-Process -FilePath $App -ArgumentList '--update-selftest', "`"$Setup`"" -PassThru
        $null = $p.Handle
        Wait-Setup $p 'The second update'
        if ($p.ExitCode -ne $restartFirst) {
            throw "A second update before the restart exited $($p.ExitCode), not $restartFirst (restart Windows first). Setup's log ends:`n$(Get-SetupLogTail)"
        }
        if ((Get-Item -LiteralPath $uninsDat).LastWriteTimeUtc -gt $t1) {
            throw "A second update before the restart still ran setup. Setup's log ends:`n$(Get-SetupLogTail)"
        }
        $all = Read-Text $appLog
        $new = if ($all.Length -ge $seen) { $all.Substring($seen) } else { $all }
        $pinnedDir = [regex]::Escape((Split-Path -Parent $pinned))
        if ($new -notmatch "Windows has to restart first: its rename list still names $pinnedDir\\") {
            throw "The app refused the second update without naming the file in $(Split-Path -Parent $pinned) that waits for the restart. Its log's new lines:`n$new"
        }
        Write-Host "  [self-update] -Hold: a second update before the restart asks for the restart and launches nothing" -ForegroundColor Green
    }
} finally {
    if ($attemptFile -and (Test-Path -LiteralPath $attemptFile)) {
        Remove-Item -LiteralPath $attemptFile -Force -ErrorAction SilentlyContinue
    }
    if ($Hold) { Stop-Holders }
    # Whatever happened above, never leave this machine without its shell extension.
    if ($orphan -and -not (Test-Path -LiteralPath $installedDll) -and (Test-Path -LiteralPath $orphan)) {
        Move-Item -LiteralPath $orphan -Destination $installedDll
        Write-Host "  [self-update] restored $installedDll from $(Split-Path -Leaf $orphan)" -ForegroundColor Yellow
    }
}

Write-Host "  [self-update] PASS - installed exe + dll are $expected, upgraded in place by the app's own updater." -ForegroundColor Green
exit 0
