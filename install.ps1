<#
.SYNOPSIS
    Installs or syncs all 229 skills globally for Antigravity, Claude Code, and/or Gemini CLI on Windows.
.EXAMPLE
    .\install.ps1
    .\install.ps1 -Target Antigravity
    .\install.ps1 -Target All
#>
param(
    [ValidateSet("Antigravity", "Claude", "GeminiCLI", "All")]
    [string]$Target = "Antigravity"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

$Targets = @()
if ($Target -in @("Antigravity", "All")) {
    $Targets += Join-Path $HOME ".gemini\config\skills"
}
if ($Target -in @("Claude", "All")) {
    $Targets += Join-Path $HOME ".claude\skills"
}
if ($Target -in @("GeminiCLI", "All")) {
    $Targets += Join-Path $HOME ".gemini\skills"
}

$SkillDirs = Get-ChildItem -Path $RepoRoot -Directory | Where-Object {
    Test-Path (Join-Path $_.FullName "SKILL.md")
}

foreach ($Dest in $Targets) {
    New-Item -ItemType Directory -Path $Dest -Force | Out-Null
    $Count = 0
    foreach ($Skill in $SkillDirs) {
        $TargetDir = Join-Path $Dest $Skill.Name
        if (Test-Path $TargetDir) {
            Remove-Item -Path $TargetDir -Recurse -Force
        }
        Copy-Item -Path $Skill.FullName -Destination $TargetDir -Recurse -Force
        $Count++
    }
    Write-Host "Installed $Count skills to $Dest" -ForegroundColor Green
}
