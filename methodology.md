# Reprise — methodology, v4

This describes intent and reasons, not just mechanics: the next audit should judge drift
from the task, not mismatch with a template.

v1 launched on 01.09.2026 on a real client project. v3 dates from 06.10.2026, after five weeks of practice.
v4 dates from 20.11.2026, after the same project ran to its handover: eleven weeks, 778 log entries,
465 decisions, 173 STOPs, 53 scope changes, 34 rejected options. What changed and why is at the end.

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

The third layer, found on the first project: a decision recorded on our side is still unknown
to the client. If nobody sends it back, a month later the client asks whether anything was decided,
and the same question gets decided again.

## Principles

Each comes with its reason; without one, a violation can't be recognised.

1. **Baseline separate from flow.** `CLAUDE.md` ("What we know"), `frame.md` and `findings.md`
   are what gets checked against; `log.md` is what happens. If the baseline drifts along
   with the entries, there's nothing to diff against.

2. **Triggers are external.** Every action hangs on an event that happens by itself:
   a session starts, a transcript arrives, a decision is made, the day ends, work leaves the team.
   Nothing requires remembering to start — initiation is the most expensive resource, and it's the
   first to break in a bad week. A calendar is not an event.

3. **The person speaks plainly; the model recognises the event.** Commands don't get
   remembered. "Here's the transcript" should start the same check a slash command would.
   A procedure that only runs when called by name doesn't run.

4. **The system doesn't judge the person.** No counters, streaks, percentages, gaps for
   missed days, activity timelines. State describes the project. Otherwise entering the
   system becomes frightening, and it dies.

5. **Every entry degrades gracefully.** The full ritual needs resources a bad day doesn't
   have. The minimal form (one `STOP` line) must always work, and when even that was skipped,
   `start` drafts it for the person to confirm. Design for the worst week; a good one is a bonus.

6. **Every file has a valve.** A mechanism by which entries close or leave. A file without
   a valve turns into an archive nobody reads. The valve fires when work leaves the team —
   a review, a file, a handover — and every session start checks how long it has been since the
   last cleanup. Both happen by themselves. A phase change turned out to be too rare to carry it.

7. **Content from the person, formatting from the model.** Only the person knows what
   happened and why. Finding, checking, formatting, moving — that's the model's job.
   A log written from guesses loses its function as evidence.
   It follows that the model doesn't invent types, markers or fields. A model's own marker
   looks like an authored entry and replaces content with formatting.
   The boundary runs between files: `log.md` is written from the person's words, `changes.md` is the
   model's own report of what it did. In a valve the person marks and the model moves.

8. **An entry is cheaper than a conversation.** Twenty to thirty seconds per event.
   A field nobody can fill makes the entry more expensive — and it stops being filled.

## Structure

```
CLAUDE.md        context and the main baseline: who's who · what we know (facts
                 with an anchor) · how the project is run · rules by task · current phase rules
frame.md         deadline and its owner, what was sold, assumptions with status, plan. No hours
findings.md      unverified claims and open questions, ≤4 lines, with status
log.md           STOP / SCOPE / DECISION / REJECTED, newest first, in the person's words
changes.md       the model's work journal: what changed where, on which decision
ideas.md         proposals from calls, each with what it "stands on" and a status
todo.md          parked fixes; LATER items with who, event and placeholder
next-time.md     lessons for the retro, as they happen
map.md           where things live: working documents, outside files, links
rules/           rules for one kind of work, indexed in CLAUDE.md → Rules by task
recaps/          notes for the client after a call or a delivery
transcripts/     call recordings — the main source, not in git
inputs/          client materials, not in git
archive/         finished material
AGENTS.md        one-line pointer to CLAUDE.md for other agents
.claude/skills/  start · transcript · decision · scope · stop · deliver
```

The method doesn't prescribe the project's working documents (architecture, principles,
benchmarks, research), but there's one rule: the reasoning lives there, the log only
remembers what was decided. map.md lists them.

## Events

| event | skill | what it does |
|---|---|---|
| a session or a new task starts | `start` | loads the project, says back the rules with their source; drafts a missing STOP, shows LATER items that are due, offers a cleanup after two weeks; agrees a brief |
| a transcript arrives | `transcript` | extracts decisions, scope, promises, ideas, questions; checks against the baseline and the work; backward pass over open findings; shows before writing; offers a recap |
| a call with no recording | `transcript` | asks for one line at once: what was agreed, who does what |
| a decision is made | `decision` | checks against findings and facts, records the basis, marks the overturned entry `→ replaced` |
| scope changes | `scope` | checks against assumptions: fits / displaces / out of frame |
| end of work | `stop` | one line, and one question: what lives only in this chat |
| work leaves the team | `deliver` | recap for the client; valve for all files, the person marks and the model moves; assumption statuses; at the handover, plan and fact |
| "write it down" | — | the model sorts it into the right file and says where |
| call prep | — | answered in chat, not written to files |

Skills are prepared procedures, not a separate mechanism. The same can be said in plain
words, and that's the main path.

## Formats

```
log.md      - STOP: <where we stopped>
            - SCOPE: <what changed> | <A> | <fits / displaces … / out of frame>
            - DECISION: <decision> | <F<n> / Name, date / craft> | <ok / conflicts with …>
            - REJECTED: <what> | <reason>
changes.md  - DD.MM · <screen, node, file> · <what changed> · ← <log entry, or Name, date>
todo.md     - LATER: <what> | <who> | <by which event> | <placeholder>
```

The `Name, date` basis came from practice: in client work a decision is defended by whoever
made it, not by a finding. On the first project, 420 of 465 decisions were recorded this way.

A recap (`recaps/YYYY-MM-DD-<what>.md`) holds a full version to send as a document, a short one for
a messenger, and an internal section for the scope owner. The format is in the `deliver` skill.

## Packs

The method is not about design. Practice for one kind of work comes as a pack: a folder in
`packs/` that `reprise-init` adds with a flag, also to a project that is already running. A pack adds
skills, rules files and its rows in "Rules by task", and leaves the method's files alone.

The first is `--figma`: drawing screens through the agent, with a project card (`figma.md`), a node map
and a review format.

## Known failure modes

Observed in practice, not hypothetical.

- **Growth past readability.** An audit file reached 700 lines in nine days; three points
  were actually used. Cured by the valve and the "one line, two at most" rule
- **Orphaned findings.** A finding exists, there's no decision, no trigger, and it's lost
  silently. On the first project, three open findings sat for five weeks. Cured by the backward pass
  in `transcript` — every call — and in `deliver`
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
- **Model markers.** 25 STOP lines carried ⚠️ that the person never added; after a ban in CLAUDE.md,
  10 more. Open questions went into the log with no status and no valve, instead of into findings
- **Prep as archive.** Call-prep files piled up in the repo. Prep history doesn't come back;
  transcripts do
- **The agent's journal in the log.** Once the agent did most of the work, it wrote most of the log:
  52 DONE and FIX entries in a method with four types, 118 entries with node ids, 38% longer than 300
  characters. Decisions drowned in reports. Cured by `changes.md`
- **A valve on an event that doesn't happen.** After the first month, a phase change happened once;
  the log reached 724 lines and findings stopped moving. Deliveries to the client happened every week.
  Cured by `deliver` and the check in `start`
- **Deferred without an owner.** "Later" went out with no name and no date: illustrations, empty states,
  icons, animation, copy proofreading. Each came back when it was already urgent, the last ones during
  development. Cured by LATER lines with who, event and placeholder
- **A copy instead of a pointer.** AGENTS.md became a full copy of CLAUDE.md. Two copies drift at the
  first edit. Cured by a one-line pointer
- **Reasoning only in chat.** The log keeps one line; the argument behind it stays in the chat, and the chat
  is gone by the next call. Cured by the question in `stop`
- **A call nobody recorded.** A quick huddle without a recording, and a day later nobody remembered what
  was agreed. Cured by asking for one line at once
- **Decisions that never reach the client.** Cured by recaps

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
3. **Valves.** For each file: how entries leave it, and when the last cleanup ran
4. **What gets read.** Which files feed the check, and which only grow
5. **Orphaned findings** older than two weeks, and LATER items past their event
6. **Judgement instead of description.** Metrics that read as a verdict on the person
7. **Model inventions.** Types, markers, files that aren't in the method; the model's own report
   inside the person's files
8. **Only then — size**

Result: for each file and skill — keep / change / split / remove.
Separately: what grew **from need** (lock it in) and what grew **from inertia** (cut it).

---

## Changes v3 → v4

| was | now | why |
|---|---|---|
| one log.md: decisions, STOPs and the agent's reports | `log.md` for the person's decisions; `changes.md` for the agent's work journal | 52 DONE/FIX entries in a method with four types; 38% of entries over 300 characters |
| `phase`: the valve on a phase change | `deliver`: the valve when work leaves the team; plus a two-week check in `start` | a phase change happened once in two months; deliveries came every week, sessions every day |
| decisions stayed in the repo | `recaps/`: a note for the client after a call or a delivery, full and short in one file | the client asked whether anything had been decided; one choice was decided twice |
| "later" without an owner | LATER lines in todo.md: who · event · placeholder; `start` shows the due ones | deferred work came back only when it was urgent |
| — | `start`: load, say back the rules with their source, check what is waiting, brief | grew by itself on the first project and became the main entrance |
| STOP only from the person | `start` drafts a missing STOP from changes.md; the person confirms | 6 of 84 STOPs had a "next"; sessions ended without one |
| findings and ideas without a valve | `deliver`: each open one closed, cut or given an owner; the rest goes to next-time.md at the handover | 36 findings stayed open, ideas had no status |
| the person sorts the files | the person marks, the model moves | how both cleanups on the first project actually ran |
| frame.md: deadline, assumptions | + deadline and scope owner, assumption status on every `deliver`, plan and fact at the handover | assumptions froze "until the estimate review", which never came; one broke silently |
| — | `rules/` with "Rules by task", `next-time.md`, `map.md` | grew from need and worked |
| `stop`: one line | + one question: what lives only in this chat | the reasoning stayed in chat while the log kept one line |
| `transcript`: against the baseline | + against the work (screens, with the Figma pack); a call without a recording gets one line at once | a check against the screens found two missed edge cases; an unrecorded call was lost |
| "write it down" meant the log | the model sorts into the right file and says where | for the person the log is an inbox |
| AGENTS.md: a pointer that became a copy | a one-line pointer | two copies drift |
| hours in SCOPE wording | no hours; the line is for the scope owner | 7 SCOPE entries still carried hours |
| ⚠️ banned in CLAUDE.md | banned in each skill that writes | the model kept adding it: 35 times |
| design rules inside the project | `packs/figma`, added with `--figma`; the template stays general | the method is wider than design |
| one person | "Working here if you're not the lead" in CLAUDE.md | others joined the first project |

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
