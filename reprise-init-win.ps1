# Reprise - sets up the project structure, v3 (Windows)
#
# Same as reprise-init, for Windows without bash.
# Usually run through reprise-init.cmd:
#
#   reprise-init <project-name>   creates a new folder
#   reprise-init .                sets up the current folder
#
# Works in Windows PowerShell 5.1 and PowerShell 7.

param([string]$Project)

$ErrorActionPreference = 'Stop'

$Template = Join-Path $PSScriptRoot 'template'

if (-not (Test-Path -LiteralPath $Template -PathType Container)) {
    Write-Host "Template not found: $Template"
    exit 1
}

if (-not $Project) {
    Write-Host 'Give a project name:  reprise-init my-project'
    Write-Host 'Or a dot to set up the current folder:  reprise-init .'
    exit 1
}

if ($Project -eq '.') {
    $Project = Split-Path -Leaf (Get-Location).Path
} else {
    New-Item -ItemType Directory -Force -Path $Project | Out-Null
    Set-Location -LiteralPath $Project
}

foreach ($f in 'log.md', 'findings.md', 'frame.md', 'CLAUDE.md') {
    if (Test-Path -LiteralPath $f) {
        Write-Host "$f already exists here. Stopping so nothing gets overwritten."
        exit 1
    }
}

# -Force picks up hidden files (.gitignore, .claude).
Get-ChildItem -LiteralPath $Template -Force |
    Copy-Item -Destination . -Recurse -Force
foreach ($d in 'transcripts', 'inputs', 'archive') {
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

# Write UTF-8 without a BOM: Set-Content -Encoding UTF8 in 5.1 adds one.
# Replace is literal, so special characters in the name are safe.
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
foreach ($f in 'CLAUDE.md', 'AGENTS.md') {
    $path = Join-Path (Get-Location).Path $f
    $text = [System.IO.File]::ReadAllText($path, $Utf8NoBom)
    [System.IO.File]::WriteAllText($path, $text.Replace('__PROJECT__', $Project), $Utf8NoBom)
}

if (-not (Test-Path -LiteralPath '.git')) {
    if (Get-Command git -ErrorAction SilentlyContinue) {
        git init -q
    } else {
        Write-Host 'git not found, so no repository was created. Install git and run  git init.'
    }
}

Write-Host ''
Write-Host "Done: $((Get-Location).Path)"
Write-Host ''
Write-Host "  1. CLAUDE.md - who's who and what you already know"
Write-Host '  2. frame.md - deadline, what was sold, assumptions'
Write-Host '  3. run  claude  in this folder'
Write-Host ''
Write-Host 'Then just talk: "here''s the transcript", "we decided...", "that''s it for today".'
Write-Host 'Commits are yours.'
Write-Host ''
