# Samsung One UI (7 / 8) — Native Platform Anatomy

Load this preset **only** when the user explicitly requests Samsung One UI / Galaxy mobile or tablet styling.  
**Official Reference:** `developer.samsung.com/one-ui` (Viewing & Interaction Areas, Squircle Geometry, Now Bar, Accessibility Scaling).

---

## 1. Native Chrome & Hardware Framing

- **Galaxy Phone (`360 x 800` or `412 x 915`):**
  - **Top Status Bar (`32–36dp` safe area):** Left-aligned clock (realistic non-`9:41` time), centered circular **punch-hole camera cutout**, right-aligned One UI signal bars, Wi-Fi, and rounded pill battery icon (with optional percentage inside).
  - **Signature Two-Zone Ergonomic Split:**
    - **Viewing Area (Upper ~35–40%):** Generous, uncluttered header (`220–280px` expanded, `>= 24dp` top/side breathing room) showing large readable title and glanceable status — **no interactive primary controls trapped at the top corners**.
    - **Interaction Area (Lower ~60–65%):** Reachable one-handed thumb zone containing action bar transitions (search, add, overflow), `26px`-rounded grouped cards, toggles, and primary bottom CTAs.
  - **Now Bar (Lock Screen / AOD / Live Status Pill):** Optional pill-shaped live activity bar (`9999px` radius) anchored near the bottom of Lock/AOD screens or integrated beside the status cutout for real-time media, timers, scores, or navigation.
  - **Bottom Navigation & System Gesture Bar:** Floating pill bottom bar (`9999px` radius suspended `16px` above safe area) or compact `56–64px` bottom bar, plus Android thin centered gesture bar (`24dp` safe area).
- **Galaxy Tablet / Fold Unfolded (`840 x 1180+`):** Dual-pane master/detail layout (`320–360px` left rail/list + fluid `26px`-rounded right detail surface).
- **Grid & Hit Targets:** `8px` structural grid (`4px` micro), `16–20px` outer card margins, minimum `48 x 48px` touch targets.

---

## 2. Signature Materials, Surfaces & Depth

- **Soft High-Contrast Grouped Blocks (Minimal Shadows):** One UI separates hierarchy primarily via crisp luminance contrast between the outer canvas and large rounded section containers — keeping drop shadows very subtle or absent on resting cards, reserving soft blur/translucency for floating navigation pills, Quick Settings panels, and bottom popups.
- **Semantic Tokens (`00 - Design System`, Light + AMOLED Dark):**
  - **Light:** `bgCanvas = #F6F6F8` (soft cool off-white), `bgCard = #FFFFFF` (`26px` rounded blocks), `bgElevated = #FFFFFF`, `textPrimary = #010102`, `textSecondary = #636366`, `dividerHairline = rgba(0,0,0,0.08)` (inset inside cards only), `accentPrimary = #0381FE`.
  - **Dark (AMOLED True Black):** `bgCanvas = #000000`, `bgCard = #17171A`, `bgElevated = #252529`, `textPrimary = #FAFAFA`, `textSecondary = #9C9CA3`, `dividerHairline = rgba(255,255,255,0.10)`, `accentPrimary = #3E91FF`.
  - Semantics: `accentSoft`, `semanticSuccess`, `semanticWarning`, `semanticError`.

---

## 3. Typography Weights, Scale & Cross-OS Fallbacks

- **Font Family:** `SamsungOne` / `One UI Sans` when installed; metric-compatible bundled OFL fallback **`Roboto`** or **`Noto Sans`** on systems without Samsung fonts. **Font-Conflict Precedence:** `SamsungOne` / `Roboto` / `Noto Sans` always override generic font bans.
- **Spatial One UI Type Ramp (Must scale cleanly up to 200% accessibility text):**
  - `Viewing Header Title`: `32–36 / 40–44` Regular or Light (centered or generously inset in upper viewing area)
  - `Collapsed App Bar Title`: `20 / 26` Semibold
  - `Section Subheader`: `13 / 18` Semibold (muted, `16–20px` left inset above rounded blocks)
  - `List Item Primary`: `17 / 22` Regular/Medium | `List Item Secondary`: `13 / 18` Regular
  - `Body Copy`: `15 / 22` Regular | `Button / Tab`: `14–15 / 20` Semibold | `Caption / Badge`: `12 / 16` Medium.

---

## 4. Iconography, Shapes & Component Idioms

- **One UI Iconography:** Friendly rounded-cap `2px` line icons paired with One UI **squircle** app-icon and widget badges (continuous superellipse curvature — neither sharp squares nor plain uniform circles).
- **Generous Soft Rounding:** `Grouped Section Card`: **`26px`** | `Bottom Dialog / Sheet`: **`26–28px`** (anchored near bottom thumb zone!) | `Primary CTA / Search / Chips / Switches`: **`9999px`** full pill | `Thumbnails / Compact Tiles`: `14–18px`.
- **Native Controls:**
  - **Grouped Blocks:** Full-width `26px`-radius `bgCard` containers separated by `12–16px` vertical gaps over `bgCanvas`, with `16px`-inset hairlines between rows.
  - **Bottom-Anchored Dialogs:** Positioned in the lower third of the viewport (`26–28px` radius) with side-by-side pill or text-divider `Cancel` | `Confirm` buttons.
  - **Pill Switches:** `46 x 26px` rounded pill track with clean vertical separator when placed on a dual-action list row.
  - **Slider & Progress Bars:** Thick rounded pill tracks (`6–8px`) with crisp circular thumb and tinted active fill.

---

## 5. Anti-Patterns / Never Mix Checklist

- **NEVER** use iOS `9:41`, Dynamic Island cutouts, iOS `10pt` inset grouped lists, or Apple Liquid Glass navigation bars on a Samsung One UI screen.
- **NEVER** crowd primary buttons, tabs, or dialogs into the top 30% of the viewport (violates One UI's Viewing vs. Interaction thumb-reach rule).
- **NEVER** use sharp `0px` or small `4–8px` corners on main section cards (One UI section containers require unmistakable `26px` rounding / squircle softness).
- **NEVER** skip AMOLED `#000000` outer canvas + `#17171A` elevated cards in One UI Dark Mode or rely on heavy drop shadows between stacked cards.
- **NEVER** center confirmation dialogs awkwardly in the upper half of tall Galaxy screens when bottom-anchored thumb-reachable placement belongs.
