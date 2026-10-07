---
name: transcript
description: Analyse a new call transcript and check it against the project baseline. Use when the person gives a transcript, recording or meeting notes, or says "here's the transcript", "look at the call", "we had a call with the client", "go through the meeting".
allowed-tools: Read, Edit, Glob, Bash(date:*)
---

Today's date: !`date +%Y-%m-%d`

The transcript is the project's main source. If the person didn't name a file, take the newest one in transcripts/
and say which one you took.

Read the transcript, frame.md, findings.md, ideas.md (headings), log.md for the current phase
and the "What we know" section in CLAUDE.md.

## 1. Extract — with a quote and a timestamp

- **Decisions** — who made them. If one overturns an earlier decision, name the log line it overturns.
- **Rejected** — what and why.
- **Scope** — what came in or went out against the assumptions in frame.md.
- **Promises** both ways, with deadlines.
- **Ideas** — proposed but not decided.
- **Unanswered questions.**

## 2. Check

- What contradicts "What we know" and findings.
- Which open findings the call closed or moved.
- Open findings older than two weeks that the call didn't touch — one line each:
  a question for the next call or a candidate for `cut deliberately`.

## 3. Show

The result first, without writing anything. If a point is empty, say so. Don't fill gaps:
if the transcript is garbled and the meaning is unclear, quote it as is and say so.

## 4. After confirmation — write

- log.md, at the top of today's section: DECISION / REJECTED / SCOPE in the formats
  of the `decision` and `scope` skills. The basis for a decision from a call is `Name, date`.
- On an overturned log line, append `→ replaced <date>: <short>`.
- findings.md: new open questions, statuses of closed ones.
- A closed finding that became a fact — propose a line for "What we know" in CLAUDE.md.
- ideas.md: new ideas with an author and "stands on".

Questions for the next call stay in chat. Don't write call prep to files.
