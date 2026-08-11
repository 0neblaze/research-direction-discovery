[CmdletBinding()]
param(
    [ValidateSet('universal', 'claude-code', 'codex', 'github-copilot', 'opencode')]
    [string]$Agent = 'universal',

    [ValidateSet('user', 'project')]
    [string]$Scope = 'user',

    [string]$Ref = $(if ($env:RDD_REF) { $env:RDD_REF } else { 'main' }),

    [string]$Destination,

    [string]$FromLocal,

    [switch]$Force,

    [switch]$DryRun,

    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$SkillName = 'research-direction-discovery'
$Repository = '0neblaze/research-direction-discovery'
$TempRoot = $null
$StagingDirectory = $null
$BackupDirectory = $null
$BackupRoot = $null
$LockDirectory = $null
$LockOwned = $false
$LockToken = $null
$TargetDirectory = $null

trap {
    [Console]::Error.WriteLine("ERROR: $($_.Exception.Message)")
    exit 1
}

function Show-Usage {
    @'
Install Research Direction Discovery as an Agent Skill.

Usage:
  ./install.ps1 [options]

Options:
  -Agent NAME          universal, claude-code, codex, github-copilot, or opencode
                       (default: universal)
  -Scope SCOPE         user or project (default: user)
  -Ref REF             Git branch, tag, or commit to download (default: main)
  -Destination DIR     Override the parent skills directory
  -FromLocal DIR       Install from a local skill folder or repository checkout
  -Force               Replace an existing install after creating a backup
  -DryRun              Print the resolved source and destination without writing
  -Help                Show this help

Examples:
  ./install.ps1
  ./install.ps1 -Agent claude-code -Scope user
  ./install.ps1 -Agent codex -Scope project -Ref v0.2.0
  ./install.ps1 -FromLocal . -Destination ./tmp/agent-skills
'@
}

function Fail([string]$Message) {
    throw $Message
}

function Test-SafeArchiveEntry([string]$Name) {
    if ([string]::IsNullOrWhiteSpace($Name)) {
        return $true
    }

    if ([System.IO.Path]::IsPathRooted($Name)) {
        return $false
    }

    if ($Name.Contains(':')) {
        return $false
    }

    $segments = $Name -split '[\\/]'
    return -not ($segments -contains '..')
}

function Test-SafeArchiveType([object]$Entry) {
    $UnixMode = (($Entry.ExternalAttributes -shr 16) -band 0xFFFF)
    $UnixType = ($UnixMode -band 0xF000)
    $DosReparsePoint = ($Entry.ExternalAttributes -band [int][System.IO.FileAttributes]::ReparsePoint) -ne 0

    if ($DosReparsePoint) {
        return $false
    }

    return $UnixType -eq 0 -or $UnixType -eq 0x4000 -or $UnixType -eq 0x8000
}

function Assert-NoReparseAncestor([string]$Path) {
    $Probe = [System.IO.Path]::GetFullPath($Path)
    while ($true) {
        $Item = Get-Item -LiteralPath $Probe -Force -ErrorAction SilentlyContinue
        if ($null -ne $Item) {
            if ($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                Fail "Destination path contains a symbolic link or reparse point: $($Item.FullName)"
            }
        }

        $Parent = [System.IO.Path]::GetDirectoryName($Probe)
        if ([string]::IsNullOrWhiteSpace($Parent) -or $Parent -eq $Probe) {
            break
        }
        $Probe = $Parent
    }
}

function Test-PathWithin([string]$Parent, [string]$Candidate) {
    $Separator = [System.IO.Path]::DirectorySeparatorChar
    $ParentPrefix = [System.IO.Path]::GetFullPath($Parent).TrimEnd([char[]]@('/', '\')) + $Separator
    $CandidatePath = [System.IO.Path]::GetFullPath($Candidate)
    $Comparison = if ($Separator -eq '\') {
        [System.StringComparison]::OrdinalIgnoreCase
    }
    else {
        [System.StringComparison]::Ordinal
    }
    return $CandidatePath.StartsWith($ParentPrefix, $Comparison)
}

function Resolve-LocalSkill([string]$Path) {
    $Resolved = (Resolve-Path -LiteralPath $Path -ErrorAction Stop).Path
    if (Test-Path -LiteralPath (Join-Path $Resolved 'SKILL.md') -PathType Leaf) {
        return $Resolved
    }

    $Nested = Join-Path $Resolved "skills/$SkillName"
    if (Test-Path -LiteralPath (Join-Path $Nested 'SKILL.md') -PathType Leaf) {
        return $Nested
    }

    Fail "Local source does not contain $SkillName/SKILL.md: $Path. No destination files were changed."
}

function Assert-SkillSource([string]$Path) {
    $RootItem = Get-Item -LiteralPath $Path -Force -ErrorAction Stop
    if ($RootItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        Fail "Source is a symbolic link or reparse point: $Path. No destination files were changed."
    }

    $SkillFile = Join-Path $Path 'SKILL.md'
    if (-not (Test-Path -LiteralPath $SkillFile -PathType Leaf)) {
        Fail "Source does not contain SKILL.md: $Path. No destination files were changed."
    }

    $NameMatch = Select-String -LiteralPath $SkillFile -Pattern '^name:\s*research-direction-discovery\s*$' -Quiet
    if (-not $NameMatch) {
        Fail 'Source SKILL.md has an unexpected name. No destination files were changed.'
    }

    $ReparsePoint = Get-ChildItem -LiteralPath $Path -Recurse -Force |
        Where-Object { $_.Attributes -band [System.IO.FileAttributes]::ReparsePoint } |
        Select-Object -First 1
    if ($null -ne $ReparsePoint) {
        Fail "Source contains a symbolic link or reparse point: $($ReparsePoint.FullName). No destination files were changed."
    }
}

if ($Help) {
    Show-Usage
    exit 0
}

if ([string]::IsNullOrWhiteSpace($Ref) -or $Ref.StartsWith('-') -or $Ref -notmatch '^[A-Za-z0-9._/-]+$') {
    Fail "Invalid ref: $Ref"
}

if ($Destination) {
    $SkillsDirectory = [System.IO.Path]::GetFullPath($Destination)
}
elseif ($Scope -eq 'project') {
    if ($Agent -eq 'claude-code') {
        $SkillsDirectory = Join-Path (Get-Location).Path '.claude/skills'
    }
    else {
        $SkillsDirectory = Join-Path (Get-Location).Path '.agents/skills'
    }
}
else {
    $HomeDirectory = [Environment]::GetFolderPath('UserProfile')
    if ([string]::IsNullOrWhiteSpace($HomeDirectory)) {
        Fail 'The user home directory could not be resolved. Use -Destination to provide an installation directory.'
    }

    if ($Agent -eq 'claude-code') {
        $SkillsDirectory = Join-Path $HomeDirectory '.claude/skills'
    }
    else {
        $SkillsDirectory = Join-Path $HomeDirectory '.agents/skills'
    }
}

$SkillsDirectory = [System.IO.Path]::GetFullPath($SkillsDirectory)
$FileSystemRoot = [System.IO.Path]::GetPathRoot($SkillsDirectory)
if ([string]::IsNullOrWhiteSpace($SkillsDirectory) -or $SkillsDirectory -eq $FileSystemRoot) {
    Fail "Refusing unsafe destination directory: $SkillsDirectory"
}
Assert-NoReparseAncestor $SkillsDirectory

$TargetDirectory = Join-Path $SkillsDirectory $SkillName
$SourceDescription = if ($FromLocal) { "local:$FromLocal" } else { "https://github.com/$Repository@$Ref" }

if ($DryRun) {
    if ($FromLocal) {
        $DrySourceDirectory = Resolve-LocalSkill $FromLocal
        Assert-SkillSource $DrySourceDirectory
    }
    else {
        if (-not (Get-Command Invoke-WebRequest -ErrorAction SilentlyContinue)) {
            Fail 'Required command not found: Invoke-WebRequest. No destination files were changed.'
        }
        if (-not (Get-Command Expand-Archive -ErrorAction SilentlyContinue)) {
            Fail 'Required command not found: Expand-Archive. No destination files were changed.'
        }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
    }

    Write-Output 'Dry run only; no files were changed.'
    Write-Output "Source: $SourceDescription"
    Write-Output "Agent: $Agent"
    Write-Output "Scope: $Scope"
    Write-Output "Destination: $TargetDirectory"
    Write-Output "Existing destination: $(if (Test-Path -LiteralPath $TargetDirectory) { 'yes' } else { 'no' })"
    exit 0
}

try {
    if ($FromLocal) {
        $SourceDirectory = Resolve-LocalSkill $FromLocal
    }
    else {
        $TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("research-direction-discovery-" + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $TempRoot -Force | Out-Null
        $Archive = Join-Path $TempRoot 'source.zip'
        $Extracted = Join-Path $TempRoot 'extracted'
        New-Item -ItemType Directory -Path $Extracted -Force | Out-Null

        $Url = "https://codeload.github.com/$Repository/zip/$Ref"
        Write-Output "Downloading $Url"
        Invoke-WebRequest -Uri $Url -OutFile $Archive -UseBasicParsing

        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $Zip = [System.IO.Compression.ZipFile]::OpenRead($Archive)
        try {
            foreach ($Entry in $Zip.Entries) {
                if (-not (Test-SafeArchiveEntry $Entry.FullName)) {
                    Fail 'Archive contains an unsafe path. No destination files were changed.'
                }
                if (-not (Test-SafeArchiveType $Entry)) {
                    Fail 'Archive contains a link or special-file entry. No destination files were changed.'
                }
            }
        }
        finally {
            $Zip.Dispose()
        }

        Expand-Archive -LiteralPath $Archive -DestinationPath $Extracted -Force
        $Candidates = @(Get-ChildItem -LiteralPath $Extracted -Recurse -Filter 'SKILL.md' -File |
            Where-Object { $_.FullName -replace '\\', '/' -match "/skills/$SkillName/SKILL\.md$" })
        if ($Candidates.Count -ne 1) {
            Fail "Expected exactly one $SkillName skill in the archive; found $($Candidates.Count). No destination files were changed."
        }
        $SourceDirectory = $Candidates[0].Directory.FullName
    }

    Assert-SkillSource $SourceDirectory

    if (Test-PathWithin $SourceDirectory $TargetDirectory) {
        Fail "Destination must not be inside the source skill directory: $TargetDirectory"
    }

    New-Item -ItemType Directory -Path $SkillsDirectory -Force | Out-Null
    $LockDirectory = Join-Path $SkillsDirectory ".$SkillName.install.lock"
    try {
        New-Item -ItemType Directory -Path $LockDirectory -ErrorAction Stop | Out-Null
    }
    catch {
        Fail "Another installation is in progress or a stale lock exists: $LockDirectory. Confirm no installer is running before removing a stale lock."
    }
    $LockToken = Join-Path $LockDirectory ("owner-$PID-" + [guid]::NewGuid().ToString('N'))
    try {
        New-Item -ItemType File -Path $LockToken -ErrorAction Stop | Out-Null
        $LockOwned = $true
    }
    catch {
        Remove-Item -LiteralPath $LockDirectory -Force -ErrorAction SilentlyContinue
        $LockDirectory = $null
        $LockToken = $null
        Fail 'Could not create installer lock ownership marker.'
    }

    if (Test-Path -LiteralPath $TargetDirectory) {
        $TargetItem = Get-Item -LiteralPath $TargetDirectory -Force
        if ($TargetItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            Fail "Destination is a symbolic link or reparse point; refusing to replace it: $TargetDirectory"
        }

        if (-not $Force) {
            Fail "Skill is already installed at $TargetDirectory. Re-run with -Force to replace it. No files were changed."
        }
    }

    $StagingDirectory = Join-Path $SkillsDirectory (".$SkillName.install." + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $StagingDirectory | Out-Null

    Get-ChildItem -LiteralPath $SourceDirectory -Force |
        Copy-Item -Destination $StagingDirectory -Recurse -Force
    Assert-SkillSource $StagingDirectory

    if (Test-Path -LiteralPath $TargetDirectory) {
        $Timestamp = [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssZ')
        $BackupRoot = "$TargetDirectory.backup-$Timestamp-$([guid]::NewGuid().ToString('N'))"
        New-Item -ItemType Directory -Path $BackupRoot | Out-Null
        $BackupDirectory = Join-Path $BackupRoot 'previous'
        Move-Item -LiteralPath $TargetDirectory -Destination $BackupDirectory
    }

    if (Test-Path -LiteralPath $TargetDirectory) {
        if ($BackupDirectory) {
            Fail "Destination changed during installation; refusing to overwrite it. Previous installation remains at: $BackupDirectory"
        }
        Fail "Destination appeared during installation; refusing to overwrite it: $TargetDirectory"
    }

    $StagingName = [System.IO.Path]::GetFileName($StagingDirectory)
    [System.IO.Directory]::Move($StagingDirectory, $TargetDirectory)
    $NestedStaging = Join-Path $TargetDirectory $StagingName
    if (Test-Path -LiteralPath $NestedStaging) {
        $StagingDirectory = $NestedStaging
        Fail "Destination changed during the final move; installation was not completed: $TargetDirectory"
    }
    $StagingDirectory = $TargetDirectory
    Assert-SkillSource $TargetDirectory
    $StagingDirectory = $null

    Write-Output "Installed $SkillName"
    Write-Output "Destination: $TargetDirectory"
    Write-Output "Source: $SourceDescription"
    if ($BackupDirectory) {
        Write-Output "Previous installation backup: $BackupDirectory"
    }
}
catch {
    $FailureMessage = $_.Exception.Message
    if ($StagingDirectory -and (Test-Path -LiteralPath $StagingDirectory)) {
        try {
            Remove-Item -LiteralPath $StagingDirectory -Recurse -Force
            $StagingDirectory = $null
        }
        catch {
            [Console]::Error.WriteLine("ERROR: Could not remove failed staging directory: $StagingDirectory")
        }
    }
    if ($BackupDirectory -and (Test-Path -LiteralPath $BackupDirectory) -and -not (Test-Path -LiteralPath $TargetDirectory)) {
        try {
            Move-Item -LiteralPath $BackupDirectory -Destination $TargetDirectory
            $BackupDirectory = $null
            if ($BackupRoot -and (Test-Path -LiteralPath $BackupRoot)) {
                Remove-Item -LiteralPath $BackupRoot -Force
                $BackupRoot = $null
            }
            Write-Warning "Restored the previous installation after failure: $TargetDirectory"
        }
        catch {
            [Console]::Error.WriteLine("ERROR: Automatic rollback failed. Previous installation remains at: $BackupDirectory")
        }
    }
    elseif ($BackupDirectory -and (Test-Path -LiteralPath $BackupDirectory)) {
        [Console]::Error.WriteLine("ERROR: Previous installation remains at: $BackupDirectory")
    }
    [Console]::Error.WriteLine("ERROR: $FailureMessage")
    exit 1
}
finally {
    if ($StagingDirectory -and (Test-Path -LiteralPath $StagingDirectory)) {
        try {
            Remove-Item -LiteralPath $StagingDirectory -Recurse -Force
        }
        catch {
            Write-Warning "Could not remove staging directory: $StagingDirectory"
        }
    }
    if ($TempRoot -and (Test-Path -LiteralPath $TempRoot)) {
        try {
            Remove-Item -LiteralPath $TempRoot -Recurse -Force
        }
        catch {
            Write-Warning "Could not remove temporary directory: $TempRoot"
        }
    }
    if ($BackupRoot -and (Test-Path -LiteralPath $BackupRoot) -and -not (Test-Path -LiteralPath $BackupDirectory)) {
        try {
            Remove-Item -LiteralPath $BackupRoot -Force
            $BackupRoot = $null
        }
        catch {
            Write-Warning "Could not remove empty backup directory: $BackupRoot"
        }
    }
    if ($LockOwned -and $LockToken -and (Test-Path -LiteralPath $LockToken)) {
        try {
            Remove-Item -LiteralPath $LockToken -Force
            Remove-Item -LiteralPath $LockDirectory -Force
            $LockDirectory = $null
            $LockToken = $null
        }
        catch {
            Write-Warning "Could not remove installer lock: $LockDirectory"
        }
    }
    elseif ($LockOwned) {
        Write-Warning "Installer lock ownership changed; preserving lock: $LockDirectory"
    }
}
