# __PROJECT__ — project context

<!-- One or two lines: what we're doing, for whom, who's doing it. -->

## Start here

Before the first task of a session, run the `start` skill. Its answer is how the person checks
that you read this file.

Rules for one kind of work live in `rules/`, listed in "Rules by task" below. Procedures live in
`.claude/skills/<name>/SKILL.md`. `AGENTS.md` points here. Paths resolve from the repository root.

## Language

<!-- The language of the files, and of chat. Quotes from calls stay verbatim; if the files are in another
     language, give a translation with the original in parentheses. -->

## Who's who

<!-- Name — role, side, city, how to reach them. How the name comes out in transcripts if it gets mangled. -->
-

## Working here if you're not the lead

<!-- Who leads the project and the repo. Delete this section if only one person works here. -->
- If the person isn't the lead, ask their name at the start; it goes into their log entries.
- A decision from someone else is a proposal until the lead confirms it: log it as
  `STOP: proposed — <what> (<name>)`; the lead turns it into a DECISION.
- People commit their own work; agents never commit.

## What we know — don't ask again

Facts with an anchor: a quote, who said it, a date or timestamp. Closed findings that became
facts move here. When a fact changes, it's rewritten here and the change goes as a line in log.md.
This is the baseline every day's work is checked against.

-

## Reprise — how the project is run

| file | what's in it | how entries leave it |
|---|---|---|
| `frame.md` | deadline, scope owner, what was sold, assumptions with status | text changes when the agreement is revised; `deliver` updates assumption statuses |
| `findings.md` | unverified claims and open questions, with status | `deliver`: closed, cut or given an owner; at the final delivery the rest goes to next-time.md |
| `log.md` | STOP / SCOPE / DECISION / REJECTED, in the person's words | `deliver`: sections older than the previous recap go to archive/ |
| `changes.md` | the agent's work journal: what changed where, on which decision | archived once a recap has covered it |
| `ideas.md` | proposals from calls, not decisions | `deliver`: into work, dropped or next phase |
| `todo.md` | parked fixes, and LATER items with who, event and placeholder | deleted when done; `start` shows LATER items whose event has come |
| `next-time.md` | lessons for the retro, as they happen | read at the retro |
| `map.md` | where things live: documents, outside files, links | kept current |
| `recaps/` | notes for the client after a call or a delivery | stay: they show what the client was told |
| `transcripts/` | call recordings — the main source | not in git |
| `inputs/` | client materials | not in git |
| `archive/` | finished material | don't pull into decisions without checking the log |

### Events

The person speaks in plain words, not commands. Recognising the event and doing your part is the model's job.

| what the person said | what to do |
|---|---|
| starts a session or brings a new task, "let's start" | skill `start` |
| gave a transcript, "look at the call", "we had a call" | skill `transcript` |
| "we decided", "we agreed", "the client chose", "we're dropping" | skill `decision` |
| a new requirement, "the client wants more", "this is out of scope" | skill `scope` |
| "that's it for today", "stop", "let's wrap up" | skill `stop` |
| "sent", "showed", "handed over", "we had a review", a phase is signed off | skill `deliver` |
| "write it down", "put it in the log", "note this" | sort it yourself: a decision → `log.md`, unverified → `findings.md`, a settled fact → "What we know", for later → `todo.md`, work done → `changes.md`. Say in one line where each piece went |
| asks for call prep | answer in chat, don't write to files |

### Writing rules

- Show the analysis before writing to files; write after confirmation. The exception is STOP.
- log.md holds what the person decided and said, in their words. What you did goes to changes.md.
- Log: newest first, within a day too. A new entry goes at the top of today's section.
  One line per entry, two at most. The reasoning lives in working documents; the log remembers what happened.
- The log has four entry types. Entries are plain text in their formats: no types, markers, emoji or fields of your own.
- Quotes verbatim, with an anchor. Don't fill gaps; if a point is empty, say so.
- In findings, our own conclusion is marked "conclusion", anything unproven "hypothesis".
- The wording in the files is the author's. Don't rewrite it for tidiness.
- Don't count days or rate productivity. State describes the project, not the person.
- Don't run git add or git commit: the person commits.

## Rules by task

Read the file before that kind of work; each file is the only source for its rules.
A rule that holds for one kind of work goes into `rules/<kind>.md` and gets a row here.

| before you… | read |
|---|---|
__PACK_RULES__

## Current phase rules

<!-- Working rules that hold only for this phase. They move to archive/ when the phase closes. -->
