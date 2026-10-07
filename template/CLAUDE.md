# __PROJECT__ — project context

<!-- One or two lines: what we're doing, for whom, who's doing it. -->

## Who's who

<!-- Name — role, side, city, how to reach them. How the name comes out in transcripts if it gets mangled. -->
-

## What we know — don't ask again

Facts with an anchor: a quote, who said it, a date or timestamp. Closed findings that became
facts move here. When a fact changes, it's rewritten here and the change goes as a line in log.md.

-

## Reprise — how the project is run

The project frame (deadline, what was sold, assumptions) is in `frame.md`.

| file | what's in it | how entries leave it |
|---|---|---|
| `frame.md` | deadline, what was sold, assumptions | changes only when the agreement is revised |
| `findings.md` | unverified claims and open questions, with status | closed go to archive/ when a phase closes; facts go to "What we know" |
| `log.md` | STOP / SCOPE / DECISION / REJECTED | archived by phase |
| `ideas.md` | proposals from calls, not decisions | when a phase closes: into a decision, the next phase or archive/ |
| `transcripts/` | call recordings — the main source | not in git |
| `inputs/` | client materials | not in git |
| `archive/` | finished material | don't pull into decisions without checking the log |

### Events

The person speaks in plain words, not commands. Recognising the event and doing your part is the model's job.

| what the person said | what to do |
|---|---|
| gave a transcript, "look at the call", "we had a call" | skill `transcript` |
| "we decided", "we agreed", "the client chose", "we're dropping" | skill `decision` |
| a new requirement, "the client wants more", "this is out of scope" | skill `scope` |
| "that's it for today", "stop", "let's wrap up" | skill `stop` |
| a phase is delivered or signed off, working files stopped being readable | skill `phase` |
| asks for call prep | answer in chat, don't write to files |

### Writing rules

- Show the analysis before writing to files; write after confirmation. The exception is STOP.
- Log: newest first, within a day too. A new entry goes at the top of today's section.
  One line per entry, two at most. The reasoning lives in working documents; the log remembers what happened.
- There are four entry types. Don't invent your own types, markers, emoji or fields.
- Quotes verbatim, with an anchor. Don't fill gaps; if a point is empty, say so.
- In findings, our own conclusion is marked "conclusion", anything unproven "hypothesis".
- The wording in the files is the author's. Don't rewrite it for tidiness.
- Don't count days or rate productivity. State describes the project, not the person.
- Don't run git add or git commit: the person commits.

## Current phase rules

<!-- Working rules that hold only for this phase. They move to archive/ when the phase closes. -->
