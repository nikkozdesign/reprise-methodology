---
name: scope
description: Check an incoming scope change against the project frame. Use when a new requirement or request comes up, or work is added, dropped or moved — "the client wants more", "we added", "this is needed too", "this is out of scope", "pushed to later".
allowed-tools: Read, Edit, Bash(date:*)
---

Today's date: !`date +%Y-%m-%d`

Read frame.md.

The frame is fixed: the question isn't "how long will it take" but "does it fit the deadline, and what does it displace".

Which assumption is affected — cancelled, extended, clarified? If none, answer "no effect"
and write nothing.

If it has an effect, return:
- which assumption and what happened to it, in one line;
- against the frame: `fits` / `displaces <what>` / `out of frame`;
- one neutral line for whoever runs scope — it describes the scope,
  not anyone's fault and not a delay.

Add at the top of today's section in log.md:

    - SCOPE: <what changed> | <A> | <fits / displaces … / out of frame>

Don't edit frame.md: it changes only when the agreement is revised.
Better to flag too much than to miss something.
