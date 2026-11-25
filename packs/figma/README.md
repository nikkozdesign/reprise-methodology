# Figma pack

For projects where screens are drawn in Figma through the agent (`use_figma`).

```sh
reprise-init my-project --figma   # a new project with the pack
reprise-init . --figma            # adds the pack to a project that already runs on Reprise
```

What it adds:

```
.claude/skills/figma-drawing/   how to draw: measure, audit, look, critique, record
nodes.md                        node map: ids of everything drawn
rules/review.md                 the format for reviewing a layout or an idea
```

The project's Figma card, `figma.md` (files, fonts, references, specs), is made by the skill on the
first drawing task: it asks for the file and the reference screens, measures them and writes the card
from the template in the skill; the person checks it. `transcript` uses `nodes.md` to check
a call's decisions against the screens.

In a new project the pack's rows go into "Rules by task" in CLAUDE.md. In an existing project nothing
else is touched: files that already exist are skipped, and the script prints the rows to add by hand.

## Needs

- **Figma connector** (the Figma MCP server) with Figma's `figma-use` skill. Without it nothing can be drawn.
- **`design-critique`** from the design plugin, optional. Without it the skill reviews screenshots in the
  format of `rules/review.md`.

The skill is the same `figma-drawing` that can live in your claude.ai skills; the copy here makes the
project work for anyone who clones it.
