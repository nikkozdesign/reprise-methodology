# Reprise - sets up the project structure, v4 (Windows)
#
# Same as reprise-init, for Windows without bash.
# Usually run through reprise-init.cmd:
#
#   reprise-init <project-name>          creates a new folder
#   reprise-init .                       sets up the current folder
#   reprise-init <name or .> --figma     the same, with the Figma pack
#   reprise-init . --figma               in a project that already runs on Reprise:
#                                        adds the pack and touches nothing else
#
# Any folder in packs\ is a flag: packs\figma is --figma.
# Works in Windows PowerShell 5.1 and PowerShell 7.
# No param() block on purpose: --figma arrives in $args as plain text.

$ErrorActionPreference = 'Stop'

$Template = Join-Path $PSScriptRoot 'template'
$Packs = Join-Path $PSScriptRoot 'packs'
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

if (-not (Test-Path -LiteralPath $Template -PathType Container)) {
    Write-Host "Template not found: $Template"
    exit 1
}

$Project = $null
$PackList = @()
foreach ($a in $args) {
    $s = [string]$a
    if ($s.StartsWith('-')) {
        $name = $s.TrimStart('-')
        if (-not $name -or -not (Test-Path -LiteralPath (Join-Path (Join-Path $Packs $name) 'files') -PathType Container)) {
            Write-Host "Unknown option: $s"
            $names = Get-ChildItem -LiteralPath $Packs -Directory -ErrorAction SilentlyContinue | ForEach-Object { '--' + $_.Name }
            Write-Host ('Packs available: ' + ($names -join ' '))
            exit 1
        }
        $PackList += $name
    } elseif ($Project) {
        Write-Host "One project at a time: $Project or ${s}?"
        exit 1
    } else {
        $Project = $s
    }
}

if (-not $Project) {
    Write-Host 'Give a project name:  reprise-init my-project'
    Write-Host 'Or a dot to set up the current folder:  reprise-init .'
    Write-Host 'Add --figma for the Figma pack.'
    exit 1
}

if ($Project -eq '.') {
    $Project = Split-Path -Leaf (Get-Location).Path
} else {
    New-Item -ItemType Directory -Force -Path $Project | Out-Null
    Set-Location -LiteralPath $Project
}

# Copies a pack's files into the current folder. A file that already exists is kept.
function Install-Pack([string]$Name, [bool]$Report) {
    $src = (Get-Item -LiteralPath (Join-Path (Join-Path $Packs $Name) 'files')).FullName
    Get-ChildItem -LiteralPath $src -Recurse -Force -File | ForEach-Object {
        $rel = $_.FullName.Substring($src.Length).TrimStart('\', '/')
        if (Test-Path -LiteralPath $rel) {
            if ($Report) { Write-Host "  kept     $rel (already exists)" }
        } else {
            $dir = Split-Path -Parent $rel
            if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
            Copy-Item -LiteralPath $_.FullName -Destination $rel
            if ($Report) { Write-Host "  added    $rel" }
        }
    }
}

# Rows for "Rules by task" in CLAUDE.md from the chosen packs.
function Get-PackRows {
    $rows = @()
    foreach ($p in $PackList) {
        $f = Join-Path (Join-Path $Packs $p) 'rules-by-task.md'
        if (Test-Path -LiteralPath $f) {
            $rows += [System.IO.File]::ReadAllLines($f, $Utf8NoBom) | Where-Object { $_ -ne '' }
        }
    }
    return $rows
}

# Every version of Reprise has log.md and findings.md.
$IsReprise = (Test-Path -LiteralPath 'log.md') -and (Test-Path -LiteralPath 'findings.md')

# A project that already runs on Reprise: add the packs and nothing else.
if ($IsReprise -and $PackList.Count -gt 0) {
    Write-Host ''
    foreach ($p in $PackList) {
        Write-Host "Pack ${p}:"
        Install-Pack $p $true
    }
    Write-Host ''
    $hasRules = (Test-Path -LiteralPath 'CLAUDE.md') -and
        (Select-String -LiteralPath 'CLAUDE.md' -Pattern '^## Rules by task' -Quiet)
    if ($hasRules) {
        Write-Host 'Add these rows to the "Rules by task" table in CLAUDE.md:'
        Write-Host ''
    } else {
        Write-Host 'CLAUDE.md has no "Rules by task" section: the project started before v4.'
        Write-Host 'Add the section with these rows:'
        Write-Host ''
        Write-Host '## Rules by task'
        Write-Host ''
        Write-Host '| before you... | read |'
        Write-Host '|---|---|'
    }
    foreach ($r in @(Get-PackRows)) { Write-Host $r }
    Write-Host ''
    Write-Host 'Nothing else was changed. Commits are yours.'
    Write-Host ''
    exit 0
}

# A new project. These four carry the project's content or context: if any exists, stop.
# Other files with the template's names (AGENTS.md, .gitignore, todo.md...) are replaced on purpose.
$Existing = @('log.md', 'findings.md', 'frame.md', 'CLAUDE.md' | Where-Object { Test-Path -LiteralPath $_ })
if ($Existing.Count -gt 0) {
    Write-Host "Already here: $($Existing -join ' ')"
    Write-Host 'Stopping so nothing gets overwritten.'
    if ($IsReprise) {
        Write-Host 'This is already a Reprise project. To add a pack to it:  reprise-init . --figma'
    } else {
        Write-Host 'Move them aside and run reprise-init again.'
    }
    exit 1
}

# -Force picks up hidden files (.gitignore, .claude).
Get-ChildItem -LiteralPath $Template -Force |
    Copy-Item -Destination . -Recurse -Force
foreach ($d in 'transcripts', 'inputs', 'archive', 'recaps') {
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}
foreach ($p in $PackList) { Install-Pack $p $false }

# Write UTF-8 without a BOM: Set-Content -Encoding UTF8 in 5.1 adds one.
# Replace is literal, so special characters in the name are safe. Line endings are kept as they are.
$rows = @(Get-PackRows)
foreach ($f in 'CLAUDE.md', 'AGENTS.md') {
    $path = Join-Path (Get-Location).Path $f
    $text = [System.IO.File]::ReadAllText($path, $Utf8NoBom)
    $text = $text.Replace('__PROJECT__', $Project)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $block = if ($rows.Count -gt 0) { ($rows -join $nl) + $nl } else { '' }
    $text = $text.Replace('__PACK_RULES__' + $nl, $block)
    [System.IO.File]::WriteAllText($path, $text, $Utf8NoBom)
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
Write-Host '  2. frame.md - deadline, who owns scope, what was sold, assumptions'
Write-Host '  3. run  claude  in this folder and say "let''s start"'
if ($PackList -contains 'figma') {
    Write-Host '  4. figma.md is made on the first drawing task: have the file link and reference screens ready'
}
Write-Host ''
Write-Host 'Then just talk: "here''s the transcript", "we decided...", "sent it to the client", "that''s it for today".'
Write-Host 'Commits are yours.'
Write-Host ''
