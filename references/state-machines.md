# Component State Machines, Cue-Gated Stress Harness & Interface Precision

> **On-Demand Reference:** Load for `/design-states` (component state matrices + cue-gated `break` axes), `/design-prototype` (optional interactive state-switcher workbench), and `/design-audit` (`vN -> vN+1` removed-signals regression checks + micro-precision deltas).
> **Adapted for Native FigCraft** from `jakubkrehel/skills` (**MIT License**, non-overlapping additions only — zero web/JS/runtime scripts, zero duplication of `taste-craft.md`, `impeccable-craft.md`, `visual-microcraft.md`, or `copy-and-qa.md`).

---

## 1. Component State Matrix & Workbench (`state-machine`)

When a single component (e.g., *Audit Log Table*, *Billing Card*, *Upload Queue* — never an entire multi-widget settings page at once) has multiple product states, build an interactive state matrix instead of guessing edge cases on one happy-path screen.

1. **Scope one component** and state in 1 line: *what it shows, where it renders, and where its data comes from.*
2. **Enumerate ONLY reachable states** (never invent dead branches; never build a blind Cartesian cross-product — combine kinds *only* where real logic branches, such as `member-empty`):

| Kind | Typical States |
| --- | --- |
| **Data** | Loading, empty, 1 item, typical set, long/paginated set, partial (some resolved, some pending), stale refetching, error |
| **Account** | Plan tier, role/permission check, owner vs. member, member-no-access |
| **Connection / Feature** | Offline/reconnecting, feature flag off, trial active, limit reached, disabled/locked |

   - List kept states in product wording (`empty`, `enterprise`, `member-no-access`), grouped by what changes (`Data`, `Access`, `Connection`), and note in 1 line which kinds were dropped and why.
3. **Product-shaped fixtures & held pending states:** Supply realistic names, timestamps, amounts, and item counts — never 3 rows of `"Test item"`. **Hold Loading/Pending frames visibly still** (skeleton/spinner stays pending until clicked away; never imply auto-resolve).
4. **Deliberately-Out-of-System Grouped Switcher (Optional Workbench):**
   - Place the workbench on a dedicated `02 - State Matrix` page (or temporary frame beside the component), rendering the component at its **real production width**.
   - If adding a clickable switcher (wired with `proto.*` instant switches in `/design-prototype`, or a vertical nav rail beside the component), style it **deliberately outside the product design system**: one neutral dark surface (`#141414`-class), plain system UI font, **zero project accent/color variables** *(mark explicitly as non-production workbench chrome if excluded from `token.hardcoded-color` scope, and never place it inside production frames!)* so the switcher never blurs with the UI being judged.
   - Use a **grouped vertical list** (scales cleanly to 20–30 states; a horizontal tab row breaks past ~7 states). Delete the throwaway workbench in one step when done if requested.
5. **Re-check every state** after any visual fix — fixing `empty` or `error` frequently regresses `typical` or `long`.

---

## 2. Cue-Gated Stress Harness (`break` Delta Over `visual-microcraft.md` §6)

Pair this cue-selection discipline with the 77-row fixture catalog in [`references/visual-microcraft.md`](visual-microcraft.md) §6 so you stress **only what can actually vary**:

| Axis | Keep ONLY If Cue Matches | Additional Scenarios Beyond §6 | Primary Fix Owner |
| --- | --- | --- | --- |
| **Content length** | Renders text it does not author (user/CMS/API/i18n) — skip fixed code labels | Empty string, 1 word, typical, several sentences, 1 unbreakable 60-char token | Typography / Layout / Copy |
| **Content shape** | External users or locales | Emoji alone & inline, RTL, mixed LTR-in-RTL, tall diacritics, numeric alignment | Typography / Layout (RTL) |
| **Quantity** | Repeats over items (lists, tables, grids, tags, avatar stacks) | `0` items, `1` item, realistic count, **`10×` realistic count** (scroll/pagination/sticky) | Copy (`0`) / Layout |
| **Container** | **Always** (component does not choose its own parent width) | **`320px` narrow**, **squeezed by flex/grid sibling**, **very wide unbounded measure** | Layout |
| **State** | Component actually exposes the state | Loading, Error, Disabled | Accessibility / UI Polish |
| **Environment** | Project supports the mode | Dark mode, `200%` text zoom, Reduced motion *(verify mode toggles)* | Tokens / Accessibility |

- **Record kept & dropped axes** (1 line naming dropped axes + why).
- **Observe, never predict:** Flag only defects actually visible on canvas (*"Text escapes the card's right edge"* — never *"spacing feels tight"*).
- **Mark breaks on the canvas itself:** Put a concise 1-line note directly beneath any failing stress-frame label so the FigCraft page stands alone as a visual report. Report *broken scenarios first* (`Scenario | Observed | Owner`), and stop — do not silently redesign unasked.

---

## 3. Revision / Diff Removed-Signals Audit (`interface-review`)

When auditing a `vN -> vN+1` revision (alongside `/design-audit`), inspect **what was removed or changed**, not just the new frame in isolation:

| Removed / Weakened Signal | Category | What to Verify |
| --- | --- | --- |
| Color variable swapped for raw hex or lighter token | Tokens / Contrast | Re-run `token.hardcoded-color` (`failOn: "low"`) + `Light`/`Dark` contrast |
| Accessible label, non-color error cue, or icon-button name dropped | Accessibility | Confirm control still communicates state without color/hover alone |
| Focus indicator or keyboard/tap target shrunk (`<44pt`/`48dp`) | Accessibility | Restore visible cue / hit-area floor |
| `Motion` `Reduced` binding or reduced-motion path dropped | Accessibility / Motion | Re-bind `proto.interaction.bind` to `"Motion"` collection |
| RTL logical alignment/mirroring reverted to hardcoded left/right | Layout / RTL | Restore start/end mirroring (keep status bars & media playback pinned) |
| `tnum`, wrapping, truncation disclosure, or `line-height` removed | Typography | Confirm numeric columns and long-string rows stay stable |
| User-facing string deleted or shortened (error/empty/action detail) | Copy | Ensure users still know what happened and what to do next |

- **Equivalent-Replacement Whitelist (Do NOT False-Flag):** Raw literal replaced by same-value semantic token · physical left/right replaced by logical start/end · explicit redundant icon label replaced by visible adjacent text · `"Reduced"` duration adjusted from `120ms` crossfade to `0ms` instant cut · copy moved cleanly into translation key without losing meaning.

---

## 4. Non-Overlapping Precision Deltas

Cherry-picked numeric rules not already covered in `taste-craft.md`, `impeccable-craft.md`, `visual-microcraft.md`, or `copy-and-qa.md`:

- **Control clearance (`better-layout`):** Adjacent bordered/filled controls → **`12px`** gap · visible glyphs of **borderless** text/icon controls → **`24px`** gap · unrelated control groups → **`≥24px`** gap.
- **Peeking horizontal carousels (`better-layout`):** Never end a scrolling card row flush with the edge (looks finished). Size visible item width using `itemWidth = containerContentBox + padding - gap - peek` so the next card clearly peeks in.
- **Optical alignment & image edges (`better-ui`):**
  - Icon + text buttons: start the **icon side `2px` tighter** (e.g., `ps: 16`, `pe: 14`), then inspect visually.
  - Play triangles: shift **`+2px` toward the apex** (physical — never mirror playback triangles in RTL).
  - Photos/content images: crisp inner `1px` edge outline (`black/10%` in Light, `white/10%` in Dark) using inside stroke so box geometry never shifts.
- **Icon stroke-to-text weight (`better-ui`):** Rendered pixel stroke matches adjacent text weight: Regular (`400`, `14–16px`) → **`1.5px`**, Medium/Semibold (`500–600`) → **`2px`**, Bold (`700`) / standalone → **`2.5px`**. Beware scaling: a `24px` icon with `2px` stroke shrunk to `16px` paints **`1.33px`** — compensate stroke or pick matching `16px` grid assets. Size inline icons at **`1em–1.25em`**, outline = default / fill = active.
- **Token role hygiene (`better-colors`):** Define **`separator` separately from `border`** even when both share the same hex today (separators divide content; borders enclose controls — they diverge first during restyles). Never overload `primary` for both text and brand color (keep `ink/primary` vs `accent/*` distinct).
- **Destructive & parallel status copy (`better-writing`):**
  - Reversible frequent action → Toast: `"Project archived"` + **`Undo`**.
  - Irreversible single item → `"Delete 'Q3 report'?"` naming affected children (`"and its 4 comments"`), buttons `Delete report` / `Cancel`.
  - Irreversible bulk → `"Delete 12 files?"` + `"You can't undo this."`
  - Account/workspace delete → `"Type '<name>' to confirm"` (primary CTA disabled until match).
  - Parallel status pairs (drop *"successfully"*): `"Saving changes…"` → `"Changes saved"` · Failed: *what didn't happen + next step* · Partial: `"9 of 12 files uploaded. Retry 3 failed files"`.
- **Paragraph bidi & `ch` measure (`better-typography`):** Paragraphs of **`≥3 lines`** align to their **own script direction** (an English paragraph inside an RTL UI stays LTR start-aligned). Because `1ch` equals `"0"` width (wider than average glyphs), `60–75` characters lands around **`45ch–60ch`** (~`420–570px` at `16px`). *(Conflict note: upstream's em-dash aside recommendation is **rejected** here — `copy-and-qa.md` §3 forbids em-dash proliferation in UI copy.)*
