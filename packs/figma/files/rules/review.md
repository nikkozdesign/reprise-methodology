# Reviewing a layout or an idea

Part of the project rules: the index is "Rules by task" in CLAUDE.md.

Four blocks, in this order. Skip a block only if it does not apply, and then say why.

### 1. UX Audit
Logic and usability. Does the user reach the screen's goal, and in how many steps.
Hierarchy, cognitive load, information density, reach zones on mobile.
Arguments from UX laws: Jakob's, Fitts's, Zeigarnik, gestalt.

### 2. Guidelines Check
Compliance with Apple HIG and Material Design 3. Native patterns, system
controls instead of custom ones, safe areas, platform typography.
If a decision breaks a pattern, name the consequences for UX, not just the fact.

### 3. Accessibility Point
WCAG at the level the project agreed to (CLAUDE.md). Contrast, touch target size and spacing,
focus order, screen reader labels, behaviour with enlarged text, non-colour coding of states.

### 4. Actionable Advice
Concrete steps tied to a point above: "increase the font size to 17pt", "replace the dropdown
with radio buttons", "space the buttons 8pt apart".

Whatever the blocks say, check the edge cases: empty state, validation error,
loading (skeleton), offline. If they are missing from the layout, say so.

The format applies to reviews of layouts and ideas. It is not imposed on other tasks.
