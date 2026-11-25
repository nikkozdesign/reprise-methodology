---
name: decision
description: Record a decision in the log and check it against the project baseline. Use when the person reports a decision — "we decided", "we agreed", "we're going with", "the client chose", "we're dropping", "leave it as is".
allowed-tools: Read, Edit, Bash(date:*)
---

Today's date: !`date +%Y-%m-%d`

Read findings.md, "What we know" in CLAUDE.md, and log.md for the current phase.

Answer briefly:

1. **Does it contradict** a finding, a fact or an earlier DECISION? What exactly, and where's the conflict.
2. **What it stands on.** One of three:
   - `F<n>` — a finding;
   - `Name, date` — who decided, if the decision came from the client or the team;
   - `craft` — nothing in the baseline. That's fine, but it should be visible:
     it's defended by taste, not by argument.

Add at the top of today's section in log.md:

    - DECISION: <decision> | <basis> | <ok / conflicts with …>

If something was discarded along with the decision, add a separate line:

    - REJECTED: <what> | <reason>

One line each, in the person's words, plain text: no emoji, warning signs or labels of your own.
The reasoning goes into a working document (map.md lists them); the log line can name it.
Don't invent the reason. If nobody gave one, ask a single question.

If the decision overturns an earlier one, append `→ replaced <date>: <short>` to the old line.
If it closes a finding, set its status to `closed → <decision>`; if a fact came out of it,
propose a line for "What we know".

On a conflict, ask whether it's a deliberate departure or something forgotten. Append the answer
to the line: a deliberate departure should read as deliberate.

When you carry the decision out, the work goes into changes.md, one line per change, pointing back to this entry.
