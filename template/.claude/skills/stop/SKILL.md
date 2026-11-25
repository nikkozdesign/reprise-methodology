---
name: stop
description: Record where we stopped. Use when the person finishes work or a session — "that's it for today", "stop", "let's wrap up", "note where we stopped", "we'll continue tomorrow".
allowed-tools: Read, Edit, Bash(date:*)
---

Today's date: !`date +%Y-%m-%d`

Add at the top of today's section in log.md (if there's no section, create it at the top,
under the header):

    - STOP: <where we stopped>

If the person said where they stopped, use their words, unedited.
If not, propose one line about this session from today's changes.md and write it after a "yes".

One plain line: no emoji, warning signs or labels of your own.

Then one question: is there anything from today that lives only in this chat — reasoning, a comparison,
an argument for a decision? If there is, offer to put it into the working document it belongs to (map.md
lists them) and a pointer to it into the log line. If not, reply "noted".
