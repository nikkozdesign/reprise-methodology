---
name: phase
description: Close a project phase and unload the working files. Use when a phase is delivered or signed off, the project moves to a new stage ("discovery is closed", "moving to UI", "the concept is delivered"), or when the working files have grown past readability.
allowed-tools: Read, Edit, Write, Glob, Bash(date:*), Bash(mkdir:*), Bash(wc:*)
---

Today's date: !`date +%Y-%m-%d`

The valve for all working files. It fires on an event, not on a calendar.

First show the plan — what goes where. Move things only after confirmation.

1. **log.md** — the closed phase's sections go to `archive/log-<from>--<to>.md`, with a first
   line saying which phase it is and where the live log is. log.md keeps the current phase.
2. **findings.md** — closed and cut findings go to `archive/findings-<phase>.md`.
   Go through the open ones with the person, one by one: still relevant, cut deliberately, or lost?
   Write the answer into the status. This is the only backward pass of the phase — don't skip it.
3. **CLAUDE.md** — the "Current phase rules" section goes to `archive/claude-md-<phase>.md`.
   "What we know" stays: facts outlive the phase. A fact that stopped being true is
   rewritten and noted with a line in the log.
4. **ideas.md** — each idea goes into a decision, the next phase or archive/.
5. **frame.md** — if the frame was revised, the old version goes to archive/ and the new one takes its place.

Move wording as is: it's the author's and carries a trace of how they thought at the time.
Don't consolidate for tidiness.

Finish with a line in the log:

    - STOP: closed phase <name> — what went to archive/
