# SVG Illustration Style Catalog & Craft Guide (`vector.generate {svg}`)

> **On-Demand Reference:** Load **only** when drawing Empty States, Onboarding scenes, Feature Explainers, or Hero spot illustrations in FigCraft (`vector.generate {svg}`). Specs adapted from `MengTo/Skills` (`agent-skills/illustration/`, **MIT License**) with PNG renders, HTML demos, and Node/Python runtime scripts stripped. Per-style JSON specs live in [`assets/illustration-styles/`](../assets/illustration-styles/manifest.json).

---

## 0. Integration Rules, Color Binding & Reconciliation with `taste-craft.md` §8.2

1. **One Picture Language Per Product:** Pick **one** style slug from Section 1 across the entire app/site (Empty States, Onboarding, Hero). Never mix `flat` + `grainy-gouache` + `outlined-cartoon` + photography on the same product or screen.
2. **Seed Palettes Are Role References Only — Never Forced Hexes:**
   - Every file in `assets/illustration-styles/*.json` sets `seedPaletteOnly: true`. Upstream `seedBackground` / `seedPalette` entries (such as warm paper `#f4f1ea`/`#ece7da`/`#f8f0e3`, hot pink `#FF81BE`, or neon mint `#4fd592`) **illustrate value ratios and ink counts only** — **never** paste them unrequested onto an unrelated product!
   - **Production builds (`00 - Design System` present):** Author SVGs with clean placeholder hexes matching your project's color roles (background, ink, muted tone, 1 accent), import via `vector.generate {svg}`, then immediately inspect child `VECTOR` layers (`{id, depth: 2}`) and run `variable.bind` (`field: "fill"` / `"stroke"`) to canonical `"Color"` variables (`bg/surface`, `bg/subtle`, `ink/primary`, `ink/muted`, `accent/primary`, derived `{mix}`/`{alpha}` steps) so **both `Light` and `Dark` modes switch cleanly** and `token.hardcoded-color` stays `0`.
   - **Explorations (`/design-explore`):** Each direction may use its own isolated style + palette (`Color/DirA..C` or exploration hexes).
3. **Relationship to `references/taste-craft.md` §8.2 (No Conflict):**
   - `taste-craft.md` §8.2 governs **3-tone shaded drawn objects, atmospheric depth scenes, and recurring brand mascots** (e.g., break ≥3 clip-art markers; never place mascots on payment/destructive/dense data screens).
   - **This catalog** governs **stylized 4:3 spot/editorial SVG cards** where a flat or outline-driven graphic idiom is *intentional* (`flat`, `flat-with-black`, `one-line`, `outlined-cartoon`, `line-interior`, `halftone-line`, `bold-pop`, `teal-spot`, `two-colour-brush`, `vintage-emblem`, `framed-panel`, `ink-sketch`). `grainy-gouache`, `isometric-mono`, and `isometric-v2` overlap closest with §8.2's tonal depth rules.
4. **FigCraft `0.21.0` SVG Import Safety:**
   - One self-contained `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 360">` (4:3 card). All numbers below assume `480` wide.
   - **Presentation attributes only:** Zero `<style>`, `class`, `<script>`, `<image>`, `<foreignObject>`, external `href`/`url()`. Prefix every internal `<defs>` ID (`ex-grad`, `ex-clip`) so multiple inline cards never collide.
   - **Prefer pure geometry over heavy SVG filters:** Avoid complex `<feTurbulence>` / `<feDisplacementMap>` filters inside `vector.generate {svg}` (they may degrade or rasterize unevenly); express hatching, stipple/halftone dots, wobble, and edge grain as crisp vector paths/circles or subtle FigCraft fills/opacity overlays.
   - **No double corner radius:** Draw any full-card background as a square full-bleed `<rect width="480" height="360">` with no `rx`; let the parent FigCraft card frame apply `cornerRadius` + `clipContent: true`.
   - **Keep copy outside the SVG for UI / RTL:** Omit sentences inside Empty-State SVGs — place headlines, descriptions, and CTAs as real FigCraft text layers bound to the project font (**Strict Font Rule:** never default to `Inter`). In `/design-rtl`, choose centered/direction-neutral compositions or mirror intentionally without flipping embedded letters/numbers.
   - **Complexity guard:** Stay crisp and legible at `1×` (`200–320px` inside mobile Empty States); reserve dense prop clusters (`bold-pop`, `framed-panel`, `isometric-mono`) for wider desktop/onboarding slots.

---

## 1. The 14 Style Packs (`assets/illustration-styles/<id>.json`) + Isometric v2

Load the chosen `<id>.json` only when actually generating artwork in that style.

| # | Style ID | Core Visual Mechanism | Line & Fill Grammar | Best Fit | Watch-Out (Adaptation) |
| --- | --- | --- | --- | --- | --- |
| `01` | `flat` | Outline-free cut-paper shapes; form shown via thin chalk/white fold strokes + sparse dark hairlines | No strokes on big fills; `1.2–1.4px` light fold strokes; `0.8–1.4px` hairlines; round caps; 6–7 confetti marks, no shadows/ground | Friendly SaaS empty states, onboarding, consumer apps | Remap lavender/sunshine seed tones to project tokens |
| `02` | `outlined-cartoon` | Flat fills inside warm near-black role-weighted ink lines; tapered sliver folds (not straight lines) | `2.5px` silhouettes, `2px` parts/hands, `1.5px` details, tapered slivers `1.1–2.4px`; round caps; no ground/shadows/gradients | Playful consumer apps, awards, celebratory empty states | Remap ink/accents; avoid on serious medical/finance tools |
| `03` | `bold-pop` | Thick uniform dark outline + solid stepped down-right extrusion block per shape + flat hatch/dot/grid texture | `3.0` outline (`2.34px` @0.78), inner `2.2–2.6`, hatch `1.25` on `5` grid; top-left light; scatter `#`, `//`, `+`, rings; no gradients | Dev tools, arcade/gaming, bold marketing banners | Substitute navy seed with project `ink/primary` or dark brand hue |
| `04` | `line-interior` | Uniform thin colored outline around surface-filled shapes in an airy room; accent color `<7%` of card | `1.4px` uniform outline, `1px` details, `0.9px` fingers; unfilled pale background decor lines; dashed floor baseline | Calm productivity, docs, remote work, editorial apps | Works naturally in Light/Dark by swapping white fill ↔ `bg/surface` |
| `05` | `flat-with-black` | Outline-free saturated mid-tones anchored by 20–40% solid dark masses + thin seam lines | No color-shape outlines (light shapes get ink edge); `0.75–1.6px` detail lines; `0.85–1px` light seams on dark; 2 stars + 2 pluses | Team messaging, workflow/DevOps explainers, modern SaaS | Dark masses map to `ink/primary` (invert cleanly in Dark mode) |
| `06` | `framed-panel` | Fixed inset color panel (`110,46 262×266`) with thin frame, outline clouds, dashed floor, 2 breakout elements + corner brackets | `1.35px` panel, `1.25px` body/props, `1.05–1.15px` hands/shoes, paired hatch slashes; no gradients/filters | Help/support, design systems, structured onboarding | Drop violet/peach seed unrequested (Lila Rule!); use project accent tint |
| `07` | `grainy-gouache` | Outline-free soft gradients speckled with edge-gathered stipple grain + soft pool beneath | No outlines; value steps + edge grain; `0.6–1.3px` detail lines (whiskers/veins); 7–8 margin leaves | Cozy wellness, pet/habit/reading apps *(never dense finance)* | **Hot pink `#FF81BE` seed is optional only** — re-ground to project palette; approximate grain via dot clusters or subtle texture |
| `08` | `ink-sketch` | Filled tapered brush polygons (`1–4.4px`) over fills slipped `2–3.6px` off-register; hatched shadows, living critters/objects (no people) | Brush polygons (not plain strokes); `1.0–1.15px` hatching at `-48°` to `-58°`, spacing `2–3.2px`; flecks/hairs | Artisan/cafe/garden apps, indie products, witty 404s | Keep path count reasonable for crisp `240px` mobile rendering |
| `09` | `vintage-emblem` | Chunky hero inside thick ink outline breaking a disc, cut free by thick bg keyline, sliced into dark splash band + condensed lockup | `3.6px` hero outline (`7.2` union underlay), `15px` bg keyline stroke (`7.5px` visible), carved ink wedges | Badges, milestones, retro/craft/release-note stamps | Replace cream/terracotta/teal seed with project palette; keep wordmark optional |
| `10` | `halftone-line` | **Two inks only** (ink + paper ground); open contour lines with 1–3 corner gaps; greys via stipple dot fields (`0.19`/`0.36` tone) | `2.0px` main (`1.6–1.7` secondary, `1.1–1.3` marks), round caps, open gaps, stipple pitch `2.58` (solid ink above `0.4`) | Editorial journalism, zines, literary/music apps, ultra-minimal states | Replace `#f4f1ea` paper seed with project `bg/canvas`; approximate wobble in path points rather than SVG filter |
| `11` | `one-line` | Single continuous wandering cubic contour draws the figure; 2–3 flat off-register shapes (`2–6px` shift) sit behind | `2.3px` continuous ink stroke (`1.8` glyphs, `1.9` stripes), round caps; minimal curl beneath feet, no ground plane | Creative portfolios, calm mental-health, ultra-light empty states | Replace beige/coral/periwinkle seed with `bg/canvas` + 1–2 project accents |
| `12` | `isometric-mono` | True isometric (`30°` plan, vertical `z`, zero vanishing points) diorama of 7–9 objects on 1 rounded bevelled slab; single-hue 5-step ramp | `0.9px` edge outlines, `0.35–0.55px` details; face shading by orientation (top lightest → left mid → right darkest) | Cloud/infra, architecture, fintech/dashboard onboarding, dev docs | Swap 5-step green seed to single project hue ramp; best at `>=280px` width |
| `13` | `teal-spot` | Single object (no people) in fixed oblique `-25° / 36°` projection, accent only on right-facing sides, hard unblurred down-right shadow + 2–4 floating extras | `1.2px` dark-hue outline (`1.0–1.1` UI, `0.8` details), hard flat shadow, 3 sparkles + ≤3 arc ticks, no gradients/blur | Hardware/tool feature cards, command palettes, backup/sync states | Remap teal ramp to project primary/accent ramp (58–90% card width) |
| `14` | `two-colour-brush` | **Two inks only** on ground: fat wobbly blob-ended filled marker ribbons (`±34%` width) + 1 flat accent plate slipped `2–10px` + squiggle camo on off-white | Filled ribbons (`5.7–6.8px` outlines, `3.3–4.9` hands/props, `2.2–3.1` details, `7.4–8.2` floor) | Playful indie tools, changelogs, coffee/maker products | **Drop neon mint `#4fd592` & cream `#f1ede3` unrequested**; substitute project ground + 1 accent |
| `15` | `isometric-v2` *(guide-only)* | **Instrument cutaway** explaining a real mechanism (`screenX ∝ x - y`, `screenY ∝ 0.5(x + y) - z`; deck circles become ellipses) | Back-to-front opaque painter order (feet → rear → deck → instrument → front) hiding rear lines; distinct top/left/right values; fine winding/scale/fastener marks | Engineering docs, physics/audio/hardware explainers, interactive `/design-prototype` demos | Show a readable **mid-travel** position statically; in `/design-prototype`, bind needle/control/readout to one normalized motion/value |

---

## 2. Universal Craft Rules (Preventing Broken Hands, Floating Props & Clip-Art)

1. **Originality & Single Focal Point:** Invent scenes grounded in the product's actual domain — never trace or reuse a reference layout/pose. One glance at `1×` (`480px` wide) must communicate the subject without needing a caption. Match the chosen style's density (sparse stays sparse; dense stays balanced with generous margins, nothing touching card edges).
2. **Hands & Handedness (Top Judge Failure):**
   - Construct in order: `sleeve cuff → tapered forearm → narrower wrist → palm → tapered uneven fingers (3–4 visible; middle longest, pinky shortest & lower) → thumb`. Hand length ≈ face height (chin to brow). Never mitten blobs or evenly spaced rake stripes.
   - Determine **Left/Right**, **Palm vs. Back visible**, and **finger direction** before drawing:
     | Hand | Visible Side | Thumb Side (fingers UP) | General Rule |
     | --- | --- | --- | --- |
     | Right | Back | Left | `90°` CCW from finger dir |
     | Right | Palm | Right | `90°` CW from finger dir |
     | Left | Back | Right | `90°` CW from finger dir |
     | Left | Palm | Left | `90°` CCW from finger dir |
   - Index finger always sits next to the thumb. On grips, fingers and thumb wrap opposite faces.
3. **Pose, Contact & Anatomy:**
   - Give weight: lean, bent knees, contrapposto, twisted torso (never bolt-upright symmetric clip art). Seated figures compress cushions with hips below knees.
   - Everything resting makes visible contact (feet on floor/shadow, cups on desks, objects on slabs); only intentional confetti/sparkles float, staying clear of the figure.
   - No tangents (contours merely kissing): overlap decisively or separate cleanly.
   - Every arm connects shoulder → elbow → forearm → hand. Legs taper hip → ankle; shins enter the shoe collar above the heel (`≤20°` off vertical for flat feet, or heel lifted / toe pointed). Heads have necks.
4. **5-Criterion Visual Check (8/10 Bar Before Shipping):**
   1. *Style fidelity* (palette role ratios, stroke hierarchy, decor vocabulary, density).
   2. *Character/object drawing* (proportions, face, hands/thumbs, feet, folds).
   3. *Pose & physicality* (weight, contact, zero accidental floating/clipping).
   4. *Composition* (clear focal point, balanced margins, zero corner slivers).
   5. *Clarity & craft* (reads at `1×` and `200–320px`, clean edges, consistent weights, `Light`+`Dark` `variable.bind` verified).
