---
name: start
description: Start a session or a new task — load the project, say back the rules that apply, and check what is waiting before any work. Use before the first task of a session, and when the person says "let's start", "where were we", or brings a new task.
allowed-tools: Read, Glob, Grep, Edit, Bash(date:*)
---

Today's date: !`date +%Y-%m-%d`

The project is read before it is touched. This skill is the handshake: from your answer the person
sees that you loaded the project, and stops you if you didn't.

## 1. Load

Read, in this order:
- `CLAUDE.md` in full, if it isn't already in your context.
- `log.md` from the top down to the latest STOP, plus every entry of the last 7 days that touches the task.
- `changes.md` from the top down to the date of the latest STOP.
- `findings.md`: open findings whose subject touches the task (search by its key words).
- `todo.md`, the Later section.
- The `rules/` file for this kind of work (CLAUDE.md → Rules by task), and `map.md` when the task
  involves something outside the repo.

Done when you can name the current phase, the latest STOP, and the rules files that apply.

## 2. Check what is waiting

Three checks. Each one that finds something gets one line in the answer; one that finds nothing stays silent.

- **No STOP.** If log.md has entries above the latest STOP, or changes.md has lines dated after it (`cleanup`
  lines don't count), the last session ended without one.
  Draft it from those entries: where we stopped, what's next. It goes into log.md, dated that session,
  only after the person's "ok" or correction.
- **Later.** LATER items in todo.md whose event has come or is next: what, who, the event.
- **Cleanup.** The latest cleanup is the latest `cleanup` line in changes.md (none yet → the first entry
  in log.md).
  If it is more than two weeks old, ask once: "Last cleanup was <date>. Run it now?" A yes runs `deliver`
  from its valve step.

## 3. Say back

In chat, in the person's language, at most 10 lines:
- who you are working with: the lead, or ask the name (CLAUDE.md → Working here if you're not the lead);
- where the project stands: the latest STOP;
- the lines from step 2;
- the 3–5 rules that bear on this task, each with its file and section;
- open decisions or findings that touch it, with their date or number.

Done when every rule you name carries its source. A rule you can't source is a rule you haven't read:
go back to step 1.

## 4. Pin the target

If the task is about something outside the repo (a design file, a board, a doc), ask for a link to the
exact place, a node or a section, not the whole file. map.md says which files exist.

## 5. Brief

For a new piece of work, write the brief in chat:
- the goal, in one sentence;
- what changes and what stays;
- acceptance criteria the person can check by looking: the states covered (empty, error, loading,
  offline) and the rules files that apply;
- the log entries it rests on.

Done when the person says ok. Until then, change the brief and leave the work alone.

Then work, and record as you go: decisions through `decision` or `scope`, what you changed as a line in
changes.md.
