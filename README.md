# Reprise

A lightweight way to run a client project with Claude Code. It keeps decisions, scope
changes and open questions in a few plain Markdown files, and checks new information
against them when something happens: a session starts, a call transcript arrives,
a decision is made, work goes to the client.

The reasoning behind it is in [methodology.md](methodology.md).

## Install

### macOS, Linux, WSL, Git Bash

Clone into a folder where it will stay:

```sh
git clone https://github.com/nikkozdesign/reprise-methodology.git
```

Then add that folder to your `PATH`, so `reprise-init` works from anywhere. From the same terminal,
one line for your shell:

```sh
# zsh (default on macOS)
echo "export PATH=\"$PWD/reprise-methodology:\$PATH\"" >> ~/.zshrc

# bash (Linux, WSL, Git Bash)
echo "export PATH=\"$PWD/reprise-methodology:\$PATH\"" >> ~/.bashrc

# fish
fish_add_path $PWD/reprise-methodology
```

Open a new terminal. `template/` and `packs/` must stay in the same folder as `reprise-init`.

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
reprise-init my-project           # creates a new folder
reprise-init .                    # sets up the current folder
reprise-init my-project --figma   # with the Figma pack
```

If `log.md`, `findings.md`, `frame.md` or `CLAUDE.md` already exists, it lists them and stops.
Other files with the template's names (`AGENTS.md`, `.gitignore`, `todo.md`…) are replaced, so the
project starts from Reprise's versions; a pack's files that already exist are kept.
With a pack flag in a project that already runs on Reprise, `reprise-init . --figma` adds the
pack's files, keeps any that already exist, and prints the rows to add to CLAUDE.md. It runs `git init` if needed
and doesn't commit.

Then fill in two files:

1. `CLAUDE.md` — who's who and what you already know
2. `frame.md` — deadline, who owns scope, what was sold, assumptions

and say "let's start" to Claude.

## Update

### The scripts

Go to the folder you cloned when installing, and pull:

```sh
cd reprise-methodology     # wherever you cloned it
git pull --ff-only
```

`git clone` remembered where the folder came from, so `git pull` downloads the new version from GitHub into it.
`reprise-init` runs from that folder, and the template and the packs are there too, so there is nothing
else to update: the `PATH` entry keeps working.

If you edit Reprise in a separate copy, commit and push there first. Pull only gets what is on GitHub.

### A project that is already running

Projects don't update themselves: `reprise-init` copies the files, and the project stays on the version
it started with. A short project is easier to finish on its version. Otherwise commit the project first,
so the diff is visible, and then:

| what | how |
|---|---|
| `.claude/skills/` | replace Reprise's skills with the new ones and delete those the new version dropped (v4 dropped `phase`). Carry over your own trigger phrases from the `description` lines; leave other skills alone |
| files the project doesn't have | copy from `template/`. v4 added `changes.md`, `todo.md`, `map.md`, `next-time.md` and `rules/`; create `recaps/` |
| `CLAUDE.md` | move over the sections about the method ("Start here", "Reprise", "Rules by task"); keep your facts and people. Replace the `__PACK_RULES__` line with the packs' rows or delete it |
| `AGENTS.md` | make it the pointer from `template/`, with the project's name instead of `__PROJECT__` |
| `log.md`, `findings.md`, `frame.md`, `ideas.md` | keep the content; add new fields as they are needed |
| packs | `reprise-init . --figma` adds missing files and keeps existing ones. To update those, compare them with `packs/figma/files/`; replace the skill, keep `nodes.md` and `figma.md` |

Claude can do this: open it in the project and say "update Reprise from `<path to>/reprise-methodology`,
keep my content as it is, show the diff". What changed and why is at the end of
[methodology.md](methodology.md).

## What you get

```
CLAUDE.md        project context, the main baseline, rules by task
frame.md         deadline and scope owner, what was sold, assumptions, plan
findings.md      unverified claims and open questions, with status
log.md           STOP / SCOPE / DECISION / REJECTED, newest first, your words
changes.md       Claude's work journal: what changed where, on which decision
ideas.md         proposals from calls
todo.md          parked fixes, and LATER items with who and by which event
next-time.md     lessons for the retro
map.md           where things live: documents, outside files, links
rules/           rules for one kind of work
recaps/          notes for the client after a call or a delivery
transcripts/     call recordings (not in git)
inputs/          client materials (not in git)
archive/         finished material
AGENTS.md        pointer to CLAUDE.md for other agents
.claude/skills/  start · transcript · decision · scope · stop · deliver
```

### Packs

| flag | adds |
|---|---|
| `--figma` | skill `figma-drawing` (makes `figma.md`, the project's Figma card, on the first drawing task), `nodes.md`, `rules/review.md` |

A pack is a folder in [`packs/`](packs/); any folder there works as a flag. Details in
[packs/figma/README.md](packs/figma/README.md).

## Day to day

There are no commands to remember. Talk to Claude as usual, and it picks the right skill:

| you say | skill |
|---|---|
| "let's start", "where were we" | `start` |
| "here's the transcript", "we had a call" | `transcript` |
| "we decided", "the client chose", "we're dropping X" | `decision` |
| "the client wants more", "this is out of scope" | `scope` |
| "that's it for today" | `stop` |
| "sent it", "showed it", "handed over", "the phase is signed off" | `deliver` |

"Write it down" works too: Claude puts each piece into the right file and says where.

Each skill can also be called directly, e.g. `/transcript`.

Claude shows its analysis before writing to files and never commits. Commits are yours.
Recaps for the client are drafts: you edit and send them.

To use other trigger phrases, or another language, add them to the `description`
line of each `SKILL.md`.
