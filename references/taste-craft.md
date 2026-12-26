# Taste Craft — Art Direction, Composition, Typography, Color & Media (FigCraft Edition)

> **On-Demand Reference:** Load **only** for `/design-explore`, `/design-ui` Workflow A (new `v1` builds or major visual resets), or explicit redesigns. Skip on minor `v1 -> v2` polish edits and unrelated chats.
> **Distilled & Adapted for Native FigCraft Canvas** from `Leonxlnx/taste-skill` (v2.6) and `Leonxlnx/taste-skill-classics` (MIT). All HTML/CSS/Tailwind/React/JS/Three.js/WebGL/motion-runtime/CLI instructions have been stripped.
> **Font Rule (Strict):** **Never default to `Inter`** (`Inter Tight`, `Inter Display` included). Use `Inter` **only** when the user explicitly requests it or strictly as a missing-OS-font fallback (e.g., `SF Pro` / `Segoe UI Variable` missing on host). Pair with `references/impeccable-craft.md` for world derivation and font-default discipline.

---

## 1. Brief Inference, Design Read & System Honesty

Before drawing any frame or picking tokens, read six signals in the brief:
1. **Page / screen kind:** landing (SaaS / consumer / agency / event), portfolio (dev / designer / studio), editorial/blog, product UI / dashboard, place/shop, or redesign.
2. **Vibe words:** minimalist, calm, brutalist, tactile, editorial, luxury, playful, serious B2B, dark tech.
3. **Reference signals:** named brands, linked products, pasted screenshots.
4. **Audience:** B2B procurement, design-conscious consumer, technical buyer, hiring manager, public-sector citizen.
5. **Existing brand assets:** logo, palette, typography, photography (primary inputs on redesigns, never optional).
6. **Quiet constraints:** accessibility-first, public-sector, regulated, trust-first commerce, kids' products (these override aesthetic preference).

**Mandatory One-Line Design Read** before creating nodes:
> *"Reading this as: `<page kind>` for `<audience>`, with a `<vibe>` language, leaning toward `<archetype or official design system>`."*

- **Ambiguity rule:** Ask at most **one** clarifying question, only when two directions genuinely diverge (e.g., calm minimalist vs. expressive editorial, or preserve vs. overhaul on a redesign). Otherwise declare the Design Read and proceed.
- **Anti-repetition mandate:** Never ship the same archetype, layout sequence, palette family, or serif twice in a row. Deliberately vary direction from the brief.
- **Design System Honesty:** Pick **one** system per project. Never mix incompatible systems (e.g., Material + Carbon). For dense enterprise dashboards, complex tables, multi-step wizards, or editors, defer to official platform/enterprise systems (`design-languages/*.md`) and apply only the contrast, typography, spacing, and anti-slop rules here. Label frosted/translucent canvas approximations as approximations — never as official Apple Liquid Glass.

---

## 2. Unified Steering Dial Matrix

Configure the project (or **each direction separately** in `/design-explore`) with `DESIGN_VARIANCE` / `MOTION_INTENSITY` / `VISUAL_DENSITY` (baseline **`8 / 6 / 4`** for marketing/editorial; adjust per preset below) plus optional `Creativity` (baseline **`8`**). `MOTION_INTENSITY` is design-time intent only (recorded for `/design-prototype` and Phase 2 `/figcraft-to-code`); never add static visual clutter to fake motion.

| Dial | Low (`1–3`) | Mid (`4–7`) | High (`8–10`) | Baseline |
| --- | --- | --- | --- | --- |
| **`DESIGN_VARIANCE`** (Layout asymmetry) | **Predictable:** Symmetrical 12-col grids, equal fractional columns, equal paddings, centered alignment permitted | **Offset:** ~`32px` overlaps, mixed image ratios (`4:3` beside `16:9`), left-aligned headers over centered data; centered hero banned above `4` | **Asymmetric:** Masonry, fractional grids (`2fr 1fr 1fr`), intentional empty zones (up to `20%` left indent), no two sections alike | `8` |
| **`VISUAL_DENSITY`** (Information packing) | **Art Gallery / Airy:** Massive whitespace, `128–192px` vertical section gaps, sparse focal points | **Daily App / Balanced:** Standard spacing, `64–96px` vertical section gaps, balanced cards & lists | **Cockpit / Packed:** Tight paddings, **no card boxes** (group via `1px` dividers + whitespace), **all numbers in Monospace** above `7` | `4` |
| **`MOTION_INTENSITY`** (Handoff intent only) | **Static / Restrained:** Calm, crisp rest state; minimal state cues | **Fluid / Subtle:** Gentle entrance/state-transition notes | **Choreographed / Expressive:** Storytelling reveals & rich transitions noted for `/design-prototype` | `6` |
| **`Creativity`** *(optional)* | Silent, monochrome, ultra-minimal, Swiss restraint | Balanced personality with clear grid discipline | Expressive editorial, inline image typography, dramatic scale contrast, bold asymmetry | `8` |

### Dial Inference & Use-Case Presets (`VARIANCE / MOTION / DENSITY`)

| Brief Signal / Use Case | `VARIANCE` | `MOTION` | `DENSITY` |
| --- | --- | --- | --- |
| Minimalist / clean / calm / editorial | `5–6` | `3–4` | `2–3` |
| Premium consumer / luxury / brand | `7–8` | `5–7` | `3–4` |
| Playful / wild / experimental / agency | `9–10` | `8–10` | `3–4` |
| Landing (SaaS, mainstream) | `7` | `6` | `4` |
| Landing (Agency / creative) | `9` | `8` | `3` |
| Portfolio (Designer / studio) | `8` | `7` | `3` |
| Portfolio (Developer) | `6` | `5` | `4` |
| Editorial / Blog | `6` | `4` | `3` |
| Trust-first / public-sector / regulated | `3` | `2` | `5` |
| Redesign — preserve / overhaul | match / match+2 | match+1 / match+2 | match existing |

---

## 3. Five Visual-Direction Archetype Playbooks

Pick **ONE** archetype per project (or assign **distinct archetypes** across Direction A/B/C in `/design-explore`). Do not blend substrates, corner-radius grammars, border philosophies, or ornament rules across archetypes.

### 3.1 Brutalist / Industrial & Tactical Telemetry
*Opt-in mechanical aesthetic fusing 1960s Swiss typographic systems, manufacturing manuals, and aerospace/military terminals.*

- **Sub-Modes (pick ONE; never mix light & dark):**
  - *Swiss Industrial Print (Light):* Paper `#F4F4F0` or `#EAE8E3` · Carbon Ink `#050505`–`#111111` · Single Accent: Aviation/Hazard Red `#E61919` or `#FF2A2A`.
  - *Tactical Telemetry / CRT (Dark):* Deactivated CRT `#0A0A0A` or `#121212` (never `#000000`) · White Phosphor `#EAEAEA` · Same single Red `#E61919`/`#FF2A2A` · Optional Terminal Green `#4AF626` **ONLY for one specific UI element** (e.g., one status readout), never general text.
- **Typography:**
  - *Macro headers:* Neo-Grotesque / Heavy Sans (`Neue Haas Grotesk Black`, `Archivo Black`, `Roboto Flex Heavy`, `Monument Extended`), `64–240px` across viewports, tracking `-0.03em` to `-0.06em`, leading `0.85–0.95`, ALL UPPERCASE.
  - *Micro data/telemetry/nav/coords:* Monospace (`JetBrains Mono`, `IBM Plex Mono`, `Space Mono`, `VT323`), `10–14px`, tracking `+0.05em` to `+0.1em`, leading `1.2–1.4`, ALL UPPERCASE.
  - *Rare disruption:* High-contrast serif (`Playfair Display`, `EB Garamond`) used sparingly with halftone/1-bit dot-matrix treatment.
- **Geometry & Surfaces:** Zero gradients, zero soft drop shadows, zero translucency. Corner radius **`0px`** everywhere. Rigid visible modular grid with `1px` or `2px` solid rules; elements lock to grid intersections. Alternate tightly clustered telemetry blocks against vast negative space.
- **Signature Elements *(EXCLUSIVELY in this archetype)*:** ASCII framing (`[ DELIVERY SYSTEMS ]`, `< RE-IND >`), directional glyphs (`>>>`, `///`, `\\\\`), industrial markers (`®`, `©`, `™`), intersection crosshairs (`+`), barcode stripes, thick hazard bands, technical identifiers (`REV 2.6`, `UNIT / D-01`), subtle halftone/scanline/grain texture.

### 3.2 Minimalist / Editorial & Utilitarian Workspace
*Calm, document-style product UI with warm monochrome hierarchy, crisp flat bento grids, and washed-out semantic spot pastels.*

- **Palette:** Canvas `#FFFFFF`, `#F7F6F3`, or `#FBFBFA` · Card `#FFFFFF` or `#F9F9F8` · Borders `1px solid #EAEAEA` (or `rgba(0,0,0,0.06)`) · Body ink `#111111` or `#2F3437` (never `#000000`) · Muted ink `#787774`. Spot pastels **only** for tags, inline chips, and subtle icon fills: Pale Red (`#FDEBEC`/`#9F2F2D`), Pale Blue (`#E1F3FE`/`#1F6C9F`), Pale Green (`#EDF3EC`/`#346538`), Pale Yellow (`#FBF3DB`/`#956400`). No bright section slabs, gradients, neon, or heavy glass.
- **Typography:** Primary Sans (`SF Pro Display`, `Geist Sans`, `Helvetica Neue`, `Switzer`, leading `1.6`) · Opt-in Editorial Serif (`Lyon Text`, `Newsreader`, `Playfair Display`, tracking `-0.02em` to `-0.04em`, leading `1.1`) · Mono (`Geist Mono`, `SF Mono`, `JetBrains Mono`). *(Apply §6 & `impeccable-craft.md` font-default checks before choosing overused serifs.)*
- **Layout & Components:** `96–128px` vertical section gaps; reading width `~896–1024px`. Bento cards: `1px solid #EAEAEA`, radius `8–12px` max, padding `24–40px`, shadows `<5%` opacity max. Primary CTA: solid `#111111` fill, `#FFFFFF` text, radius `4–6px`, zero shadow. Small uppercase pill tags (`12px`, `+0.05em`). Box-free accordions separated by `1px #EAEAEA` bottom divider + `+`/`−`. Keystroke chips `#F7F6F3`, `4px` radius, mono. Minimalist white mockup chrome with 3 small gray dots.
- **Icons & Imagery:** `Phosphor` (`bold`/`fill`) or `Radix UI Icons` at uniform stroke weight. Monochromatic continuous-line ink sketches with one offset muted-pastel shape. Desaturated warm imagery + subtle `4%` warm grain.

### 3.3 Soft / Tactile High-Craft
*Machined physicality, exaggerated concentric squircles, haptic nested enclosures, and calm gallery spacing.*

- **Sub-Archetypes (pick ONE vibe + ONE layout):**
  - *Vibe:* (1) **Ethereal Glass** (SaaS/AI/tech: OLED near-black `#050505`, soft non-purple radial glows, blurred translucent cards w/ `10%` white hairline, wide geometric grotesk); (2) **Editorial Luxury** (lifestyle/real estate/agency: warm creams, muted sage, or deep espresso — rotate per §5.2 when unrequested — variable serif display, `3%` paper grain); (3) **Soft Structuralism** (consumer/health/portfolio: silver-grey or clean white canvas, bold grotesk, ultra-diffused ambient shadows).
  - *Layout:* (1) **Asymmetrical Bento** (e.g., 8-col × 2-row beside stacked 4-col tiles; 1-col w/ `24px` gap `<768px`); (2) **Z-Axis Cascade** (overlapping cards w/ `−2°` to `+3°` tilt; zero tilt/overlap `<768px`); (3) **Editorial Split** (50% massive type left, staggered cards/pills right; vertical stack `<768px`).
- **Signature Anatomy:**
  - **Double-Bezel (Doppelrand) Enclosures:** Outer shell (`5%` black light / `5%` white dark, hairline ring, `6–8px` padding, `32px` radius) + inner core (distinct fill, `1px` `15%` white top highlight, concentric inner radius = `outerRadius − padding`, e.g., `26px`).
  - **Nested "Button-in-Button" Pill CTA:** Full pill (`24px` H / `12px` V padding); trailing arrow sits inside its own `32×32px` circular wrapper (`5%` black / `10%` white fill) flush with right inner padding.
  - **Floating Pill Navbar:** Detached `~24px` from top, centered, hug width, full pill radius.
  - **Frosted Glass Recipe *(approximation — never label official Apple Liquid Glass)*:** Light (`12%` white + `135°` `30%→8%` sheen, `32%` white stroke, `48%` top / `12%` bottom inner edge, shadow `18%` black `0 18 60`); Dark (`#0F172A` `42%` + `16%→4%` sheen, `18%` stroke, `22%` top inner highlight, `42%` black shadow). Keep solid `96%` opacity fallback spec.
- **Typography, Spacing & Icons:** `Geist`, `Clash Display`, `PP Editorial New`, `Plus Jakarta Sans` *(justify against `impeccable-craft.md` default warnings)*. Vertical section padding `96–160px`. Ultra-light precise icons (`Phosphor Light`, `Remix Line`); avoid thick generic borders and harsh `≥30%` shadows.

### 3.4 High-Craft Product / Stitch Standard
*Clinical-warm studio aesthetic (`Creativity 8 / Density 4 / Variance 8 / Motion 6`) for clean SaaS, product marketing, and refined app surfaces.*

- **Palette (1 accent `<80%` saturation):** Canvas `#F9FAFB` · Surface `#FFFFFF` · Charcoal Ink `#18181B` · Steel Secondary `#71717A` · Muted Slate `#94A3B8` · Whisper Border `1px rgba(226,232,240,0.5)` · Diffused Shadow `0 20 40 -15 rgba(0,0,0,0.05)`. Single accent: Emerald `#10B981` (growth/data), Electric Blue `#3B82F6` (productivity/SaaS), Deep Rose `#E11D48` (creative/editorial), or Amber `#F59E0B` (community/warm).
- **Typography:** Display `Geist`, `Satoshi`, `Cabinet Grotesk`, or `Outfit` (`36–60px`, `700–900`, `-0.025em`, `1.1`). Body same family (`400`, `16–18px`, `1.65`, `65ch`, `#71717A`). Mono `Geist Mono` or `JetBrains Mono` (`13px`; **all numbers mono when `Density > 7`**). Dashboards/software UIs: **Sans + Mono exclusively** (no serifs).
- **Hero & Layout:** Inline type-height rounded photos between headline words (stack below on phone). Zero text-on-photo overlap. Asymmetric split (centered banned when `Variance > 4`). **Max 1 primary CTA** (no secondary "Learn more"). Max width `1400px`, H-pad `16px` mobile / `32px` tablet / `64px` desktop. Feature Bento: Row 1 = 3 cols | Row 2 = `70/30` split (or `2fr 1fr 1fr`).
- **Components & Breakpoints:** Cards radius `40px`, padding `32–40px` (replace with `border-top` dividers/whitespace when `Density > 7`). Flat buttons, zero outer glow. Forms: label strictly above input, helper, Deep Rose error below, `8px` vertical stack gap, no floating labels. Verify at **`375 / 390 / 768 / 1024 / 1440px`** (`<768px`: 1-col, `16px` pad, `24px` gap, full-width buttons, `44px` tap targets, `14px` body floor).

### 3.5 Editorial Showcase, AIDA Chapters & Bento 2.0
*High-impact landing-page composition & pattern vocabulary.*

- **AIDA Chapter Rhythm:** Navigation → **Attention** (wide Hero) → **Interest** (gapless Bento / interactive features) → **Desire** (showcase / media / editorial depth) → **Action** (high-contrast close + footer). `128–192px` vertical padding between airy chapters.
- **Hero 2-Line Iron Rule:** Wide container (`1024–1152px+`) so words flow horizontally — never a narrow 4–6 line text wall. Headline **max 2 lines** on desktop (`3` max editorial split; `4+` is a font-size error). `48–60px` for `>6` words; `60–72px` for `3–5` words (up to `88px` poster showcase). Subtext **max 20 words** (3–4 lines). Desktop top pad max **`96px`**. Max **4 text elements** (0–1 eyebrow, headline, subtext, 1 primary + max 1 secondary CTA). Hero options: Asymmetric Split, Artistic Asymmetry, Editorial Manifesto, Cinematic Center (`Variance <= 4` or launch only), Media Mask, Kinetic Type, Curtain Reveal.
- **Gapless Bento & Bento 2.0:** **`N` items = `N` cells** — mathematically verify spans so zero dead cells/missing corners exist (`3 → 1+2 / 2+1`; `5 → 2+3 / 3+2 / hero+4`; favor 3–5 intentional tiles over 8 cluttered ones). At least **2–3 tiles** carry visual variance (photo, subtle gradient, pattern, tint) — never 6 white-on-white text cards. **Bento 2.0 ("gallery presentation"):** `#F9FAFB` canvas, `#FFFFFF` tiles, `40px` radius, `32–40px` pad, whisper border + diffused shadow, **titles & descriptions placed OUTSIDE and BELOW** each tile.
- **5 Classic Product-UI Tile Archetypes:** Auto-Sorted List · Command/Prompt Input Bar · Live Status + Notification Pop · Wide Horizontal Metric Stream · Focus Document + Floating Contextual Toolbar.
- **Pattern Vocabulary:** Floating Dynamic Island pill, dock-style edge bar, minimal split nav, mega-menu, speed-dial action cluster, masonry, split dual-col, stacked deck, Z-axis stack, alternating zig-zag (**max 2 consecutive**), inline typography images, vertical-slice accordion strips, coverflow carousel, overlapping-portrait quote carousel, single partner marquee.

---

## 4. Layout Rhythm, Grid, Heroes & Cards (`taste-skill 2.6`)

### 4.1 Vertical Air, Grid & Equal Edges
- **Same-ground section padding (top AND bottom):**
  - Regular: Desktop `144px` (`288px` total gap) · Tablet `112px` · Phone `88px`.
  - Thin section (single standalone main claim): Desktop `72px` · Tablet `56px` · Phone `48px`.
  - Compact continuation: Desktop `112px` · Phone `80px`.
  - 1440 density presets: Open `173px` · Regular `144px` · Compact `130px`.
  - Pause boundary (once per page before story turn/close): double same-ground gap.
- **Internal gaps:** Heading → lead `20–24px` · Heading block → content `56px` (1440) / `40px` (phone) · Card/grid gaps `≥24px` (desktop) / `≥16px` (phone) · Caption/fact beside picture `16–32px` (1440) / `12–20px` (phone), always closer to its picture than next heading.
- **Empty-space anti-patterns:** No empty stretch `>280px` (1440) / `>200px` (phone) without ground change, picture, or focal moment; no section `>1/3` empty dead height; adjacent sections never closer than `72px` (1440) / `56px` (phone).
- **12-Column Grid (`24px` gutter desktop, `12px` phone):**
  - `1240px` wrap (edges `x100` / `x1340` at 1440) OR `1280px` place column (edges `x80` / `x1360`; spans: 3=`302`, 4=`411`, 5=`519`, 6=`628`, 7=`737`).
  - Phone (`390px`): `24px` side margins → one `342px` column or two `165px` tiles (`12px` gap; never `<165px`).
- **Alignment:** Header, section content, and footer share exact left/right edges. Text aligns to **at most 2 left lines**. Card rows (`6+6`, `4+4+4`, `3+3+3+3`) fill every slot with equal heights. Top-align splits (max `2:3` portrait crop; mirror at most once; always stack **text first** on phone).
- **Responsive reflow:** `1024–1279`: 3-up → 2-up · `640–1023` (verify `768×1024`, `820×1180`): splits stack text first, full-row cards, zero half-empty rows · Phone (`390`): controls `≥44px`, text `≥13px` (`14–16px` body), option result visible beside picker.

### 4.2 Page Sequence, Scene Roles & Visual Variety
- **Targets (excluding footer):** `5–7` sections + close. With `≥7` sections use `≥4` distinct layout families; 9-section product story uses `≥5` families + `≥2` width changes (ground color change alone ≠ width change). Max **2 adjacent splits**. Any card grid appears at most **twice per page** (no identical neighbors).
- **Pacing & coverage:** Calm section (quote/prices/FAQ) after at most 2 visual sections; back third calm before close. Section height `0.85–1.4` screens, `~40` running words per screen. Show section's subject on **`≥3 of every 4`** desktop screens (text-only `≤1/4` of plan, close excluded).
- **7 Scene Roles (no two neighbors share a role):** `bleed`, `display`, `object`, `screen`, `split`, `quiet`, `practical`. At least `3` scenes after hero are `bleed`/`object`/`screen`; at most `2` `practical` scenes (forms, prices, FAQ, hours — only place for boxed panels).
- **Whole-product repeat cap:** Show whole physical product in hero + max `2` additional sections (recolor counts as whole). Elsewhere show use, parts, output, or setting.
- **Scale jump:** One dramatic scale shift after a small text spread (edge-to-edge picture or `48px` statement line). Cover the heading — visitor should still recognize the section's kind with one clear dominant element (rest ~half its scale).
- **Recommended 6–7 Section Orders:**
  - *Software:* hero → wide product view → logo wall → feature grid → single quote → pricing → close.
  - *Tech:* hero → evidence → wide product view → code panel → integration grid → pricing → close.
  - *Product/hardware:* hero → object in use / annotated plate → specs → comparison → price & delivery → close.
  - *Gaming:* hero → wide world view → editorial statement → photo gallery → product shelf → close.
  - *Service:* hero → case studies → wide view / steps → team / FAQ → close.
  - *Place:* hero → visit & hours / shelf / gallery → menu / split / event list → FAQ → close.

### 4.3 Content-to-Form Mapping & Place Grids
- **Ordered steps w/ handoffs/durations:** Vertical rail w/ numbered stops, week/day strip, or route line (number **only** dependent steps with distinct results).
- **Product views:** Span `≥7` cols, `≥360px` tall (hero window `≥880×480px`); multi-use = single frame w/ switcher (never repeat identical screenshot).
- **Pricing & specs:** 1 price = plain line beside action (never a plan table). Price comparison = bars from zero on one scale or itemized receipt w/ dotted leaders. Range/spec = horizontal proportional ruler or dimension drawing beside ruled unit-aligned rows. Identical open days = **one sentence** (never 7 "Open" tiles); 24-hour bar only when days differ.
- **Reading column:** Max `720px` centered (compact definition lists max `42rem`).
- **Options (3–4 finishes/colors/models):** Side-by-side swatches/thumbnails or horizontal swipe row swapping 1 frame — never stacked full-width photos on phone.
- **Anatomy callouts:** Directly on part, within `72px`, or `1px` leader line (1 bend, `4px` ring at part, labels on 2 straight edges, no crossing lines, 1 focal color).
- **Before/after pairs:** One full-strength view at a time (toggle/divider), never butted side-by-side.
- **Place grids:** Goods = 4-up (span-3), `1:1` (`302×302`) or `4:5` (`302×378`), uniform ratio/light, flat 1-step fill or `1px` hairline, no shadow/radius/pill, 2-up `165px` on phone. Orders = 3-up (span-4), `4:3` (`411×308`). Menus/lists = `≥16/24` (`13px` group labels), rows `≥44px`, name left, tabular price right, separated by space.
- **Edge-to-edge bleed cap:** Hero + max **1** extra full-bleed section; break 3 consecutive wrapped photo sections with bleed, edge-split (5-col text / edge photo), color-half, or near-bleed (`8px` inset & gap). Every bleed carries `≥1` readable `≥16px` line.
- **Close:** Never a card; sit words + 1 main action directly on ground. Fold into final form rather than closing twice. Never a lone form on a saturated brand slab.

### 4.4 Heroes (Quantitative Specs)
- Occupy `72–100%` of first viewport (`120px` below nav desktop / `72px` phone, or centered vertically). Never slice next heading/action at fold.
- **Scale:** Display `80–100px` (names up to `160px`) **only** for client name or `≤4`-word standalone headline. Quiet `40–64px` (`36–40px` phone) mandatory for `≥5` words. `<36px` at 1440 is not a hero. Title spans `≥54%` of content width (`≤45` chars for 2 lines at 84px; `≤20` chars at 80px).
- **Product window:** `85–100%` of column (`≤40px` side margin), top at `y350–480` (1440×900), visible height `≥44%` (`≥396px` at 1440×900, `≥338px` at 1024×768, `≥300px` phone), full height `≤760px`.
- **Object crossing display type:** Never obscure `>1/3 (33%)` of any letter's ink.
- **Bottom edge:** Either whole (`≥24px` clear ground) OR deliberate bleed (cut `≥96px` through fade, focal clear above). Never a `1–23px` sliver.
- **Phone (`390×844`):** Text first (photo above only if full hero clears `≥24px` + bottom bar above fold); keep object received, connection, and offer inside first `844px`.
- **Place hero forms:** `band` (photo above, h1 cols 1–8 + action right, zero overlay), `bleed` (solid ground panel `68%` wide / `48px` pad), `foot` (`72–84px` h1 in lower left, `≤35%` bottom scrim across lowest `40%`), `split` (7-col text / 5-col photo), `name` (band + giant name up to `160px`). Shop letterbox option: `1280×538px`.

### 4.5 Cards, Panels & Product UI Fragments
- **Two-Level Rule (never 3):** `card > panel (lit picture) > UI fragment`. Never nest bordered box > grid panel > white UI card, or card-in-card text. Ordinary repeating items sit directly on ground (no border/shadow/side pad); reserve flat boxes (`16px` radius, `24px` pad / `20px` phone; split filled `48px` pad) for actionable items (plans, products, rooms, docs).
- **Card typography:** Title `1` line `20px` (`18px` phone) weight `500`, `8px` gap. Body max `2` lines `16/24px` **secondary ink** (`≤46ch` / ~`18` words) — all running card copy is `16px` secondary ink, never tiny `15px` muted grey. `32px` gap from last text to panel; panel occupies lower `60–65%` (`264–340px` desktop / `180px` phone).
- **Panel variants & concentric radius:** Default (bottom bleed, top `12px` radius), Inset (`8px` margin; `innerRadius = outerRadius − margin`, min `6px`), Flush (side + bottom flush), Top (image top, text below), Device (status row on card, screen bleeds bottom). Add `1px` inner edge ring over panel & cut UI. Vary ≥3 placements across a 2×2 (`corner`, `rise`, `low stack`, `right`); 1 focal card `2–4×` larger. Icon-in-tinted-square is **not** a feature picture (`>50%` card height).
- **Plans as objects:** Picture of contents + name + `1` price `≥64px` + `1` action; compare differences on 1 shared scale.
- **UI fragments:** Show real domain (diff for code review, invoice for billing, calendar for booking; gaming takes zero UI fragments). Body `≥13px`, meta `≥12px` rendered (`15px` if scaled `0.8×`), weights `400/500`, `≥4.5:1` contrast, `#FFFFFF` light / `#1C1D20` dark (1 step lighter than `#151517`), `1px` `12%` ink border, `12px` radius. **Accent appears ONCE per fragment** (active row/date/bar); buttons/switches use ink.
- **Min fragment widths:** chat `140`, checklist `160`, slider `215`, toggles `230`, search `240`, terminal/calendar `280`, stat `285`, cursor `290`, files `300`, diff/pipeline `280`, notify `340`, code `365`, doc `400`, window `456`. Edge rule: `≥24px` clear ground OR cut `≥24px` (`16px` phone) — never `1–23px` slivers; edge fades `64px` (`40px` short). Keep whole terminal status rows uncut.
- **Full product window bar:** `≥6` nav items, toolbar, main + detail pane, `5–8` rows (`32–44px` tall, `12–14px` in 3 ink tones), 1 selected state, 1 focal color `5–8` times, `1px` rules at `8–16%` ink only under headers/between panes. Phone mock `≥300×600px` (`~1:2.1`, radius `15–17%`, bezel `≤2.5%`); laptop `16:10`, base `2–3%` thick.
- **Lit panel grounds (behind UI ONLY — zero patterns/grids/contours/dots!):** Sand (`#d9ccb7`/`#e9e0d2`/`#2a2622`/`#a8794a`), Sky (`#c6d3df`/`#d6e0e9`/`#25303a`/`#3f6a92`), Sage (`#cdd6c6`/`#dce3d6`/`#262d24`/`#6c8e63`), Mist+Sand (`#a3b0b6`/`#c49a6c`, max 1/page).

---

## 5. Surfaces, Color, Palette Rotation & Grounds

### 5.1 Color Calibration & OKLCH Discipline
- **Single Accent Lock:** Max **1 accent color**, saturation **`<80%`**, identical across every section. Neutral polarity lock: never mix warm and cool grays in one project. No pure `#000000` (use off-black `#111111`/`#18181B`/`#0A0A0A`–`#121212`).
- **Quiet-page ground budget:** Max **2 section grounds** before footer (hard cuts at full-width edges, zero section borders or inset `80%+` boxes holding headings). Tint surface = same hue, **`4–9` OKLCH lightness points** from base. Dark ground = within `5` lightness points of black, max `1` neutral step, static grain `≤6%`, zero colored glow behind cards/products.
- **Brand color as ground (calm pages):** Max `1` section (`~1.2` screens) near page end; content fills `≥2/3`; muted only (OKLCH chroma `0.04–0.11`, lightness `0.28–0.80`); button ink `≥4.5:1` (`≥7:1` on places).
- **Accent & neon bans:** No neon mint/lime/cyan (OKLCH `C ≥ 0.17` at `L 0.6`, or `C ≥ 0.12` at `L 0.8`), no magenta `≥0.17`, no AI-purple/violet/lavender (override *only* if explicitly requested by brief/brand). **Match accent temperature to photo light:** warm lit photos (lamps/candles/fire) take warm/neutral accents — never green, teal, or blue.
- **Mix in OKLab** (not OKLCH where `C ≤ 0.02` turns pink). Ground chroma `<0.12`. **Contrast:** ink `≥7:1`, muted `≥4.5:1`; on photo grounds measure darkest `5%` (`≥4.5:1` body, `≥3:1` large, lightness spread `≤24` beneath text).
- **Gradients & studio backdrops (tech/hardware only, never place pages):** Derive from palette tokens; **4–6 eased radial stops** in 1 hue + `4–10%` static grain/dither (zero 2-stop decorative linear gradients). Recipes: *Lit studio sweep* (`50–60% × 40–50%` ellipse centered `35–42%` down), *Corner glow* (`110–130%` radius, 5 eased stops), *Painterly field* (`4–6` ellipses blurred `60–120px`, 10% oversize cropped), *Spotlight floor*, *Product-color wash*, *Grid marks* (`12–18%` ink dots/plusses on 1 dark tech band — never over text).
- **Expressive pages (`quiet` | `lively` | `loud`):** Every expressive move must name its brand/world source. Caps: `≤4` flat grounds, `1` material frame style, `1` edge treatment between grounds, `1` crossing element per boundary (never over text/prices/controls), `≤2` stickers/screen (`≤8°` tilt), `1` button family (`≥44px`), `1` still texture (`5–7%`), max `2` off-scale words (hero + close).
- **Cut clichés:** Linen grids, stone-as-cloth, empty studio sweep without object, diagonal two-tone field, repeated monogram wallpaper, stoneware drips, desktop-scale halftone dot sheets.

### 5.2 Upstream Premium-Consumer Palette Rotation (`taste-skill-classics v2`)
For cookware, wellness, artisan, luxury, heritage, and DTC home-goods briefs — unless the brief explicitly requests warm craft/beige — avoid repeating warm beige/cream + brass/clay/oxblood/ochre + espresso (`#f5f1ea`, `#f7f5f1`, `#fbf8f1`, `#efeae0`, `#ece6db`, `#faf7f1`, `#e8dfcb` / `#b08947`, `#b6553a`, `#9a2436`, `#9c6e2a`, `#bc7c3a`, `#7d5621` / `#1a1714`, `#1a1814`, `#1b1814`) and rotate across:
1. **Cold Luxury:** silver-grey + chrome + smoke
2. **Forest:** deep green + bone + amber
3. **Black & Tan:** true off-black + warm tan, sharp contrast
4. **Cobalt & Cream:** saturated blue + single neutral
5. **Terracotta & Slate:** warm rust + cool grey (no brass)
6. **Olive + Brick + Paper:** muted olive + brick-red
7. **Monochrome + Single Saturated Pop:** off-white + off-black + one crisp accent

---

## 6. Typography & Type Craft

- **Strict Font Rule:** **Never default to `Inter`** (`Inter Tight`, `Inter Display` included) — use `Inter` solely if explicitly requested or strictly as a missing-OS-font fallback. Avoid generic defaults (`Roboto`, `Open Sans`, `Lato`, `Montserrat`, `Poppins`, `Space Grotesk`, `Plus Jakarta Sans`) in custom/stylized designs unless an OS preset or brief requires them. Avoid retired expressive faces (`Alfa Slab`, `Zilla Slab 700`, `Anton`, `Big Shoulders`, `Bungee`, `Grenze`, `Pirata`, `Jacquard`, `Lilita`, `Gaegu`, `Courier Prime`).
- **Family cap:** **1 family** (or `1` display + `1` text with fixed jobs). **Never 3 families.** Max 4 weights/files.
- **Serif discipline:** Default to sans display; serifs are **banned on dashboards/cockpits**. When a brief genuinely warrants serif (editorial, publication, heritage, luxury, brutalist disruption), avoid overused defaults (`Fraunces`, `Instrument Serif` — plus cross-check `impeccable-craft.md` §2 training-data list) and rotate across projects (`PP Editorial New`, `GT Sectra Display`, `Reckless Neue`, `Tiempos Headline`, `Recoleta`, `IvyPresto`, `Migra`, `Saol Display`, `Domaine Display`, `Canela`, `Schnyder`, `Tobias`, `ITC Galliard`, `EB Garamond`).
- **Weights & scale (quiet):** Display `400` (product/service/place) or `500` (tech) — **size & tight tracking carry hierarchy, never bold-and-big**. Body/UI `400` and `500` only (`600` solely for monogram tile; never `700/800` on quiet pages; no light weights `<20px`). H1 `84/40` (`40–64px` if `≥5` words), H2 `56/32`, H3 `20/18` (500), Lead `20/18`, Body `16/24–26`, Nav `14`, Button `15`, Label/meta `12–13`.
- **Tracking & leading:** Body/H3 `0` · H2 `-0.008em` · `32–64px` display `-0.012em` to `-0.02em` · `64–80px` `-0.02em` to `-0.04em` · `>80px` `-0.03em` to `-0.045em` & leading `0.88–0.96`. Italic descenders (`y g j p q`): minimum **`1.1` line-height** + bottom clearance.
- **Type-led composition:** Scale contrast **`≥6:1`** (largest vs smallest), `≤3` sizes, `1` dramatic move only, highlight a word with italic/bold of **the same family** (never swap a lone serif word into a sans headline). Pull overhanging letters (`T`, quotes) `4–10px` left optically.
- **Craft checks:** Tabular lining numerals in price/date/count columns; zero zebra-striped tables; zero fake small caps / synthetic bold / synthetic italic; enable optical sizing at display sizes; measure in `ch` matches element's own font size; balanced 2-line headlines.
- **Drawn wordmark (max 1 wordmark + 1 show move per page):** One client-rooted move only — hand-tuned tracking, round-to-stem ligature, stacked lockup (`0.3×` secondary words), real stylistic alternate, waterline dip, literal stroke-matched letter swap, or horizontal cut (tech clients get quiet moves only). Reject swapping words, word marquees, outlined display words, photo-filled letters, highlighter bands, and fake hero count-ups.

---

## 7. Icons, Brand Marks, Diagrams & Data Pictures

- **Tool/file brand icons vs UI glyphs:** Keep real tool/file marks in brand colors on a soft light tile (even on dark grounds); never mix color marks with mono marks. UI glyphs stay **1 color**, **1 set**, **1 stroke weight** (`1.5–2px` at `24px`, round caps/joins, 1 radius). **Zero rainbow icon tiles.** Third-party violet logos keep real colors; customer logo walls use 1 ink at `70–85%` opacity, uniform boxes, real permitted names only.
- **Original brand mark:** Skip if wordmark suffices. Derive 1 observable trade feature; flat 1-color on 16/32-unit grid, `1–3` filled paths, openings `≥2px` at `16px`, zero tiny islands, zero gradients/shadows/hairlines.
- **Diagrams (connections, never UI screens):** `≤8` spokes, `≤12` nodes/card, `1–3` word plain labels, real-looking metrics, core in ink, accent strictly on active path, hairline lines. Tech `0–2`, product/service `≤1`, place `0`.
- **Data pictures:** Open with *"In one second I should see..."* (plain text for lone figure; table for lookup). **Bars start at zero on one scale.** **Direct labels at series end — zero separate legends.** Primary series `2.5–3px` accent w/ soft fade fill; secondary `<2px` grey; quieter gridlines; encode with geometry/text too (never color alone); 1–2 turning-point callouts; plot fills `≥70%` frame width; tabular numerals.

---

## 8. Photography, Drawn Objects, Scenes & Mascots

### 8.1 Photography & Image Direction
- **One picture language per page:** Photos OR drawings — never mix. Every photo proves its heading (*"heading says X, picture shows Y"*). Whole views for rooms/buildings/named projects (uniform sizes for named projects); max `2` occurrences of same subject; each photo file used **once**. Soft/blurry photos never `≥60%` viewport width.
- **Framing & quiet areas:** Lead photo fills edge-to-edge or `≥60%`, cropped on `≥2` sides. Place subject on rule-of-thirds (never dead-center default), keeping faces, hands, attachments, and endpoints uncut. Separate `3:4`/`4:5` phone crop. Place words strictly on calm areas (`<25 L*` span OR `<1.5 L*` pixel delta). **Directional scrim ONLY under text** (`50–60%→0%`, `120–160px` deep; place foot max `35%` over lowest `40%`) — never a flat veil.
- **One light band per page:** Daylight (`L* ≥ 68`) vs Low light (`L* < 38`); Warm (`b* 5–14`) vs Neutral (`b* -2–7`). Avoid sunlit warm shots with large cold sky (`b* < -12` covering `≥15%`) in warm sets. Never duotone/tint/grain real color photos (esp. food/goods). Consistent corner treatment (all square OR one soft radius).
- **Editorial sets:** 3–6 photos in 3 sizes (`~4:2:1` area, `12–16px` gap) · Stagger (shared top line, `12px` caption gap) · Near (`8px` inset & gap) · Detail beside whole (`3–4×` closer, `60–120px` overlap) · People series (identical ratio, head scale, ground tone, baseline — never random circles).

### 8.2 Drawn Objects, Scenes & Mascots *(Illustrated Pages ONLY)*
- **Drawn objects:** Silhouette recognizable filled black, 1 part breaking outline. Upper-left light; **3 tones per part** (`8–14` lightness points apart). `1–1.5px` rim highlight + tight contact shadow (`4–6px` blur, `40–50%`) + wide ambient shadow (`16–24px`, `20–30%`). Gradient along form (never bounding box). Material cues: matte (+`5–8%` grain), gloss (hard `40–70%` highlight), metal (adjacent light/dark bands), glass (dark center + colored rim + 1 window reflection), fabric (`10%` weave), paper (near-white ramp + hairline). 3-scale detail (`200px` / `600px` / close-up). Max `3` stroke weights (`1.8` / `1.1` / `0.7px`). **Anti-clip-art:** break at least 3 of {flat fill, even outline, no shadow, centered small}.
- **Scenes:** Fill viewport or `≥60%` cropped off `≥1` edge; `4–6` overlapping layers stepping `8–12` lightness points per layer; `20–40%` haze band above horizon; palette of `5` (dark/mid/light/accent/counter `<10%`); 1 small figure for scale; calm upper sky.
- **Mascots:** 1 trade clue + 1 living gesture, recognizable at `32px` silhouette; 1 repeated base shape, slightly lopsided; 5 face marks (eyes `≥6%` body width + glints + mouth, wide & low, legible at `48px` & `24px`); whole-body pose (`5–10°` lean, `5–15%` squash/stretch, dynamic shadow); 1 rig across `3–5` poses; limb separation via darker tone step; hero `≥280px` tall, return `≥96px`; **never** on payment, destructive, or dense data screens.

---

## 9. Redesign Protocol & Conflict Reconciliation

**Redesign Mode:** Detect *Greenfield* vs *Preserve* (audit first, match dials, keep IA/voice/brand) vs *Overhaul* (new visual system, keep content/IA). Modernization levers in priority order (stop once met): (1) Typography refresh → (2) Spacing & rhythm → (3) Color recalibration → (4) State polish → (5) Hero/key-section recomposition → (6) Full block replacement. **Never change silently:** routes/URLs, primary nav labels, form field names/order, brand mark, legal/consent copy.

| Tension | Resolution |
| --- | --- |
| **Serifs** (`Minimalist`/`Soft` vs `Stitch`/`v2`) | Default sans display. Opt-in serif only when brief/archetype warrants editorial/luxury/heritage/brutalist disruption — never dashboards. Rotate & avoid `Fraunces`/`Instrument Serif` default. |
| **Centered hero** (`Variance <= 4` vs `> 4`) | `> 4` → asymmetric/split; `<= 4` or manifesto/launch → centered allowed. |
| **Hero CTA count** | Strict Stitch: `1` primary. Standard landing/editorial: `1` primary + max `1` secondary. |
| **Warm cream/espresso** | Only when Minimalist/Editorial/brand explicitly asks for warm craft; otherwise rotate §5.2 families. |
| **Eyebrow pills** | Enforce global cap `≤ ceil(sectionCount / 3)` (or delete entirely per `impeccable-craft.md` when unrequested). |
| **Borders vs shadows / Industrial markers** | Strictly honor **one** chosen archetype; telemetry `[ ]`, `REV`, `+` crosshairs belong **exclusively** to Brutalist. |

---

## 10. Consolidated Pre-Ship Mechanical Audit

- [ ] One-line Design Read + dials justified from brief; **one** archetype locked (zero cross-archetype mixing)
- [ ] Page Theme Lock (1 polarity) · Color Lock (1 accent `<80%`, no mixed warm/cool grays, no pure `#000000`, no AI-purple/neon) · Shape Consistency Lock (1 radius scale)
- [ ] Strict Font Rule (no default `Inter`, serif justified & rotated, `≥1.1` leading on italic descenders, tabular figures in columns)
- [ ] Hero: `≤2` headline lines, `≤20` subtext words, `≤4` text elements, `≤96px` top pad desktop, CTA visible above fold, no `1–23px` slivers
- [ ] Single-line desktop nav (`≤80px`), CTA `1–3` words (zero duplicate intent), max `2` consecutive splits, `≥4` layout families per 7–8 sections
- [ ] Two-level card nesting max, Bento `N` items = `N` cells, `≥2–3` visually varied tiles, zero nested card-in-card, zero ungrounded decorative strips/eyebrows/em-dashes
- [ ] Photos prove headings, 1 light band, real color preserved, directional scrims only; UI fragments show real subject with 1 accent use
- [ ] WCAG AA contrast verified across buttons, ghost CTAs over photos, inputs, placeholders, errors, and both Light/Dark modes
- [ ] Responsive reflow checked (`375 / 390 / 768 / 1024 / 1440px`, `≥44px` tap targets, `14–16px` body floor) + full UI states designed
