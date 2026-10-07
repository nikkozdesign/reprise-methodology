# Reprise — methodology, v3

This describes intent and reasons, not just mechanics: the next audit should judge drift
from the task, not mismatch with a template.

v1 launched on 01.09.2026 on a real client project. v3 dates from 06.10.2026, after five weeks of practice:
163 decisions, 96 STOPs, 28 scope changes, 4 rejected options, 47 transcripts.
What changed and why is at the end.

---

## The problem the method solves

Information gets stored but doesn't come back when it's needed.
You write down findings → two weeks later you design past them → at the review someone asks
why you didn't account for it. Storage and search worked; the moment didn't — you don't know
what exactly you need to remember.

So what's needed is not an archive but **a check against a fixed baseline, triggered
by an event**.

The second layer: it's hard to tell a client "the conditions have changed". In the moment
there's no evidence, so the sentence sounds like an excuse and the conversation turns into
a conversation about you. An accumulated record of scope drift turns it into a conversation
about the work.

## Principles

Each comes with its reason; without one, a violation can't be recognised.

1. **Baseline separate from flow.** `CLAUDE.md` ("What we know"), `frame.md` and `findings.md`
   are what gets checked against; `log.md` is what happens. If the baseline drifts along
   with the entries, there's nothing to diff against.

2. **Triggers are external.** Every action hangs on an event that happens by itself:
   a transcript arrives, a decision is made, the day ends, a phase is delivered. Nothing
   requires remembering to start — initiation is the most expensive resource, and it's the
   first to break in a bad week. A calendar is not an event.

3. **The person speaks plainly; the model recognises the event.** Commands don't get
   remembered. "Here's the transcript" should start the same check a slash command would.
   A procedure that only runs when called by name doesn't run.

4. **The system doesn't judge the person.** No counters, streaks, percentages, gaps for
   missed days, activity timelines. State describes the project. Otherwise entering the
   system becomes frightening, and it dies.

5. **Every entry degrades gracefully.** The full ritual needs resources a bad day doesn't
   have. The minimal form (one `STOP` line) must always work. Design for the worst week;
   a good one is a bonus.

6. **Every file has a valve.** A mechanism by which entries close or leave. A file without
   a valve turns into an archive nobody reads. The valve fires on a phase change — an event
   that happens by itself.

7. **Content from the person, formatting from the model.** Only the person knows what
   happened and why. Finding, checking, formatting — that's the model's job.
   A log written from guesses loses its function as evidence.
   It follows that the model doesn't invent types, markers or fields. A model's own marker
   looks like an authored entry and replaces content with formatting.

8. **An entry is cheaper than a conversation.** Twenty to thirty seconds per event.
   A field nobody can fill makes the entry more expensive — and it stops being filled.

## Structure

```
CLAUDE.md        context and the main baseline: who's who · what we know (facts
                 with an anchor) · how the project is run · current phase rules
frame.md         the frame: deadline, what was sold, assumptions. No hours
findings.md      unverified claims and open questions, ≤4 lines, with status
log.md           STOP / SCOPE / DECISION / REJECTED, newest first
ideas.md         proposals from calls, each with what it "stands on"
transcripts/     call recordings — the main source, not in git
inputs/          client materials, not in git
archive/         finished material, by phase
AGENTS.md        pointer to CLAUDE.md for other agents
.claude/skills/  transcript · decision · scope · stop · phase
```

The method doesn't prescribe the project's working documents (architecture, principles,
benchmarks, research), but there's one rule: the reasoning lives there, the log only
remembers what was decided.

## Events

| event | skill | what it does |
|---|---|---|
| a transcript arrives | `transcript` | extracts decisions, scope, promises, ideas, questions; checks against the baseline; backward pass over open findings; shows before writing |
| a decision is made | `decision` | checks against findings and facts, records the basis, marks the overturned entry `→ replaced` |
| scope changes | `scope` | checks against assumptions: fits / displaces / out of frame |
| end of work | `stop` | one line |
| a phase is delivered | `phase` | valve for all files; backward pass with the person |
| call prep | — | answered in chat, not written to files |

Skills are prepared procedures, not a separate mechanism. The same can be said in plain
words, and that's the main path.

## Formats

```
- STOP: <where we stopped>
- SCOPE: <what changed> | <A> | <fits / displaces … / out of frame>
- DECISION: <decision> | <F<n> / Name, date / craft> | <ok / conflicts with …>
- REJECTED: <what> | <reason>
```

The `Name, date` basis came from practice: in client work a decision is defended by whoever
made it, not by a finding. On the first project, 121 of 163 decisions were recorded this way.

## Known failure modes

Observed in practice, not hypothetical.

- **Growth past readability.** An audit file reached 700 lines in nine days; three points
  were actually used. Cured by the phase-change valve and the "one line, two at most" rule
- **Orphaned findings.** A finding exists, there's no decision, no trigger, and it's lost
  silently. On the first project, three open findings sat for five weeks. Cured by the backward pass
  in `transcript` — every call — and in `phase`
- **Rejected options aren't remembered.** The decision lives in the mockup; the rejected
  option lives nowhere. A separate command didn't take (4 entries against 163 decisions):
  the rejected option is recorded together with the decision
- **Calendar ritual.** `/week` on Friday evening never ran once. Friday evening is the last
  thing you want to spend on this
- **Field without an owner.** Hours in SCOPE: 2 of 28 entries had a number, 19 said
  "to be clarified". The deadline is fixed and someone else runs scope — "how many hours"
  is a question for the wrong person
- **A command you have to remember.** Six commands, all blocked from model invocation.
  The person said "here's the transcript", and the check never started
- **Model markers.** 25 STOP lines carried ⚠️ that the person never added. Open questions
  went into the log with no status and no valve, instead of into findings
- **Prep as archive.** Call-prep files piled up in the repo. Prep history doesn't come back;
  transcripts do

## What the audit should not do

- Don't consolidate for tidiness. A change that doesn't change what the system returns
  isn't worth making
- Don't add new rituals or fields. Every field is a cost on every entry
- Don't propose metrics, dashboards or habit trackers
- Don't rewrite wording in the files: it's the author's and carries a trace of how
  they thought at the time
- Don't restore a previous version for the sake of matching a scheme

## What the audit should check

Order matters: first whether the method works, then how the files look.

1. **Return.** How many times did the baseline change the course of work: catch
   a contradiction, a scope change, a forgotten finding. If zero, file size isn't the issue
2. **Firing.** Do skills start from plain speech. What the person does in words, bypassing
   the procedure, is the real trigger
3. **Valves.** For each file: how entries leave it
4. **What gets read.** Which files feed the check, and which only grow
5. **Orphaned findings** older than two weeks
6. **Judgement instead of description.** Metrics that read as a verdict on the person
7. **Model inventions.** Types, markers, files that aren't in the method
8. **Only then — size**

Result: for each file and skill — keep / change / split / remove.
Separately: what grew **from need** (lock it in) and what grew **from inertia** (cut it).

---

## Changes v1 → v3

| was | now | why |
|---|---|---|
| 6 commands, `disable-model-invocation` | 5 skills, triggered by speech | commands were never called by name |
| `/call` — one of six | `transcript` — the central one | transcripts are the main source, calls nearly every day |
| `/week` | backward pass in `transcript` and `phase` | the calendar ritual never ran |
| assumptions.md with hours | frame.md without hours | the model is "8 weeks, fit into them"; someone else runs scope |
| SCOPE with an hours delta | fits / displaces / out of frame | 2 of 28 entries had hours |
| `/rejected` | REJECTED inside `decision` and `transcript` | 4 entries in five weeks |
| basis: finding or craft | + `Name, date` | 121 of 163 decisions were recorded this way |
| — | `→ replaced <date>` on the old decision | grew by itself, links decisions |
| append-only log, at the end | newest first, archived by phase | grew by itself |
| CLAUDE.md as "context" | the main baseline: anchored facts, phase rules | closed findings moved into "what we know"; that was the return |
| — | `phase` | a valve on an event instead of a Friday size check |
| a commit in every command | commits by hand only | the person commits themselves |
| `inputs/` in git | not in git | client materials |
| — | AGENTS.md | work with other agents |
