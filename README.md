# Reprise

A lightweight way to run a client project with Claude Code. It keeps decisions, scope
changes and open questions in a few plain Markdown files, and checks new information
against them when something happens: a call transcript arrives, a decision is made,
a phase is delivered.

The reasoning behind it is in [methodology.md](methodology.md).

## Install

### macOS, Linux, WSL, Git Bash

```sh
git clone https://github.com/nikkozdesign/reprise-methodology.git
mkdir -p ~/bin
ln -s "$PWD/reprise-methodology/reprise-init" ~/bin/reprise-init
```

`~/bin` must be on your `PATH`. The script finds `template/` through the symlink,
so keep `reprise-init` and `template/` together.

### Windows (PowerShell or cmd)

```powershell
git clone https://github.com/nikkozdesign/reprise-methodology.git
```

Add the `reprise-methodology` folder to your `PATH` (Settings → System → About →
Advanced system settings → Environment Variables → `Path` → New), then open a new
terminal. `reprise-init` runs `reprise-init.cmd`, which calls `reprise-init-win.ps1`
with execution policy bypassed for that run only. Works with Windows PowerShell 5.1
and PowerShell 7.

## Start a project

```sh
reprise-init my-project   # creates a new folder
reprise-init .            # sets up the current folder
```

It refuses to run if `log.md`, `findings.md`, `frame.md` or `CLAUDE.md` already exist.
It runs `git init` if needed and doesn't commit.

Then fill in two files:

1. `CLAUDE.md` — who's who and what you already know
2. `frame.md` — deadline, what was sold, assumptions

## What you get

```
CLAUDE.md        project context and the main baseline
frame.md         deadline, what was sold, assumptions
findings.md      unverified claims and open questions, with status
log.md           STOP / SCOPE / DECISION / REJECTED, newest first
ideas.md         proposals from calls
transcripts/     call recordings (not in git)
inputs/          client materials (not in git)
archive/         finished material, by phase
AGENTS.md        pointer to CLAUDE.md for other agents
.claude/skills/  transcript · decision · scope · stop · phase
```

## Day to day

There are no commands to remember. Talk to Claude as usual, and it picks the right skill:

| you say | skill |
|---|---|
| "here's the transcript", "we had a call" | `transcript` |
| "we decided", "the client chose", "we're dropping X" | `decision` |
| "the client wants more", "this is out of scope" | `scope` |
| "that's it for today" | `stop` |
| "the phase is signed off" | `phase` |

Each skill can also be called directly, e.g. `/transcript`.

Claude shows its analysis before writing to files and never commits. Commits are yours.

To use other trigger phrases, or another language, add them to the `description`
line of each `SKILL.md`.
