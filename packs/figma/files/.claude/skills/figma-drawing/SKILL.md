---
name: "figma-drawing"
description: "Figma screens and flow schemes drawn by measured rules, then audited and screenshotted before anyone sees them. Use before any use_figma call that draws, clones or fixes screens, on any project."
---

# Drawing in Figma

Values that belong to one project live in that project's **Figma card**; this skill holds the method
and the defaults. Load the `figma-use` skill
before the first `use_figma` call and pass `figma-use` in skillNames on every call.

## 0. Project card, once per project

Before the first drawing, find the project's Figma card: `figma.md` in the project folder, or the file
the project's CLAUDE.md names for Figma. When there is none, make it with the person:

1. Ask for the working file and the approved screens to follow. Without a reference screen, ask which
   screen to follow before drawing anything.
2. Read the file: pages, libraries, variable collections, fonts (`figma.listAvailableFontsAsync()`,
   copy the exact style strings).
3. Measure each reference with the Measure snippet and write the numbers into the card.
4. Show the card to the person. Their corrections win over measured numbers.

```markdown
# Figma · <project>
## Files
- Working: <fileKey> · pages: <name → id>
- Hand-off / client: <fileKey> (copied by hand)
- Library: <file> · colour collection <key> · dimension collection <key>
## Fonts
- <family>: <exact style strings>
## Screen
- Frame <W × H>, background <token>, side margin <n>, allowed block x <list>
## References (approved, measured <date>)
- screen · list row · card · form field · buttons · sheet · toast · empty state · bottom bar · tab bar → <node id>
## Specs
- type scale · colour tokens (name → variable key) · radii · paddings · button heights
## Canvas
- page background <hex> → caption colour · node map: nodes.md
```

Node ids of everything drawn go into a node map (`nodes.md` beside the card). The pass that adds,
moves, rebuilds or deletes a frame updates the map in the same pass.

## 1. Workflow, every pass

1. **Reference.** Find the approved frame or component closest to what you draw (card, node map).
   When two references disagree, follow the newer one and tell the person.
2. **Build from components.** Instances and clones of approved frames; content through component
   properties. A case the component lacks gets a new toggle property on the component, and the
   instance stays attached.
3. **Measure.** Read every padding, gap, height, colour and position from the reference (Measure
   snippet) and copy the number. Colours bind to library variables
   (`figma.variables.importVariableByKeyAsync(key)`, then `setBoundVariableForPaint`, which returns a new paint).
4. **Audit.** Run the Audit snippet on the section and fix every finding in the frames you drew.
   Findings in frames you only cloned go to the person as a list.
5. **Look.** `get_screenshot` of every changed frame, `contentsOnly: true`, 1× (maxDimension = frame
   height), taken after the write has returned. Read it top to bottom: margins, gaps, alignment,
   cropping, anything floating or touching an edge. A frame that passes the audit can still look wrong.
6. **Critique.** Run `design:design-critique` on the screenshots. Without it, review them in the project's
   review format (`rules/review.md`) or in four blocks: UX audit, guidelines, accessibility, concrete fixes.
   Fix, screenshot again.
7. **Record.** Update the node map, rebuild arrows, run the Canvas check. Then show the person the
   screens with a short list of what the audit and the critique changed.

Done = audit returns `clean`, canvas check returns `[]`, every changed frame was read in a
screenshot, node map updated.

## 2. Defaults

Use these where the card has no measured value, and tell the person which defaults you used.

**Grid and frame**
- Screen 402 × 874. A frame that shows a whole scroll grows in height, its bottom action pinned to
  the bottom. A short screen and any screen with a sheet stay exactly 874, the screen under the scrim cropped.
- Side margin 16: blocks at x 16, width W − 32. Allowed block x: 0, 16, 24, 32, or centred.
- Paddings, gaps and positions on the 4px grid. Exceptions: 1px hairlines, centred elements, drawn
  system UI (status bar, keyboard, system dialogs).
- Title → subtitle 4.
- Rounded grouped list: the last row gets 4 more bottom padding (rows 12/16/12/16, last 12/16/16/16).
- Touch targets 44 minimum; buttons 56 in bars and sheets, 48 in cards.

**Buttons and inputs**
- Kinds: Filled, Tinted, Gray, Plain (text). One Filled per screen; a secondary action on a screen is Plain.
- Every button is active and does what it says; progress shows what is left. (A disabled button is
  exempt from WCAG contrast and becomes the palest landmark on the screen.)
- An empty input shows its label alone, centred; filled, the label sits small on top and the value
  under it; same height in both states. Hints go above the field or into the title.
- Input types: date → date picker; short closed list → dropdown menu; long list → sheet behind a
  chevron; free text and numbers → text input.

**Bottom bars**: padding 12/16/40/16. Solid only when nothing runs under the bar; when content
scrolls under it, the bar fades from transparent to the screen background over its top ~20%.
Cloning keeps the fade.

**Sheets**
- One sheet at a time. Multi-step = content swapped inside the same sheet, with Back.
- Screen background, top radius 28, padding 28/24/40/24, header → content 24, stacked buttons 12 apart.
- Close is an X at the top trailing corner, 40 visual / 48 hit, plus swipe down, tap on the scrim and
  Android back. The bottom of the sheet holds actions only. Cancel, Done and Back never all three
  together. A grabber only on a resizable sheet.
- Height hugs content; the bottom edge is the frame bottom.
- Buttons: a question only the person can answer → all answers quiet, none Filled; a choice where the
  product knows the better option → that one Filled, the other quiet; an offered action → one Filled,
  decline quiet; destructive → one Filled red. Plain text inside a sheet only for inline links.
- A full-screen view that needs pinch zoom (document scan, photo) is a separate mode with its own screen.

**Toasts**: #1B1F27, r16, padding 12/8/12/16, gap 12, icon 20; title SemiBold 15/20 white, second
line Regular 15/20 light grey 4 below; action Plain SemiBold in a 48 hit area. x 16, width W − 32,
height hugs content, bottom edge 12 above the tab bar or the bottom bar.

**Empty states**: centred vertically in the free area, from the last element above to the tab bar's
visible top or the bottom bar's top, tolerance 8.

**Tab bar**: in an auto-layout frame cropped to 874, ABSOLUTE and pinned to the bottom.

**Menus**: the ⋯ menu holds actions only; whatever the person entered stays visible on the screen.

**Icons**: one set per project (Lucide by default on wireframes), 20 or 24, stroke 2. An icon
replaces or reinforces a word; a state always has a word beside its icon; the whole row or button is
the tap target.

## 3. Copy on screens

Real content from the project's own case, written as the short truthful version from the first draft.
Before every line, three checks:

1. **Promise**: can this phase of the product do it? If not, rewrite the line.
2. **Novelty**: what does the reader learn that the title, numbers or list above have not said?
3. **Volume**: ceiling 60 words per screen, 40 on a result screen or a sheet, 80 on a list screen.
   Count everything except the status and nav bars; on a content page count the first screen. Over → cut.

The strike-out test: strike the line; if the person still takes the next step without a mistake, it stays out.

Rewrite on sight the constructions that read as generated:
- statement — dash — explanation;
- a bold lead-in followed by a paragraph;
- reassurance nobody asked for (“everything saves as you go”);
- a disclaimer as its own block;
- a caption under a button (rename the button instead);
- two equally weighted CTAs (the secondary becomes Plain);
- an explanatory qualifier in a list row (keep what helps find the thing or avoid a mistake);
- explanation through negation (say what there is and what to do; negation is fine in answer
  options and verdicts);
- a verb the name already carries.

## 4. Canvas

- **New frames by default.** Every change, a fix after review included, goes into new frames in a new
  section beside the previous one, with a dated label. An existing frame is edited only when the
  person names it.
- New top-level nodes go to free space: scan the page, place right of or below the rightmost content.
- **Captions** match the page background (`page.backgrounds`): dark page → captions #B8BFCC Regular 22,
  headings #FFFFFF; light page → dark text. 44 above the frame and as wide as it: what the frame shows
  and the rule.
- **Section**: title SemiBold 40; during the logic pass a yellow tag “Logic · UI not final”; one line
  of description; a legend “How to read this”. One lane per topic, read left to right; columns 560
  apart; frames 180 below the lane top. Frame names `DD.MM · <section> · <lane> · <what>`.
- **Arrows** are real vectors (`vectorNetwork`, `strokeCap: 'ARROW_LINES'`), weight 3, elbows
  rounded 24, from the source edge to 12 short of the target:
  - white solid: a tap, the next screen;
  - yellow dashed 4/10: time passes;
  - grey dashed 14/10: later, the next moment;
  - violet solid: a status changes, nobody moves.
  A trigger that isn't obvious gets a dark pill label with a white outline, above the line in the gap.
  Long jumps go round the section edge or through the gaps. Check both ends in a screenshot.
- Options not chosen are removed once the person decides (version history keeps them); earlier
  versions of a chosen screen move to an “Earlier versions” lane when the history matters.
  Placeholder data (fees, times) is marked on the canvas.
- **Two passes.** Logic first: screens on the timeline grid from existing components, with copy and
  edge states (error, offline, empty, loading). Visual issues found on the way go to a “Visual backlog”
  list in the section. The visual pass runs per flow once its logic is accepted.
- **FigJam maps**: a section per topic; teal shape = screen or sheet, grey = entry point or option,
  white diamond = decision, dashed outline = next phase, yellow sticky = to decide or a question for
  the client, blue sticky = note; a decided sticky turns blue and starts “✓ Decided <date> (<who>)”;
  grey elbow connectors with short labels.

## 5. Files and handover

- One shared working file per project from day one. Work that is shown moves from a personal sandbox
  to the shared file the same day.
- Next to the WIP pages, one page per flow holds only the current approved screens. Dates go into
  named versions (“R4 · 21.10 · feedback applied”). WIP pages stay inside the team.
- Everything that leaves the team carries Draft / In review / Approved.
- Anything sent “to later” gets an owner, a target week and a placeholder in the screens.
- Copy to the hand-off file only from a frozen source, then diff source against target.

## 6. Components and mass changes

- Check a component with every property switched on before using it.
- Set the variant first, then the content: a variant switch drops nested overrides.
- After cloning variants inside a set, rebind the properties and test one instance with every property changed.
- The second time a pattern appears, write its spec (anatomy, tokens, edge cases), then draw more.
  Status shapes are fixed in the design system before screens use them.
- Geometry such as notches, arcs and concentric shapes is generated from parameters; edges are real strokes.
- A part copied from another screen brings its old context: check it against the rules of the new place.
- Kits and mass changes run on a backup or sandbox first and go live after the person's OK. The diff
  against a reference copy is ready before the run. Map layers by name and meaning, by look only as a fallback.
- Count twice, with a second method, before a number goes to the person.
- A visual redo starts with references or a mood from the person.

## 7. Plugin API gotchas

- Fonts load before any text edit, and style strings are exact: `Inter Display` uses `SemiBold`,
  plain `Inter` uses `Semi Bold`.
- `layoutSizingHorizontal = 'FILL'` only after the node is appended to an auto-layout parent and
  after any `resize()`; `layoutGrow` before `resize` squashes the node.
- Find nodes by id, or by text inside a known frame. A page-wide `findOne` on a common name hits the wrong node.
- Other pages: `await figma.setCurrentPageAsync(page)` once per call; `await page.loadAsync()` before cloning from it.
- `figma.createImage` fails above ~4096 px: export tall frames in parts and stack them.
- Take screenshots after the write has returned; one sent in parallel shows the old state.
- A project with many screens keeps its repeated builders (text, stack, sheet, toast, caption, arrow,
  pill, legend) in one helpers file in the project, cached in the main file with
  `figma.root.setSharedPluginData(ns, 'helpers', fn.toString())` and a VERSION string bumped on every
  change. A spec change updates the card and the helpers in the same pass.

## Snippet: Measure

```js
const n = await figma.getNodeByIdAsync('REF_ID');
const hex = c => '#' + ['r','g','b'].map(k => Math.round(c[k]*255).toString(16).padStart(2,'0')).join('').toUpperCase();
return n.findAll(() => true).concat([n]).slice(0, 40).map(x => `${x.name} ${Math.round(x.x)},${Math.round(x.y)} ${Math.round(x.width)}x${Math.round(x.height)}`
  + (x.layoutMode && x.layoutMode !== 'NONE' ? ` p${[x.paddingTop,x.paddingRight,x.paddingBottom,x.paddingLeft].join('/')} gap${x.itemSpacing}` : '')
  + (x.fills && x.fills !== figma.mixed && x.fills[0] ? ' ' + (x.fills[0].type === 'SOLID' ? hex(x.fills[0].color) : x.fills[0].type) : '')
  + (x.type === 'TEXT' ? ` ${typeof x.fontSize === 'number' ? x.fontSize : 'mixed'}/${(x.lineHeight && x.lineHeight.value) || 'auto'}` : ''));
```

## Snippet: Audit (read-only)

Fill the config from the card, run with `use_figma`. It finds layers by name, so name them
`Bottom bar` / `Bottom · actions`, `Sheet…`, `Toast…`, `Empty state…`, `Tab bar`, `Button/<kind>`.
It cannot judge hierarchy, copy or a card that sits on the grid and still looks shifted: step 5 stays.

```js
// config: from the project card
const SECTION_ID = 'SECTION_ID';
const W = 402, SCREEN_H = 874, MARGIN = 16, MARGINS = [0, 16, 24, 32];
const BAR_PB = 40, TOAST_GAP = 12, TAB_INSET = 0;           // TAB_INSET: transparent top of the tab bar frame
const FILLED = ['#0A4FFF', '#D92D20'];                      // primary, destructive
const QUIET = ['#FFFFFF', '#EEF0F3', '#E0E9FF', '#F0F1F5']; // white, gray, tinted, screen background
const SKIP = /^(Status bar|Home indicator|Scrim|Header bg|Background|Arrow)/;
const BLOCK = /^(Header|Toolbar|Chip|Tiles|Rows|Content|Empty state|Title|Fields|Pages|Card|Thread|List|Segmented)/;
const SCROLLER = /Chips|Carousel|Scroll|Deck/;              // horizontal scrollers may bleed past the edge
const SYSTEM = /^(System|Status bar|Keyboard)/;             // drawn system UI keeps platform numbers
// checks
const hex = c => '#' + ['r', 'g', 'b'].map(k => Math.round(c[k] * 255).toString(16).padStart(2, '0')).join('').toUpperCase();
const fill = n => (n.fills && n.fills !== figma.mixed ? n.fills : []).find(f => f.visible !== false);
const solid = n => { const f = fill(n); return f && f.type === 'SOLID' ? hex(f.color) : null; };
const off4 = v => typeof v === 'number' && v !== 1 && Math.abs(v - Math.round(v / 4) * 4) > 0.01;
const up = (n, test) => { for (let p = n.parent; p && p.type !== 'SECTION'; p = p.parent) if (test(p)) return true; return false; };
const inInst = n => up(n, p => p.type === 'INSTANCE');
const inSys = n => SYSTEM.test(n.name) || up(n, p => SYSTEM.test(p.name));
const shown = (n, top) => { for (let p = n; p && p !== top; p = p.parent) if (!p.visible) return false; return true; };
const alVals = n => { const v = { pt: n.paddingTop, pr: n.paddingRight, pb: n.paddingBottom, pl: n.paddingLeft };
  if (n.layoutMode === 'GRID') { v.rg = n.gridRowGap; v.cg = n.gridColumnGap; } else if (n.primaryAxisAlignItems !== 'SPACE_BETWEEN') v.gap = n.itemSpacing;
  return Object.entries(v).filter(([, x]) => off4(x)).map(([k, x]) => k + x).join(' '); };
const sec = await figma.getNodeByIdAsync(SECTION_ID);
const frames = sec.children.filter(n => n.type === 'FRAME' && Math.round(n.width) === W);
const seenComp = new Set(), report = [];
for (const f of frames) {
  const label = f.name.replace(/^\d\d\.\d\d · [^·]+ · /, ''), I = [];
  // 1 · 4px grid: auto layout drawn in this frame, and each main component once
  for (const n of [f, ...f.findAll(n => 'layoutMode' in n && n.layoutMode !== 'NONE' && !inInst(n) && !inSys(n))]) {
    if (n.type === 'INSTANCE' || /^Bottom (bar|· actions)$/.test(n.name)) continue;
    const bad = alVals(n); if (bad) I.push(`grid · ${n.name}: ${bad}`);
  }
  for (const i of f.findAll(n => n.type === 'INSTANCE' && !inInst(n) && !inSys(n))) {
    const mc = await i.getMainComponentAsync(); if (!mc || seenComp.has(mc.id) || SYSTEM.test(mc.name)) continue; seenComp.add(mc.id);
    for (const n of [mc, ...mc.findAll(n => 'layoutMode' in n && n.layoutMode !== 'NONE' && n.type !== 'INSTANCE')]) { const bad = alVals(n); if (bad) I.push(`grid · component ${mc.name} › ${n.name}: ${bad}`); }
  }
  // 2 · loose blocks: side margins, frame edge, 4px positions
  const loose = f.layoutMode === 'NONE' ? f.children.filter(c => c.visible && !SKIP.test(c.name) && !/Tab bar/.test(c.name) && !inSys(c)) : [];
  for (const c of loose) {
    const right = W - c.x - c.width, centred = Math.abs(c.x + c.width / 2 - W / 2) < 1;
    if (BLOCK.test(c.name) && c.width < W && !MARGINS.includes(Math.round(c.x)) && !centred) I.push(`margin · ${c.name} at x${Math.round(c.x)}`);
    if (!SCROLLER.test(c.name) && (c.x < -0.5 || right < -0.5)) I.push(`edge · ${c.name} crosses the frame (${Math.round(c.x)}..${Math.round(c.x + c.width)})`);
    if (c.width < W && ((off4(c.x) && !centred && !MARGINS.includes(Math.round(right))) || off4(c.y))) I.push(`grid · ${c.name} at ${+c.x.toFixed(1)},${+c.y.toFixed(1)}`);
  }
  // 3 · overlapping content blocks
  const blocks = loose.filter(c => BLOCK.test(c.name));
  for (let a = 0; a < blocks.length; a++) for (let b = a + 1; b < blocks.length; b++) {
    const A = blocks[a], B = blocks[b];
    const ix = Math.min(A.x + A.width, B.x + B.width) - Math.max(A.x, B.x), iy = Math.min(A.y + A.height, B.y + B.height) - Math.max(A.y, B.y);
    if (ix > 1 && iy > 1) I.push(`overlap · ${A.name} × ${B.name} (${Math.round(iy)}px)`);
  }
  // 4 · bottom bars: bottom padding, and a fade when content runs under (or is cut at) a solid bar
  for (const bar of f.findAll(n => /^Bottom (bar|· actions)$/.test(n.name) && shown(n, f))) {
    const fl = fill(bar), par = bar.parent;
    if (bar.paddingBottom !== BAR_PB) I.push(`bottom bar · ${bar.name} pb${bar.paddingBottom} (want ${BAR_PB})`);
    const under = par.children.some(s => s !== bar && s.visible && !SKIP.test(s.name) && !/^(Sheet|Toast|Tab bar|Bottom)/.test(s.name) && s.y < bar.y && s.y + s.height > bar.y + 1);
    const prev = par === f && f.layoutMode === 'VERTICAL' ? f.children[f.children.indexOf(bar) - 1] : null;
    const cut = prev && 'children' in prev && prev.children.some(c => c.visible && c.y + c.height > prev.height + 1);
    if (!fl) I.push(`bottom bar · ${bar.name} has no fill`);
    else if (fl.type === 'SOLID' && (under || cut) && f.height === SCREEN_H) I.push(`bottom bar · ${bar.name} is solid while content runs under it (give it a fade)`);
  }
  // 5 · sheets: at most one filled, never two quiet buttons, on the bottom edge of a screen-height frame
  for (const sh of f.children.filter(c => c.visible && /^Sheet/.test(c.name))) {
    const btns = sh.findAll(n => /^Button\//.test(n.name) && !/Close/.test(n.name) && shown(n, sh));
    const filled = btns.filter(b => FILLED.includes(solid(b))), quiet = btns.filter(b => QUIET.includes(solid(b)));
    if (filled.length > 1) I.push(`sheet · ${sh.name}: ${filled.length} filled buttons`);
    if (quiet.length > 1) I.push(`sheet · ${sh.name}: ${quiet.length} quiet buttons (${quiet.map(b => b.name.replace('Button/', '')).join(', ')})`);
    if (Math.abs(sh.y + sh.height - f.height) > 0.5) I.push(`sheet · ${sh.name} ends at ${Math.round(sh.y + sh.height)}, frame ${f.height}`);
    if (f.height !== SCREEN_H) I.push(`sheet · frame with a sheet is ${f.height}, want ${SCREEN_H}`);
  }
  // 6 · toasts: side margins, hug height, TOAST_GAP above the tab bar frame or the bottom bar
  for (const t of f.children.filter(c => c.visible && /^Toast/.test(c.name))) {
    if (Math.round(t.x) !== MARGIN || Math.round(t.width) !== W - 2 * MARGIN) I.push(`toast · ${t.name} at x${Math.round(t.x)} w${Math.round(t.width)}`);
    if (t.layoutMode === 'HORIZONTAL') { const need = t.paddingTop + t.paddingBottom + Math.max(...t.children.filter(c => c.visible).map(c => c.height)); if (Math.abs(t.height - need) > 0.5) I.push(`toast · ${t.name} is ${t.height} tall, content needs ${need}`); }
    const tab = f.children.find(n => /Tab bar/.test(n.name) && n.visible), bar = f.children.find(c => /^Bottom bar/.test(c.name) && c.visible), limit = tab ? tab.y : bar ? bar.y : null;
    if (limit !== null && Math.abs(limit - (t.y + t.height) - TOAST_GAP) > 0.5) I.push(`toast · ${t.name} is ${Math.round(limit - t.y - t.height)} above the ${tab ? 'tab bar' : 'bottom bar'} (want ${TOAST_GAP})`);
  }
  // 7 · empty states: centred in the free area between the last block above and the tab bar / bottom bar
  for (const e of f.children.filter(c => c.visible && /Empty state/.test(c.name))) {
    const sib = f.children.filter(c => c !== e && c.visible && !SKIP.test(c.name) && c.width > 0);
    const above = Math.max(0, ...sib.filter(c => c.y + c.height <= e.y + 1).map(c => c.y + c.height));
    const below = Math.min(f.height, ...sib.filter(c => c.y >= e.y + e.height - 1).map(c => /Tab bar/.test(c.name) ? c.y + TAB_INSET : c.y));
    const d = (e.y + e.height / 2) - (above + below) / 2;
    if (Math.abs(d) > 8) I.push(`empty · ${e.name} is ${Math.round(d)} off centre (free ${Math.round(above)}..${Math.round(below)})`);
  }
  // 8 · text running past its parent
  for (const t of f.findAll(n => n.type === 'TEXT' && !inInst(n) && !inSys(n) && shown(n, f))) {
    const p = t.parent; if (!p || !('width' in p) || p.type === 'GROUP') continue;
    if (t.x < -0.5 || t.x + t.width > p.width - (p.paddingRight || 0) + 0.5) I.push(`text · “${t.characters.slice(0, 24)}” runs past ${p.name}`);
  }
  if (I.length) report.push(label + '\n  ' + [...new Set(I)].join('\n  '));
}
return report.length ? report.join('\n') : 'clean';
```

## Snippet: Canvas check (read-only)

Overlaps between frames, captions and labels in a section. `[]` = clean. Arrows are checked in the screenshot.

```js
const sec = await figma.getNodeByIdAsync('SECTION_ID');
const BG = /^(Lane|Legend|Background)/;
const items = sec.children.filter(n => n.visible && !BG.test(n.name) && n.type !== 'VECTOR')
  .map(n => ({ n: n.name, x: n.x, y: n.y, r: n.x + n.width, b: n.y + n.height }));
const out = [];
for (let i = 0; i < items.length; i++) for (let j = i + 1; j < items.length; j++) {
  const A = items[i], B = items[j];
  if (Math.min(A.r, B.r) - Math.max(A.x, B.x) > 1 && Math.min(A.b, B.b) - Math.max(A.y, B.y) > 1) out.push(`${A.n} × ${B.n}`);
}
return out;
```