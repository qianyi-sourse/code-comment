<#
.SYNOPSIS
    Install or uninstall the code-comment skill on Windows (PowerShell 5.1 / 7+).
.DESCRIPTION
    Supports Antigravity, Agent Skills standard (~/.agents/skills), Claude Code,
    Codex, and Cursor in both global and project scopes. Copies by default and
    optionally creates a symlink/junction with -Link.
.PARAMETER Target
    One or more targets: auto, antigravity, agents, claude, codex, cursor, all.
.PARAMETER Scope
    Installation scope: global (default) or project.
.PARAMETER ProjectDir
    Target project root directory when -Scope project is used (defaults to CWD).
.PARAMETER Link
    Create a symlink (or NTFS junction fallback) instead of copying files.
.PARAMETER Uninstall
    Remove the installed code-comment skill from the selected targets.
.PARAMETER Yes
    Skip interactive prompts and proceed with detected/selected targets.
.PARAMETER Help
    Display usage information and exit.
#>
[CmdletBinding()]
param(
    [string[]]$Target = @('auto'),
    [ValidateSet('global', 'project')]
    [string]$Scope = 'global',
    [string]$ProjectDir = '',
    [switch]$Link,
    [switch]$Uninstall,
    [Alias('y')]
    [switch]$Yes,
    [Alias('h')]
    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$SkillName = 'code-comment'
$AllTargets = @('antigravity', 'agents', 'claude', 'codex', 'cursor')
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillSource = Join-Path (Join-Path $ScriptDir 'skills') $SkillName

function Show-Usage {
    @"
Usage: .\install.ps1 [options]

Options:
  -Target <list>      Targets: auto (default), antigravity, agents, claude, codex, cursor, all
                      Accepts comma-separated values, e.g. -Target antigravity,claude
  -Scope <scope>      global (default) | project
  -ProjectDir <path>  Project root for -Scope project (default: current directory)
  -Link               Link skill directory (symlink or NTFS junction) instead of copying
  -Uninstall          Remove installed skill from selected targets
  -Yes, -y            Non-interactive mode (accept detected/selected targets)
  -Help, -h           Show this help message

Examples:
  .\install.ps1
  .\install.ps1 -Target antigravity -Yes
  .\install.ps1 -Scope project -ProjectDir C:\work\repo -Target antigravity,claude -Yes
  .\install.ps1 -Target antigravity -Link -Yes
  .\install.ps1 -Target antigravity -Uninstall -Yes
"@
}

if ($Help) {
    Show-Usage
    exit 0
}

if (-not $Uninstall) {
    if (-not (Test-Path -LiteralPath (Join-Path $SkillSource 'SKILL.md') -PathType Leaf)) {
        Write-Error "Skill source not found at: $SkillSource"
        exit 1
    }
}

function Get-UserHome {
    if ($env:USERPROFILE) {
        return $env:USERPROFILE
    }
    return $HOME
}

function Get-DetectedTargets {
    param([string]$UserHome)

    $detected = New-Object System.Collections.Generic.List[string]
    if ((Test-Path -LiteralPath (Join-Path (Join-Path $UserHome '.gemini') 'config')) -or
        (Test-Path -LiteralPath (Join-Path $UserHome '.gemini'))) {
        $detected.Add('antigravity')
    }
    if (Test-Path -LiteralPath (Join-Path $UserHome '.agents')) {
        $detected.Add('agents')
    }
    if (Test-Path -LiteralPath (Join-Path $UserHome '.claude')) {
        $detected.Add('claude')
    }
    if (Test-Path -LiteralPath (Join-Path $UserHome '.codex')) {
        $detected.Add('codex')
    }
    if (Test-Path -LiteralPath (Join-Path $UserHome '.cursor')) {
        $detected.Add('cursor')
    }

    if ($detected.Count -eq 0) {
        $detected.Add('antigravity')
        $detected.Add('agents')
    }
    return ,$detected.ToArray()
}

function Resolve-TargetList {
    param(
        [string[]]$RawTargets,
        [string]$UserHome,
        [bool]$IsNonInteractive
    )

    $tokens = New-Object System.Collections.Generic.List[string]
    foreach ($entry in $RawTargets) {
        foreach ($part in ($entry -split ',')) {
            $trimmed = $part.Trim().ToLowerInvariant()
            if ($trimmed) {
                $tokens.Add($trimmed)
            }
        }
    }

    if ($tokens.Count -eq 0) {
        $tokens.Add('auto')
    }

    foreach ($t in $tokens) {
        if ($t -ne 'auto' -and $t -ne 'all' -and ($AllTargets -notcontains $t)) {
            throw "Unknown target '$t'. Valid targets: auto, all, $($AllTargets -join ', ')"
        }
    }

    if ($tokens -contains 'all') {
        return ,$AllTargets
    }

    $isAutoOnly = ($tokens.Count -eq 1 -and $tokens[0] -eq 'auto')
    if (-not $isAutoOnly) {
        $unique = New-Object System.Collections.Generic.List[string]
        foreach ($t in $tokens) {
            if ($t -eq 'auto') {
                foreach ($d in (Get-DetectedTargets -UserHome $UserHome)) {
                    if (-not $unique.Contains($d)) { $unique.Add($d) }
                }
            } elseif (-not $unique.Contains($t)) {
                $unique.Add($t)
            }
        }
        return ,$unique.ToArray()
    }

    $detected = Get-DetectedTargets -UserHome $UserHome
    $canPrompt = (-not $IsNonInteractive) -and [Environment]::UserInteractive -and (-not [Console]::IsInputRedirected)
    if (-not $canPrompt) {
        return ,$detected
    }

    Write-Host ''
    Write-Host "Available targets (detected: $($detected -join ', ')):"
    for ($i = 0; $i -lt $AllTargets.Count; $i++) {
        $name = $AllTargets[$i]
        $mark = if ($detected -contains $name) { ' [detected]' } else { '' }
        Write-Host ("  {0}) {1}{2}" -f ($i + 1), $name, $mark)
    }
    Write-Host '  a) all'
    Write-Host ''
    $reply = Read-Host 'Select targets by number/name (comma-separated), "a" for all, or press Enter for detected'
    if ([string]::IsNullOrWhiteSpace($reply)) {
        return ,$detected
    }

    $chosen = New-Object System.Collections.Generic.List[string]
    foreach ($piece in ($reply -split '[,\s]+')) {
        $p = $piece.Trim().ToLowerInvariant()
        if (-not $p) { continue }
        if ($p -eq 'a' -or $p -eq 'all') {
            return ,$AllTargets
        }
        $idx = 0
        if ([int]::TryParse($p, [ref]$idx) -and $idx -ge 1 -and $idx -le $AllTargets.Count) {
            $name = $AllTargets[$idx - 1]
            if (-not $chosen.Contains($name)) { $chosen.Add($name) }
        } elseif ($AllTargets -contains $p) {
            if (-not $chosen.Contains($p)) { $chosen.Add($p) }
        } else {
            throw "Invalid selection: '$p'"
        }
    }

    if ($chosen.Count -eq 0) {
        return ,$detected
    }
    return ,$chosen.ToArray()
}

function Get-DestinationPath {
    param(
        [string]$TargetName,
        [string]$InstallScope,
        [string]$UserHome,
        [string]$ProjectRoot
    )

    if ($InstallScope -eq 'global') {
        switch ($TargetName) {
            'antigravity' { $base = Join-Path (Join-Path (Join-Path $UserHome '.gemini') 'config') 'skills' }
            'agents'      { $base = Join-Path (Join-Path $UserHome '.agents') 'skills' }
            'claude'      { $base = Join-Path (Join-Path $UserHome '.claude') 'skills' }
            'codex'       { $base = Join-Path (Join-Path $UserHome '.codex') 'skills' }
            'cursor'      { $base = Join-Path (Join-Path $UserHome '.cursor') 'skills' }
            default       { throw "Unsupported target: $TargetName" }
        }
    } else {
        switch ($TargetName) {
            'antigravity' { $base = Join-Path (Join-Path $ProjectRoot '.agents') 'skills' }
            'agents'      { $base = Join-Path (Join-Path $ProjectRoot '.agents') 'skills' }
            'claude'      { $base = Join-Path (Join-Path $ProjectRoot '.claude') 'skills' }
            'codex'       { $base = Join-Path (Join-Path $ProjectRoot '.codex') 'skills' }
            'cursor'      { $base = Join-Path (Join-Path $ProjectRoot '.cursor') 'skills' }
            default       { throw "Unsupported target: $TargetName" }
        }
    }

    return (Join-Path $base $SkillName)
}

function Remove-ExistingDestination {
    param([string]$PathToRemove)

    $item = Get-Item -LiteralPath $PathToRemove -Force -ErrorAction SilentlyContinue
    if ($null -eq $item) {
        return $false
    }

    # Unlink symlinks/junctions without recursing into the source directory
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        if ($item.PSIsContainer) {
            [System.IO.Directory]::Delete($PathToRemove, $false)
        } else {
            [System.IO.File]::Delete($PathToRemove)
        }
    } else {
        Remove-Item -LiteralPath $PathToRemove -Recurse -Force
    }
    return $true
}

function Install-SkillToPath {
    param(
        [string]$SourceDir,
        [string]$DestinationDir,
        [bool]$UseLink
    )

    $fullSource = [System.IO.Path]::GetFullPath($SourceDir).TrimEnd('\', '/')
    $fullDest = [System.IO.Path]::GetFullPath($DestinationDir).TrimEnd('\', '/')
    if ($fullSource -ieq $fullDest) {
        throw "Destination equals source directory: $DestinationDir"
    }

    $parentDir = Split-Path -Parent $DestinationDir
    if (-not (Test-Path -LiteralPath $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }

    $null = Remove-ExistingDestination -PathToRemove $DestinationDir

    if ($UseLink) {
        try {
            New-Item -ItemType SymbolicLink -Path $DestinationDir -Target $SourceDir -ErrorAction Stop | Out-Null
            return 'symlink'
        } catch {
            # Fallback to NTFS junction so non-admin Windows users can still link local directories
            try {
                New-Item -ItemType Junction -Path $DestinationDir -Target $SourceDir -ErrorAction Stop | Out-Null
                return 'junction'
            } catch {
                throw "Failed to create symlink or junction at '$DestinationDir': $($_.Exception.Message). Re-run without -Link to install by copy."
            }
        }
    }

    New-Item -ItemType Directory -Path $DestinationDir -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $SourceDir 'SKILL.md') -Destination (Join-Path $DestinationDir 'SKILL.md') -Force
    $refsSource = Join-Path $SourceDir 'references'
    if (Test-Path -LiteralPath $refsSource) {
        Copy-Item -LiteralPath $refsSource -Destination (Join-Path $DestinationDir 'references') -Recurse -Force
    }
    return 'copy'
}

$userHome = Get-UserHome
$projectRoot = ''
if ($Scope -eq 'project') {
    if ([string]::IsNullOrWhiteSpace($ProjectDir)) {
        $projectRoot = (Get-Location).Path
    } else {
        $projectRoot = [System.IO.Path]::GetFullPath($ProjectDir)
    }
    if (-not (Test-Path -LiteralPath $projectRoot -PathType Container)) {
        Write-Error "Project directory does not exist: $projectRoot"
        exit 1
    }
}

$selectedTargets = Resolve-TargetList -RawTargets $Target -UserHome $userHome -IsNonInteractive ([bool]$Yes)
$seenPaths = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)

foreach ($t in $selectedTargets) {
    $dest = Get-DestinationPath -TargetName $t -InstallScope $Scope -UserHome $userHome -ProjectRoot $projectRoot
    $normDest = [System.IO.Path]::GetFullPath($dest).TrimEnd('\', '/')
    if (-not $seenPaths.Add($normDest)) {
        Write-Host "[skip] $t -> $dest (already handled via shared path)"
        continue
    }

    if ($Uninstall) {
        $removed = Remove-ExistingDestination -PathToRemove $dest
        if ($removed) {
            Write-Host "[removed] $t -> $dest"
        } else {
            Write-Host "[not found] $t -> $dest"
        }
    } else {
        $mode = Install-SkillToPath -SourceDir $SkillSource -DestinationDir $dest -UseLink ([bool]$Link)
        Write-Host "[installed:$mode] $t -> $dest"
    }
}
