---
name: deliver
description: Something left the team — check the assumptions, write the client recap, then run the valve over the working files. Use when the person says work was "sent", "shown", "handed over", "we had a review", a phase is delivered or signed off, the final handover, or when start offers a cleanup.
allowed-tools: Read, Edit, Write, Glob, Grep, Bash(date:*), Bash(mkdir:*), Bash(wc:*), Bash(git log:*)
---

Today's date: !`date +%Y-%m-%d`

The valve of the method. It fires on an event that happens by itself: work leaves the team. Which kind of
work (a review, a deck, a file, a handover) doesn't matter. When `start` offers a cleanup and the person
says yes, nothing was sent: go straight to step 3, Valve.

Read log.md and changes.md since the previous recap (the newest file in recaps/), frame.md, findings.md,
ideas.md and todo.md.

## 1. Assumptions

For each assumption in frame.md propose a status with the log line that shows it: `holds`,
`broke <date> → <what happened>`, `changed <date> → <what it is now>`. Write after the person confirms.
Broke and changed go into the internal section of the recap.

## 2. Recap for the client

Draft `recaps/YYYY-MM-DD-<what was sent>.md` from DECISION lines in log.md and lines in changes.md since the
previous recap, except `cleanup` lines: they are housekeeping. Full and Short are in the client's language; the internal section in the language of the files.

    # DD.MM · <what was sent or discussed>

    ## Full
    ### Decided
    - <decision> (<who>, <date>)
    ### Changed
    - <what changed, where>
    ### Waiting on you
    - <what we need from the client>

    ## Short
    <one paragraph for a messenger: decided, changed, waiting on you>

    ## For the scope owner — internal, not for the client
    - <SCOPE lines since the previous recap; assumptions that broke or changed in step 1>

Only what the files say: a point with nothing behind it stays out. Show the draft, write it after the
person's ok. The person edits and sends it; you never send anything. The scope owner is named in frame.md.

## 3. Valve

Show one line per candidate:
- every open finding;
- every idea without a final status;
- LATER items in todo.md whose event has passed;
- log.md sections older than the previous recap, as one line: "archive log <from>–<to>?";
- changes.md lines a recap has already covered, as one line.

The person marks each line: keep, close → <what>, cut → <why>, owner <who> · <event>, in work, dropped,
next phase, archive. Then you move the entries and write the statuses in the person's words.
The decision is the person's; moving, statuses and archiving are yours.

- Findings: closed and cut go to `archive/findings-<to>.md`; a closed finding that became a fact gets a
  proposed line for "What we know".
- Log and changes: to `archive/log-<from>--<to>.md` and `archive/changes-<from>--<to>.md`, with a first
  line saying where the live file is.
- Move wording as is: it is the author's and carries a trace of how they thought at the time.

## 4. When a phase closes

Only when the person says a phase is closed or signed off:
- CLAUDE.md, "Current phase rules" → `archive/claude-md-<phase>.md`; "What we know" stays, facts outlive
  the phase;
- if the frame was revised, the old frame.md goes to archive/ and the new one takes its place.

## 5. When the project is handed over

At the final delivery:
- **Plan and fact.** In next-time.md, a table by week: the plan from frame.md, what happened (deliveries,
  decisions that moved the plan, scope changes, assumptions that broke), and the source of each row
  (log line, transcript, commit). It describes the project, not the people: no counts of entries or hours.
- Findings and ideas still open after the valve go to next-time.md with their last status.
- Remind the person that next-time.md is ready for the retro.

## Finish

The cleanup is your work, so it goes into changes.md, at the top:

    - DD.MM · cleanup · <what moved where> · ← deliver: <what was sent, or "start check">

`start` reads the latest `cleanup` line as the date of the latest cleanup. log.md gets no line for it:
the log keeps the person's STOP lines only.
