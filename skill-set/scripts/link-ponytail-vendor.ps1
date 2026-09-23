#Requires -Version 5.1
<#
.SYNOPSIS
  Create directory junctions for ponytail monorepo skills at the user skills root.

.DESCRIPTION
  ponytail upstream lives in ponytail-upstream/ (git submodule). Agent skill
  discovery expects top-level */SKILL.md folders, so this script links each
  upstream skill folder into the skills root without copying files.

  Safe to re-run: removes stale junctions before recreating them.
#>
param(
    [Parameter()]
    [string]$SkillsRoot = ""
)

if (-not $SkillsRoot) {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    if (-not $scriptDir) {
        $scriptDir = Split-Path -Parent $PSCommandPath
    }
    $SkillsRoot = (Resolve-Path (Join-Path $scriptDir "..\..")).Path
}

$upstream = Join-Path $SkillsRoot "ponytail-upstream"
$skillsPath = Join-Path $upstream "skills"

if (-not (Test-Path $skillsPath)) {
    Write-Error "Missing ponytail skills path: $skillsPath. Run: git submodule update --init ponytail-upstream"
    exit 1
}

$skillFolders = @(
    "ponytail",
    "ponytail-audit",
    "ponytail-debt",
    "ponytail-gain",
    "ponytail-help",
    "ponytail-review"
)

foreach ($name in $skillFolders) {
    $source = Join-Path $skillsPath $name
    $target = Join-Path $SkillsRoot $name

    if (-not (Test-Path $source)) {
        Write-Error "Upstream skill folder not found: $source"
        exit 1
    }

    if (Test-Path $target) {
        $item = Get-Item $target -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            cmd /c rmdir "$target" 2>$null
        } elseif ($item.PSIsContainer) {
            Write-Error "Refusing to replace non-junction folder: $target"
            exit 1
        }
    }

    New-Item -ItemType Junction -Path $target -Target $source | Out-Null
    Write-Host "Linked $name -> $source"
}

Write-Host "Ponytail vendor links ready under $SkillsRoot"
