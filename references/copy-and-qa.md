# Copy Craft, Critique Rubric, Hardening & Honest Acceptance Gates (FigCraft Edition)

> **On-Demand Reference:** Load for `/design-ui` (copy + acceptance criteria), `/design-explore` (voice differentiation), `/design-audit` (Nielsen `/40`, cognitive load, personas, 5-dim `/20` audit, copy tells), and `/design-states` (5 empty states, onboarding, i18n/Arabic/Persian/Turkish hardening). Skip on unrelated chats and minor pixel nudges.
> **Distilled & Adapted for FigCraft Workflows** from `Leonxlnx/taste-skill` (`taste-copywriting`, `copy-tells`, `copy-voice`, `copy-moves`, `copy-registers`), `pbakaus/impeccable` (`critique`, `critique-rubric`, `audit`, `audit.native`, `harden`, `onboard`), and `Leonxlnx/unlazy` (`gates`, `method`). All JS/CSS/HTML/Node/hook/orchestration scripts stripped.

---

## 1. Plain-Language Interface Copy Rules (`taste-copywriting`)

- **3–5 second hero:** Name the subject + 1 hard fact the picture cannot show (number, place, price, date). Max 1 paragraph. Cut slogans and setup questions. Keep approved wording.
- **Move detail:** Put prices w/ terms where people choose; measurements in the demonstration; labels directly beside controls in tools.
- **Buttons & menus:** `2–4` words (`5` max): **verb + object** (*Book a room, Order a cake, Send invoice, Download PDF*). Approved verbs: *book, buy, order, pre-order, reserve, try, start, get, download, compare, see, watch, read, find, join, subscribe, sign up, contact, configure, add, send, email, request*. **Banned vague CTAs:** *"Learn more"*, *"Read more"*, *"Discover"*, *"Explore"*, *"More"*, *"Click here"*. Identical wording for primary action across nav/hero/phone bar/close (`≤2` copies visible per screen); max `10` distinct action labels/page.
- **Forms, errors & confirmations:** Labels state what goes in (*"Arrival"*, *"Guests"*). Errors say what changed + **smallest fix** naming field & expected input (*"Mondays we are closed: choose a day from Tuesday to Sunday"*). Retry buttons **name affected items**. Say explicitly when cause/result is unknown — never assume success. Confirmation mirrors button's words + what happens next. Disclose email-opening submits (*"Email the order"*). Newsletter once only (footer), email field only, never modal.
- **Numbers & integrity:** Main finding first; explain diverging counts vs rates; check denominators; round once from raw counts. Never invent outcomes, timings, urgency (*"only 3 left"*), countdowns, reviews, ratings, testimonials, customer counts, awards, certifications, press quotes, result figures (*"3x faster"*), people, house numbers, postcodes, or real-format phone numbers.
- **Headline craft:** `2–7` words (warn `>7`, fail `>11`), max `2` lines. **Never a drawer label** (*"Our rooms"*, *"The menu"*). Practical sections may lead w/ a fact (*"Open from 18:00, Tuesday to Saturday"*).
- **Plain German/local notes:** Localize dates/times/prices; stick consistently to *du* or *Sie*; infinitives on buttons.

---

## 2. Voice Card, 12 Registers & 14 Hero Forms (`copy-voice`, `copy-registers`, `copy-moves`)

### Fact Sheet & 5-Required-Line Voice Card
Before drafting copy, extract what the brief actually supplies (*What it is · For whom/not for whom · Alternative today · True difference · Customer words · Numbers + source · People · Odd true details · Limit · Enemy · Offer*). Leave proof empty when unsupplied — never invent `[NEED]` or `"Price on request"` on canvas.

Required Voice Card lines (internal notes, never on canvas):
- **Register** (from 1–12 below — **never #0 default** unless explicitly asked; avoid previous session's register)
- **Hero form** (from 1–14 below)
- **Admission** (1 real limit from the brief)
- **Enemy** (a habit or category — never the reader)
- **Customer words** (or brief's own phrases)
- *Nine-other-trades test:* if the voice fits 9 unrelated businesses, push it closer to this client.

### 12 Copy Registers *(choose 1; borrow 1 move from a 2nd)*
| # | Register | Best Fit | Fails When |
| --- | --- | --- | --- |
| **0** | *Model default (warm, wry, modest, literary)* | **AVOID unless explicitly requested** | Every AI site sounds identical |
| **1** | **Facts only** (declaratives, dates, counts) | B2B infra, clubs, consultants, finance | Weak facts → empty CV |
| **2** | **Technical & dry, with proof** | Dev tools, APIs, infrastructure, AI | Spec dump w/ no pain named |
| **3** | **Founder's letter** (1st person, stance vs habit) | Opinionated products, small software | Fake stance / no argument |
| **4** | **Self-aware & playful** | Drinks, snacks, playful apps, small studios | Serious purchases (money/health) |
| **5** | **Literary & formal** (exact botanicals/materials) | Skincare, fragrance, design objects | Ornate vagueness |
| **6** | **Proper nouns & restraint** (never says *"luxury"*) | Luxury hotels, heritage, architecture | No real place/history |
| **7** | **Sensory facts, 2nd person present** | Cafes, food, bars, fitness, spas | Bleeds into prices/booking |
| **8** | **Historical scene** (dated moment, real street) | Restaurants, family firms, heritage | Generic *"rooted in tradition"* |
| **9** | **Plain-spoken activist** (measurable mission) | Mission brands, nonprofits, impact | Abstract pillars |
| **10** | **Refusal & narrowness** (what you won't do) | Makers, specialists, single-product | Invented fake refusal |
| **11** | **Product as hero** (almost no *"we"*) | Hardware, appliances, focused apps | Wordplay w/o spec under it |
| **12** | **Hurried & conversational** (asides in brackets) | Small studios, freelancers, DTC founders | Chummy jokes replacing info |

### 14 Hero Forms
1. Greeting/self-intro *(cafe, studio)* · 2. Reader's state *(software, clinic, hotel)* · 3. Measurable mission *(shop, mission)* · 4. Product news, plain *(hardware, shop, game)* · 5. Question to reader *(cafe, studio)* · 6. Imperative/mantra *(bakery, hotel, maker, game)* · 7. Category + unexpected true promise *(software, dev, hardware, studio)* · 8. Striking customer *(software)* · 9. Category & scope *(dev, clinic)* · 10. Enemy statement *(dev, software, studio, mission)* · 11. Outcome w/o pain *(software, dev)* · 12. Place & year *(venue, clinic)* · 13. Twisted idiom + spec under it *(cafe, maker, hardware, game)* · 14. Narrow checkable superlative *(venue, clinic, hardware)*.

*(Lead line carries plain category, 15–30 words software/service; ≤80 chars place w/ category+street+hours. Close says something **new** — never repeats the section/button above it. Footer = facts/legal/street/hours only, zero sign-off puns.)*

### Device Budget (per page)
- Two-fragment heading (`"X. Y."`): **1** · Number-pair heading (`"Four X, one Y"`): **0–1** · Negation run (`"No X. No Y."`): **1** (checkable refusals only) · Contrast frames (`"not X but Y"`, *"rather than"*, *"instead of"*, *"without the"* combined): **2 max** · Dry paragraph closer: **2** (never consecutive) · Name pun/metaphor: **1** (never H1) · Footer sign-off: **0** · Virtue words about self: **0** · Strip of figures: **brief facts only** · Testimonials: **brief only** (none is fine) · Response-time / `"Since [year]"`: **1 each** from brief.

---

## 3. First- & Second-Generation Copy Tells (`copy-tells`)

- **Ban words (1 = tell, unless literal to trade/client name):** *delve, tapestry, testament to, realm, embark, beacon, multifaceted, paradigm, myriad, plethora, meticulous, intricate, interplay, garner, boasts, elevate, unlock, unleash, empower, harness, supercharge, turbocharge, seamless, effortless, cutting-edge, revolutionary, transformative, holistic, next-level, next-generation, world-class, best-in-class, game-changer, game-changing, state-of-the-art, bespoke, synergy, leverage, reimagine, powerful, robust, nestled, unparalleled, unrivalled*.
- **Capped words:** *innovative, streamlined, curated, high-quality, hassle-free, unforgettable*.
- **Stock lines:** *"In today's fast-paced world"*, *"Unlock the power of"*, *"The future of X is here"*, *"Say goodbye to"*, *"Whether you're A or B"*, *"Join thousands of"*, *"Trusted by teams worldwide"*, *"Ready to transform"*, *"Look no further"*, *"one-stop shop"*, *"X made simple"*, *"at your fingertips"*, *"in just a few clicks"*, *"It's not just X, it's Y"*, *"Not only X but also Y"*, *"Here's the thing"*, *"Let that sink in"*, *"X, reimagined"*, *"from startups to enterprises"*.
- **Residue & withheld facts:** *"Certainly!"*, `"[Company Name]"`, Lorem Ipsum, `{{tokens}}`, markdown `**`/`##` on screen, `"[NEED]"`, `"© 2024"` stale year, `"Price on request"`, `"address comes with confirmation"`.
- **Shapes & punctuation:** `-ing` riders (*", ensuring a smooth start"*), instant Q&A (*"The result?..."*), *"serves as / stands as / plays a key role"*, **em-dashes (`—`) everywhere**, exclamation marks in body, emoji bullets, typed arrows after every link, dead metaphors (*landscape, ecosystem, journey, space, hub, world of, where X meets Y, in the heart of, unique experience*).
- **2nd-gen tells:** House voice (warm/wry/modest for every client) · Invented specifics (`"6:12 a.m., Room 9"`, `"Batch No. 047"`, `"38% fewer"`) · Stat strip of 3–4 figures · Virtue words about self (*honest, calm, quiet, actually, genuinely, truly, simply, thoughtful, carefully, intentional, steady, dependable*) · Dry closer · Origin template (*"In [year], [two names] found [old shop]..."*) · 3 polished invented quotes · **Default cast:** *Priya, Okafor, Marcus, Dana, Aisha, Lena M., Tomas, Nora, Maya, Mara/Theo, Isla, Ines, Jess, Sarah J., Elara* / *Fieldnote, Kestrel, Halcyon, Brightloop, Acme, Northwind, Lumen, Nimbus, Apex, Zenith, Vertex* / *Maine harbour, Portland OR, Copenhagen, Rotterdam, Lisbon* · Eyebrow/kicker labels above headings · Process talk (*"This section shows"*, *"Below you'll find"*) · Close repeating the ask.
- **Over-correction check:** Removing em-dashes → don't breed comma splices; removing *"not X but Y"* → don't multiply *"rather than"*; removing hype → don't breed *"quietly/honest/steady"* — use a **fact** instead of any adjective.
- **Rival-name swap test + read aloud:** Put a rival's name in H1/lead/headings — anything still true says nothing about this client; read aloud as the owner at the counter.

---

## 4. Critique Rubric, Cognitive Load & Technical Audit (`impeccable`)

### Two-Pass Critique & Severity Bands (`critique`, `critique-rubric`)
Complete holistic design/specificity judgment **before** inspecting automated checks so deterministic rules never anchor taste judgment. Report: *Design Specificity Verdict*, overall impression, `2–3` strengths, `3–5` Priority Issues (concrete fix, never *"consider exploring"*), Persona Red Flags, unbundled findings (`ID | P | H | Where | What | Fix`), emotional-journey check (peak-end rule), and next-point actions (`F3, F7 → 3`) for every heuristic `<4`.

- **Severity:** **P0 Blocking** (prevents task completion) · **P1 Major** (WCAG AA / platform violation or support-ticket friction) · **P2 Minor** (workaround exists) · **P3 Polish** (keep few).
- **Nielsen 10 Heuristics (`0–4` each = `/40`; mark inapplicable `n/a` & normalize by `%`):** (1) Visibility of System Status · (2) Match System & Real World · (3) User Control & Freedom · (4) Consistency & Standards · (5) Error Prevention · (6) Recognition Rather Than Recall · (7) Flexibility & Efficiency · (8) Aesthetic & Minimalist Design · (9) Error Diagnosis & Recovery · (10) Help & Documentation.
  - Bands: `36–40` (90%+) Excellent · `28–35` (70%+) Good · `20–27` (50%+) Acceptable · `12–19` (30%+) Poor · `0–11` (<30%) Critical.

### Cognitive Load (Cowan `≤4` Working-Memory Rule)
- Types: *Intrinsic* (manage w/ progressive steps), *Extraneous* (eliminate), *Germane* (support mastery).
- **8-item checklist** (`0–1` fail = low, `2–3` = moderate, `4+` = critical): Single focus · Chunking (`≤4`/group) · Grouping · Visual hierarchy · One thing at a time · Minimal choices (`≤4` options at decision point; `≤5` top-level nav items; `1` primary + `1–2` secondary buttons) · Working memory (nothing carried from prior screen) · Progressive disclosure.
- **8 violations:** Wall of Options · Memory Bridge · Hidden Nav · Jargon Barrier · Visual Noise Floor · Inconsistent Pattern · Multi-Task Demand · Context Switch.

### 5 Evaluation Personas *(pick 2–3 relevant)*
- **Alex (Impatient Power User):** shortcuts, batch/bulk, `<60s` task; hates forced onboarding/slow flows.
- **Jordan (Confused First-Timer):** literal labels, visible help, confirmation; hates icon-only nav & jargon.
- **Sam (Accessibility-Dependent):** keyboard/screen reader, no hover, `4.5:1`, `200%` zoom, non-color cues.
- **Riley (Stress Tester):** `0`/`1,000` items, long/emoji/RTL strings, mid-flow back, raw errors.
- **Casey (Distracted Mobile User):** thumb-zone bottom half, interruptions, minimal typing, `≥44×44pt`.

### 5-Dimension Technical Audit (`0–4` each = `/20`)
- **Bands:** `18–20` Excellent · `14–17` Good · `10–13` Acceptable · `6–9` Poor · `0–5` Critical.
- **Web dimensions:** Accessibility · Asset/Visual Hygiene · Theming & Tokens · Layout & Responsiveness · Craft & Copy.
- **Native dimensions (`audit.native`):** (1) Accessibility (VoiceOver/TalkBack, scaling, `44pt`/`48dp`, contrast), (2) Performance/list hygiene, (3) Appearance & Theming (semantic tokens, dark mode, Dynamic Color, off-platform materials), (4) **Platform Conformance (CRITICAL — slop test, insets, nav, icons, gestures)**, (5) Adaptivity (tablet size classes, landscape, IME, multitasking, foldables).

---

## 5. Hardening & Onboarding / Empty States (`harden`, `onboard`)

### i18n, Script & Error Hardening
- **Text expansion:** Reserve **`30–40%`** room for translations (German compounds, French expansion); never fixed-width text buttons.
- **Arabic-script specifics (Arabic, Persian, Urdu, Pashto, Kurdish):**
  - Preserve **Zero-Width Non-Joiner (`U+200C`)** in Persian/Kurdish compound words — never normalize away.
  - Preserve **Yeh/Kaf variants** (`ی U+06CC` / `ک U+06A9` Persian vs `ي U+064A` / `ك U+0643` Arabic) in storage; treat equivalent in search/validation.
  - Support locale-aware digits (Eastern Arabic-Indic `٠-٩` / Persian `۰-۹`) and calendar systems (Hijri / Solar Hijri Jalali).
- **Turkish / Azerbaijani casing:** `i` → `İ`, `I` → `ı` in UI display text (never identifiers/keys/URLs).
- **Error matrix:** Handle `400` (field validation), `401` (sign in), `403` (permission explanation), `404` (not found + way back), `429` (rate limit/wait), `500` (generic + support), offline/slow/timeout (retry naming item + preserve input). Prevent double-submit; handle read-only/permission states; never leak raw technical errors.

### Onboarding & 5 Empty-State Types
- **Onboarding:** Get to *aha moment* fast; show w/ real data (not separate tutorial mode); **optional / skippable**; `1–3` core concepts; tours `3–7` steps max + replayable; never repeat dismissed tooltips.
- **Empty states:**
  1. *First use* — carries all 5 parts: (a) what will appear here, (b) why it matters, (c) clear CTA + template option, (d) clean icon/illustration, (e) contextual help link.
  2. *User cleared* — light touch, easy recreate.
  3. *No results* — suggest different query + clear filters.
  4. *No permissions* — explain why + how to request access.
  5. *Error* — explain what happened + retry naming affected items.

---

## 6. Honest Acceptance Gates & 4-Pass Discipline (`unlazy`)

### Four Passes (in order)
1. **Pass 1 — Implement** complete deliverable to contract (zero placeholders/deferred remainders).
2. **Pass 2 — Expert reread** against original request, amendments, and craft standards.
3. **Pass 3 — Defect hunt** actively trying to break outcomes, edge cases, states, and stale references.
4. **Pass 4 — Low-cost polish** tightening rough visual/copy/structural edges until an extra pass finds nothing.

### Gate Authoring & Honesty Rules
- **Unique explicit IDs (`G1`, `G2`, …)** — one observable outcome per gate, zero-gate ledgers invalid, zero template placeholders left behind. Place screen-local checks on the screen and cross-screen checks (token parity, flow consistency) once at integrated/flow level.
- **Author gates that can actually fail:** Point directly at the artifact measured · Require all sub-checks to pass · Test a **negative control** on absence checks ("zero hardcoded hex") so wrong scope can't masquerade as clean · Measure brief target numbers independently (never copy target as proof) · Give consequential manual visual gates explicit review evidence.
- **Stale evidence = unmet:** Missing, `pending`, vague prose, or evidence captured before edits to the artifact or shared tokens/components is **unmet** until re-verified.
- **Anti-silent-abandonment:** Never delete or quietly skip an impossible requirement. Keep the gate visible with `ABANDON: <ID> <non-empty reason and handoff>` and surface it prominently — **never** declare "all met" while any gate is unmet, deferred, or abandoned.
- **Red-flag titles to rewrite:** Activity instead of outcome (*"check typography"* → *"all headings use type tokens and pass AA contrast"*), unmeasured numbers, pass tokens that appear in error output, always-pass phrasing.
