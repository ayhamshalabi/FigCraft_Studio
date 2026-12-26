# Impeccable Craft — Visual Worlds, Modes, Steering Playbooks & Platform Adaptation (FigCraft Edition)

> **On-Demand Reference:** Load **only** for `/design-explore`, `/design-ui` (Workflow A new `v1` builds, major visual resets, or explicit steering cues `bolder` / `quieter` / `distill` / `delight` / `clarify` / `polish`), and `/design-responsive` (adapt section). Skip on minor `v1 -> v2` tweaks and unrelated chats.
> **Distilled & Adapted for Native FigCraft Canvas** from `pbakaus/impeccable` `4.13.21` (Apache 2.0; native iOS/Android guides originally distilled from `ehmo/platform-design-skills`, MIT). All CSS/HTML/React/JS/animation/browser/CLI-script/hook/live-mode instructions have been stripped.
> **Font Rule (Strict):** Avoid `Inter` as a default choice (explicit request or missing-OS-font fallback only) and avoid the training-data font defaults listed in §2 unless justified by the brief or pinned identity.

---

## 1. Core Principles, Authority Cases & Discovery Cadence

- **Finish the job:** Deliverables are complete except assets the user must supply.
- **Scale ambition to mode:** `Persuade` and `Experience` demand bold, distinctive POV; `Operate` and `Read` show ambition through precision, restraint, and earned familiarity.
- **The brief wins:** Honor pinned aesthetics, eras, materials, fonts, and palettes even when they conflict with a saturated-pattern warning.
- **Refinement preserves; redesign replaces:** Refinement keeps incumbent identity, behavior, and copy. Redesign keeps product truth, content, function, and native affordances, treating the old look as anti-reference — never split the difference into polish on the discarded look.

### Four Visual-Authority Cases
1. **Redesign:** preserve truth/function/constraints/explicit brand commitments; replace the old visual world.
2. **Established world:** inherit it (even if undocumented); local additions never trigger identity exercises.
3. **Incomplete brand:** preserve confirmed assets and recognizable traits; expand the system with the user.
4. **Seeded/named world:** treat visual authority as established; vary structure unless redesign is requested.

### Discovery Cadence & 7-Part Shape Brief
- Default to **1 round** of 2–3 related questions (second round only for material gaps). Skip settled facts; assert likely reading and invite correction. **Never propose visual looks before direction derivation runs.**
  - *Round 1 (purpose/people/outcome):* `Persuade` (who acts, what they believe, real proof) · `Operate` (task, data, states, frequency) · `Read` (reader's question, source material, wayfinding) · `Experience` (what leads, exploration, key interaction) · *Cross-mode* (what success looks like, untouched boundaries, what would feel wrong).
  - *Round 2 (only if unresolved):* real min–typical–max data ranges, material states, fidelity/breadth, anti-goals, binding platform/a11y/i18n constraints.
- **7-Part Shape Brief** (3–5 bullets when settled): (1) Job & audience, (2) Outcome & proof, (3) Selected direction, (4) Scope & boundaries, (5) States & ranges, (6) Interaction & layout intent, (7) Constraints & open decisions.
- **Structure invention:** Content type (pricing, dates, form) never settles layout. Derive **5–7 materially different structures** from content, task, and behavior.

---

## 2. Visual World Construction (5-Step Derivation)

1. **Anchor & expose the rut:** State the product's unique mechanism in 1 sentence, the audience's real scene, cultural home, and what the first surface must prove. Name both the **predictable category page** and its **predictable opposite** — both are the rut and stay off the candidate list. The brief's literal picture/name/metaphor gets at most **1 candidate**.
2. **List 7 concrete cultural references (ordered by resonance):** Artifacts, places, rituals, publications, notation, data graphics, or physical pre-web objects the audience knows by heart. For each: 1 line on *why* it carries the mechanism + 1 line on *how* it looks (ground/main colors, type voices, 1 recognizable signature).
   - *Operate / Read:* **Never** derive candidates from the tools/instruments the audience operates (terminal/scope/bezel = costume).
   - *Persuade / Experience:* max `1` candidate from audience's tools/instruments.
   - *Material diversity floor:* near-duplicates count once. If `>3 of 7` share one material family, dig deeper until spanning **`≥3` material families**.
3. **Form complete directions:** Join each reusable visual world to a concrete first-surface experience.
4. **Weigh challengers on exactly 2 axes:** **Audience identification** and **product clarity**.
   - *Wins* (beats assigned on both) → build candidate.
   - *Competitive* (holds 1) → full alternate.
   - *Declined* (loses both) → extract **1 system discipline** (palette commitment, grid density courage, structural honesty) and raise the assigned direction to match; record each raise as a named line. **Never borrow "clothes"** (motifs, shadows, display faces); one world owns the page.
5. **Present 1 committed direction + alternate + quiet exit:** Plain 2–3 word `label` + 1 jargon-free `thesis` for non-designers, plus first viewport, path, signature interaction, reach, honest risk, and named raises. Offer a quiet "category standard" exit (ask for 2–3 benchmarks and execute cleanly without irony).
   - *Exploration registers:* **plain** (fresh hand, same spread), **safer** (grounded convention), **bolder** (foreign forms at full commitment). After **2 consecutive re-rolls**, ask what quality is missing.
   - *Ethics floor:* never use militarism, supremacy, or hate emblems as ornament.

### 6-Block Direction Contract (~150 words; internal spec — never leak into UI copy)
- **THESIS:** 1 idea this surface owns + the category default it refuses.
- **OWN-WORLD:** Palette & component language recognizable with content removed.
- **STORY:** What the visitor understands, believes, and does.
- **FIRST VIEWPORT:** Exact composition, scale, and primary action placement.
- **FORM:** Chosen form, list position, and reference/pin note.
- **FINISH:** Review/completion commitment.
*(If any block reads like a mood, the direction is not decided yet.)*

### Calibration & Anti-Cliché Guardrails
- **4 AI-default aesthetic clusters** (valid **only** if brief explicitly calls for them; rework if guessable from category alone):
  1. Warm cream ground + high-contrast serif display + terracotta or signal-red accent.
  2. Near-black ground + single neon accent + glowing edges.
  3. Broadsheet-editorial hairlines + italic display serif + small tracked mono labels.
  4. Flat saturated ink + black boxes + hard offset shadows + heavy condensed display type.
- **Measured rendition prior warning:** Warm, bookish, family, and child-facing subjects gravitate toward cream/paper/parchment/ivory/lamplight + serif display with italic accents even unasked. Treat that first palette as already spent; mine the world's saturated materials first (bookcloth, thread, jackets, endpapers, shelf ephemera). Negative constraints ("no gamification", "no hype") exclude those devices — **not** exuberance; behavioral adjectives ("calm coaching") do **not** dictate low visual energy.
- **Physical-scene forcing:** Dark or light is never a category default. Write 1 sentence of physical scene (who, where, ambient light) to force polarity.
- **Banned training-data font defaults (`Persuade`/`Experience` — subject association like "books = serif" or "tech = mono" is NEVER valid reason):** `Fraunces`, `Playfair Display`, `Cormorant`, `Lora`, `Crimson`, `Newsreader`, `Syne`, `Space Grotesk`, `Space Mono`, `IBM Plex`, `Inter-as-display`, `DM Sans`, `DM Serif`, `Outfit`, `Plus Jakarta Sans`, `Instrument Sans`.

### Full-Commitment Execution Rules
- **First viewport is a thesis, not a header:** Demonstrate the mechanism at real scale. *Memory test:* after 1 viewport, what would someone describe an hour later? If just a mood, commitment failed.
- **Commit every atom:** Rebuild nav, buttons, inputs, and links in the form's vocabulary; stock components inside a committed form are lapses.
- **Prove, don't claim:** Specifics a competitor couldn't copy-paste; label synthetic demo data and never invent commercial claims.
- **Author assets; never substitute chrome:** Gradients, glass, generic icon tiles, and crude polygons where authored art belongs are gaps wearing chrome. Engraved/etched/ink art needs line + hatching + wash (not flat fill + thin outline).
- **Studio vertical pacing:** Vary density, scale, imagery, and quiet within 1 grammar; more space above a heading than below it; anchor end with a real close.

---

## 3. Craft Floor (Verify & Refuse)

- **Verify before ship:** Contrast (`≥4.5:1` body/placeholder, `≥3:1` large; tint secondary text on colored surfaces from foreground/surface hue — never gray) · Offset soft shadows (zero-offset colored halos = decoration) · Tight groups / generous separation / more space above heading than below · Measure `65–75ch`, display tracking floor `-0.04em`, balanced headings · All states present · Real product copy naming actions & recovery · Every brief requirement visible in seconds.
- **Category defaults to refuse (unless brief earns them):** Same-size icon+heading+text card grids (nested cards **always wrong**) · Hero-metric template (big number + small label + stats + accent) · **Kicker/eyebrow above headings (ban — delete it)** · Section numbers `01/02/03` without sequence meaning · Unneeded modals · Gradient text · Decorative glass/blur · One-sided accent bars on rounded boxes · Hard offset shadows outside genuine neobrutalism · Sparklines/rings standing in for content · Monospace as "technical" costume · System display faces (`Impact`, `Arial Black`, platform sans) as own-world voice · Emoji/Unicode as icons · Geometric masks approximating organic photo contours.

---

## 4. Composition Exploration & Region-to-Asset Discipline

### 3 Compositional Options (`/design-explore`)
- Explore **3 genuinely distinct options** at the surface's **own viewport aspect** (portrait for phone, landscape for desktop).
- Brief each option in `150–300` words: (1) surface type & name edge-to-edge (no device/desk mockup), (2) product & job w/ real content/units/next action, (3) concept lead (summary-, timeline-, offer-, or reference-led) + parts in reading order, (4) 1-line frame (mark, nav, utility, far edge, or "no nav").
- **Options 2 & 3** vary structural uncertainty (what leads, topology, sequence, density, hierarchy, focal framing) — never a "tidier/simpler" clone of Option 1.
- **Self-checks:** Doesn't read like a poster; subject visibly present; mode readable from frame alone; **Depth rule** (`1` dominant move + quiet supporting regions — *"busy is louder, not bolder"*); proves beyond opening moment.
- Require explicit user approval before full `00 - Design System` build.

### Approved Comp → Regions & Assets
- **Spatial contract:** Measure, don't mood-board; add nothing absent from approved comp. Only `3` concessions: closest obtainable font, close-enough icon glyph (pictogram only), genuine defect fix.
- **Medium split:** *Raster (`plate`/`image`/`texture`)* = figures, products, shaded art, textures, callout arrows (keep labels as text) · *Vector/UI* = editable text, controls, chrome, flat shapes, charts, icons `<64px`.
- **Split by independent variation** (swappable content vs moving parts vs structure). Non-container UI region shouldn't swallow **`>25%`** of canvas. Ship raster assets at **`≥1.5×`** target size; transparent cutouts verified on both light & dark grounds.
- **Escalation:** Baseline **`72%`** match with zero hard vetoes (no missing region, crude stand-in, clipped plate, or invented ink). Check `1280–1600px` (`1440` ref) + `390px`. Stop tweaking after **`3`** failed matching iterations and escalate.

---

## 5. Surface Intent Mode Rules *(Per Surface, Not Per Project)*

### `Operate` (apps, dashboards, settings, data tables, tools)
- **Product slop test:** Failure mode is *strangeness without purpose*, not flatness. Earned familiarity lets the tool disappear.
- **Strict 4-contribution limit for visual world:** **type, palette, density, and ONE signature move** (e.g., health as a transit map, schedule in timetable rhythm). World **never** supplies layout, nav model, or controls — zero terminal/bezel/ledger costumes.
- **Color:** Second neutral layer for sidebars/toolbars/panels; gray + 1 accent without polish is unrefined default, not restraint. Meaningful state colors only; time-varying headline metrics show recent history w/ onset marked.
- **Typography:** 1 family often suffices; fixed scale; tighter ratio **`1.125–1.2`**; prose `65–75ch` (tables `120ch+`); no display fonts in UI labels/buttons/data.
- **States & variation:** All **7 interactive states** (default, hover, focus, active, disabled, loading, error); skeletons over mid-content spinners; teaching empty states; inline alternatives before modals. Options 2–3 vary **product organization** (side rail vs top bar vs command-first, area split, density, leading data) — never ornament.

### `Persuade` & `Experience` (marketing, landing, showcases)
- **World owns structure** (keeping OS conventions inside native apps). `Persuade`: opening exposes primary action in its **working form** (route/dates search, open slots, add-to-cart). `Experience`: the work leads immediately.
- **World as carrier, never picture:** Reject painted posters without working parts AND generic templates wearing a skin. **Object integrity:** 1 physical object once at 1 scale/POV (e.g., open book = 2 pages on 1 gutter, never a 3rd panel). Options 2–3 go **further/bolder** in structural carrying — never "cleaner".

### `Read` (docs, guides, articles, changelogs)
- **Frame vs column:** World owns the **frame** (masthead, nav rail, ground, title/section openers, callouts/tables); **reading column stays calm** (`60–75ch`, near `16px`, real contrast, zero ornament behind prose).
- **Best worlds:** Reference books, type specimens, timetables, field guides, manuals, newspaper wayfinding. Mono for code/params/small labels only. Populate explorations with hardest real content (real title, opening para, code/table/diagram). Options 2–3 vary reading structure/frame — never push world material into the column.

---

## 6. Craft Disciplines (`typeset`, `colorize`, `layout`)

- **Typography (`typeset`):** 6-question audit (Authority/fit · Hierarchy w/o reading · Scale consistency · Reading comfort · Stress across long/i18n/zoom/narrow · Delivery). Fewest roles/families needed; semantic token names; `16px` ordinary body floor; **`45–75ch`** measure. **Light text on dark surfaces — compensate all 3 axes:** slightly looser leading, slightly wider tracking, **`+1` weight step**. Paragraph spacing OR first-line indent (never both). Butterick line breaks (balance headings; avoid lone last-word stragglers). **Optical alignment:** center cap-to-alphabetic bounds rather than outer box.
- **Color (`colorize`):** Strategy before swatches — emotional temperature, dominant relationship, contrast range, dosage. **4 page-scale strategies:** *Restrained* (world-tinted neutrals + 1 accent), *Committed* (1 saturated hue owns **`30–60%`**), *Full palette* (`3–4` named roles), *Drenched* (surface IS the color). Build semantic roles, not swatches. Prefer OKLCH (reduce chroma near black/white); **no gray on colored surfaces** (derive secondary text from surface/foreground hue); prefer opaque colors over stacked translucency; compose dark mode explicitly (never mechanical invert); pair color with shape/label/pattern in data viz. Minimums: `4.5:1` body, `3:1` large/controls/icons/focus (`7:1` AAA target).
- **Layout (`layout`):** 7-question audit (**squint test** reading order · Grouping via proximity · Interval rhythm · Content-matched topology · Mode-appropriate density · Structural adaptation · Extremes). Write a spatial thesis before moving boxes; **4-unit base spacing scale**; consistent sibling spacing; structural responsiveness; optical tweaks after viewing render.

---

## 7. Six Post-Build Steering Playbooks

| Cue | Goal & Scope | Concrete FigCraft Moves | Guardrails / Avoid |
| --- | --- | --- | --- |
| **`bolder`** | Amplify **1 named target** — *"everything else stays"* literally | Reuse existing motif & type scale at full strength (no new colors/fonts/radii without asking). Commit 1 decisive move, quiet everything around it. **Skeleton test:** strip copy — structure must still communicate purpose. | Adding effects = opposite of bold; if everything got louder, it got flatter. |
| **`quieter`** | Lower intensity without generic gray-on-white | Diagnose 6 sources (saturation, contrast extremes, weight, clutter, complexity, uniform scale). Desaturate to **`70–85%`**, **`10%`** accent rule, tinted grays (never gray on color), step weights down (**`900→600`, `700→500`**), remove non-functional gradients/shadows/glows/blurs, soften radii, snap rogues to grid. | Don't equalize all weights/sizes, turn pure grayscale, kill personality, or weaken affordances. |
| **`distill`** | Strip obstacles between user & **1 primary goal** (20% delivering 80% value) | **IA:** progressive disclosure, `1` primary + few secondary + hidden rest, say once. **Visual:** `1–2` brand colors + neutrals, **`1` font family, `3–4` sizes, `2–3` weights**, zero nested cards, drop unneeded cards for whitespace + alignment. **Layout:** linear flow, 1 alignment. **Content:** active voice, plain language, scannable bullets, no headers restating intros. | Don't cut needed features, break a11y/labels, confuse mystery with minimalism, or flatten hierarchy. |
| **`delight`** | Reveal character at **earned moments** | 6 spots: effort acknowledged, waiting made informative, empty/first-use orienting, empathetic error recovery, material response, useful discovery. Write 1-sentence delight thesis. Proportional to effort/consequence; clear next action first; still good on 100th use. | Never celebrate ordinary clicks, delay tasks, trivialize loss/money/privacy/errors, or violate OS conventions. |
| **`clarify`** | Rewrite unclear copy across the whole path | 4-part message hierarchy (1 fact now, next action, decision context, tone). Specific verb + object; consistent glossary; destructive names object + consequence; undo over confirm; confirmations never `Yes/No/OK/Submit`. Persistent form labels + blame-free inline validation. Errors = what failed + why + recovery. | Never alter factual claims/legal meaning; no jokes on high-stakes failures. |
| **`polish`** | Final refinement — **never concealed redesign** | Classify drift: missing token / one-off / conceptual mismatch / local defect. **5-tier triage:** (1) broken/blocked/inaccessible → (2) missing states → (3) flow/hierarchy/responsive/system drift → (4) visual inconsistency → (5) cleanup. Verify grid/optical alignment, tokens, contrast, coherent icon family, all states, touch targets, copy. | Don't polish 1 corner while leaving the rest weak; flag wrong concepts for redesign/`bolder`. |

---

## 8. Native Platform Craft & Cross-Device Adaptation

*(Native HIG / Material 3 govern structure, navigation & interaction in every mode; brand expresses via color roles, type scale, shape, and content.)*

- **iOS (`ios.md`):** Slop test = *"ported from a website"*. Safe areas (Dynamic Island, home indicator). Tab bar `2–5` sections (never actions); preserve edge-swipe back; large titles collapsing inline; inset grouped lists; **`44×44pt`** min targets; Dynamic Type (`11pt` floor, `17pt` Body); semantic system colors, `1` tint, system materials; SF Symbols; test Light/Dark + large text + iPhone/iPad.
- **Android (`android.md`):** Slop test = *"iOS wearing Android's skin"*. Bottom nav bar `3–5` destinations (rail/drawer on expanded width); predictive Back; edge-to-edge + cutout/IME insets; `1` FAB for primary action; **`48×48dp`** targets (`≥8dp` gap); Material type scale (`sp`); color roles + tonal elevation + dark theme (no quick invert); Material Symbols; test Dark + `1.3×` font scale + phone/tablet.
- **Idiom translation (translate, never transplant):** Tab bar ↔ Nav bar/rail/drawer · Edge-swipe back ↔ Predictive Back · Switch/segmented/picker ↔ Material switch/chips/pickers · Action sheet ↔ Bottom sheet/dialog · SF Symbols/Pro/Dynamic Type ↔ Material Symbols/Roboto/sp · System materials ↔ Tonal elevation.
- **Breakpoints & form factors:** Web content-driven `640 / 768 / 1024px` (`320px` to `4K`, portrait & landscape); separate input capability (fine/coarse/hover) from width. **Mobile:** single col, thumb-zone primary actions, bottom sheets, `44×44px` targets, `16px` body floor. **Tablet:** 2-col/master-detail, size-class driven (iPad Split View / Android multi-window can deliver phone-width windows!), touch + pointer. **Foldables:** hinge/posture aware. **Desktop:** multi-col, persistent rail, max-width caps, tables/charts/hover/shortcuts. **Print:** logical page breaks, strip chrome, expand URLs, limited ink. **Email:** `600px` max, single col, big button CTAs, no hover.
