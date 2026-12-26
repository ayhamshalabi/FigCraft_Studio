# Third-Party Notices & Open-Source Attributions

`figcraft-studio` adapts FigCraft-applicable UI art-direction, composition, typography, color, critique, stress-testing, copywriting, and completion-gate playbooks from the following free, open-source projects inside on-demand `references/` guides (with web/CSS/React/runtime/orchestration boilerplate stripped). No upstream repositories were bundled wholesale.

---

## 1. Taste Skill, Taste Skill Classics & Unlazy

- **Upstream Repositories:**
  - https://github.com/Leonxlnx/taste-skill (including `skills/taste-copywriting`)
  - https://github.com/Leonxlnx/taste-skill-classics
  - https://github.com/Leonxlnx/unlazy
- **Original Author:** Leonxlnx
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:**
  - Full FigCraft-adapted playbooks integrated into on-demand [`references/taste-craft.md`](references/taste-craft.md) (from `taste-skill` v2.6 + `taste-skill-classics`: 5 visual-direction archetype playbooks — Brutalist, Minimalist, Soft/Tactile, Stitch, Editorial/Bento 2.0 — steering dials, layout rhythm/grids, heroes, cards/panels/UI fragments, OKLCH calibration, palette rotation, typography, icons/diagrams/data pictures, photography, drawn objects/scenes/mascots, redesign protocol, pre-ship audit) and [`references/copy-and-qa.md`](references/copy-and-qa.md) (§1–§3 `taste-copywriting`, Voice Card, 12 copy registers, 14 hero forms, 1st/2nd-gen copy tells; §6 `unlazy` 4-pass quality discipline, contract-first scope, honest acceptance gates & anti-silent-abandonment).
  - *Font Rule Update:* Follows upstream `taste-skill` / `impeccable` typography discipline strictly — **never default to `Inter`** (`Inter Tight`, `Inter Display` included); use `Inter` solely when explicitly requested or strictly as a missing-OS-font fallback (`SF Pro`, `Segoe UI Variable`, `SamsungOne`).

### Full MIT License Notice

```text
MIT License

Copyright (c) 2026 Leonxlnx

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 2. Emil Design Engineering (`emilkowalski/skills`)

- **Upstream Repository:** https://github.com/emilkowalski/skills (commit `82d613b20ae1ef6e8c1951232d8f8edabf784f95`)
- **Original Author:** Emil Kowalski
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:**
  - **Phase 2 (`skills/figcraft-to-code/SKILL.md`, `references/code-polish-checklist.md`):** Animation Decision Framework (never animate 100+/day high-frequency keyboard actions), easing & spring physics discipline (`ease-out` < 300ms, interruptible springs, no `transition: all`), tactile component craft (`scale(0.97)` on `:active`, `scale(0.95) + opacity: 0`, trigger-anchored `transform-origin`), `interrupt-ui` interruption safety (no `isAnimating` click guards, `pointer-events: none` on closing overlays, cancel stale timers), touch/a11y polish (`@media (hover: hover) and (pointer: fine)`, `tabular-nums`, `65ch` prose cap, `prefers-reduced-motion`), and mobile-native web & zero-CLS fixes (`mobile-native`, `gestures`, `fix-layout-shift`, `ui-cheatsheet.md`).
  - **Phase 1 Motion & Prototype Craft ([`references/motion-recipes.md`](references/motion-recipes.md) §5, `/design-prototype`):** Distilled non-runtime principles from `animate/`, `choreograph/`, `review-animations/`, `improve-animations/`, `find-animation-opportunities/`, `interrupt-ui/`, `animation-vocabulary/`, and `prototype/` — 4-Question Animation Gate, no `easeIn`/`scale(0)` entrances, Lead/Support/Decoration/Static casting, one-entrance-per-container, non-uniform staggers, shared timing family, RTL `push` mirroring, and shared motion vocabulary. All Swift, Expo, Sonner, React, and Framer Motion runtime code remain excluded.
  - **Phase 1 Static Visual Craft, Research, Taste-Capture & Stress-Testing ([`references/visual-microcraft.md`](references/visual-microcraft.md), `/design-ui`, `/design-states`, `/design-explore`):** 7 static micro-craft fixes (`ui-cheatsheet.md`), static Apple surface/material/type/foundations/wayfinding (`apple-design`), evidence-based research & handoff discipline (`ui-research`), user taste-capture rules (`learn-taste`), and the full 19-signature / 77-row adversarial fixture catalog (`break-ui`).

### Full MIT License Notice

```text
MIT License

Copyright (c) 2026 Emil Kowalski

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 3. Impeccable (`pbakaus/impeccable`)

- **Upstream Repository:** https://github.com/pbakaus/impeccable
- **Website:** https://impeccable.style
- **Original Author:** Paul Bakaus
- **License:** Apache License 2.0 (https://www.apache.org/licenses/LICENSE-2.0)
- **Adapted Concepts in `figcraft-studio`:**
  - Full FigCraft-adapted playbooks from `impeccable` `4.13.21` integrated into on-demand [`references/impeccable-craft.md`](references/impeccable-craft.md) (4 authority cases, discovery cadence, 7-part Shape Brief, 5-step visual-world derivation, 6-block Direction Contract, 4 AI-default cluster warnings, training-data font defaults, craft floor, 3-option composition exploration & comp-to-region spatial contract, `Operate`/`Persuade`/`Experience`/`Read` mode rules, `typeset`/`colorize`/`layout` disciplines, 6 steering playbooks `bolder`/`quieter`/`distill`/`delight`/`clarify`/`polish`, native iOS/Android & cross-device adaptation) and [`references/copy-and-qa.md`](references/copy-and-qa.md) (§4 two-pass critique rubric, Nielsen `/40`, Cowan `≤4` cognitive load, 5 personas, 5-dim `/20` web/native audit; §5 i18n/Arabic/Persian/Kurdish/Turkish hardening, 5 empty-state types, onboarding).
  - *Upstream Nested Attribution:* `impeccable`'s `ios.md` and `android.md` platform guides derive from **[ehmo/platform-design-skills](https://github.com/ehmo/platform-design-skills)** (**MIT License**, Author: ehmo).

### Apache License 2.0 Attribution & NOTICE

```text
Impeccable
Copyright Paul Bakaus (https://github.com/pbakaus/impeccable / https://impeccable.style)

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

Modification Notice:
Full FigCraft-applicable art-direction, visual-world, steering-playbook,
mode, critique, audit, hardening, onboarding, and native platform adaptation
guides from Impeccable (v4.13.21) were adapted and reformulated for native
FigCraft (storytold/figcraft) canvas and JSON-audit workflows inside
figcraft-studio; browser/CSS/React/CLI/live-mode instructions were removed.
```

---

## 4. UI Skills (`ibelick/ui-skills` & `ibelick/skills`)

- **Upstream Repositories:**
  - https://github.com/ibelick/ui-skills
  - https://github.com/ibelick/skills
- **Website:** https://www.ui-skills.com/
- **Original Author:** Julien Thibeaut (Ibelick)
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:**
  - Evidence-first, identity-preserving audit posture (`improve-ui` -> `skills/design-audit/SKILL.md`)
  - Phase 2 accessibility, baseline UI, and compositor/scroll motion-performance checklists (`baseline-ui`, `fixing-accessibility`, `fixing-motion-performance` -> `references/code-polish-checklist.md`)

### Full MIT License Notice

```text
MIT License

Copyright (c) 2026 Julien Thibeaut

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 5. Vercel Labs Web Interface Guidelines & MIT-Licensed UI Skills

- **Upstream Repositories (MIT-Licensed Portions Only):**
  - https://github.com/vercel-labs/web-interface-guidelines (MIT License)
  - https://github.com/vercel-labs/agent-skills — specifically `skills/composition-patterns` (`license: MIT`) and `skills/react-view-transitions` (`license: MIT`)
- **Original Author:** Vercel Labs
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio` (Strictly Isolated to Phase 2 `references/code-polish-checklist.md`):**
  - Production web interface guidelines (`color-scheme`, `theme-color`, URL navigation state, form `autocomplete`, `touch-action`, `Intl.*` locale formatting, explicit image dimensions, typographic punctuation)
  - Compound-component composition discipline when mapping FigCraft `componentSet` variants to React components (`composition-patterns`)
  - Native `<ViewTransition>` / `document.startViewTransition` continuity guidance (`react-view-transitions`)

### Full MIT License Notice

```text
MIT License

Copyright (c) 2025 Vercel Labs

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## Bundled Offline Icon Packs (`assets/icons/`)

`figcraft-studio` bundles the following **4 free, permissively licensed (MIT / ISC)** SVG icon packs offline inside `assets/icons/packs/*.tar.gz` (with full verbatim upstream license files under `assets/icons/licenses/` and pinned provenance metadata in `assets/icons/manifest.json`). **Wensity Icons** (non-MIT; prohibits redistribution) and **Hugeicons Pro** (commercial seat-based license; prohibits redistribution) are **explicitly excluded**.

---

## 6. Phosphor Icons (`@phosphor-icons/core@2.1.1`)

- **Website / Repository:** https://phosphoricons.com · https://github.com/phosphor-icons/core
- **License:** MIT License
- **Bundled Asset:** `assets/icons/packs/phosphor.tar.gz` (1,512 icons × 6 weights = 9,072 SVGs)
- **Full License File:** [`assets/icons/licenses/PHOSPHOR_LICENSE`](assets/icons/licenses/PHOSPHOR_LICENSE)

```text
MIT License

Copyright (c) 2023 Phosphor Icons

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 7. Tabler Icons (`@tabler/icons@3.62.0`)

- **Website / Repository:** https://tabler.io/icons · https://github.com/tabler/tabler-icons
- **License:** MIT License
- **Bundled Asset:** `assets/icons/packs/tabler.tar.gz` (5,750 unique icons / 7,129 SVGs across `outline` and `filled`; empty `0 0 24 24` spacer paths stripped for clean vector import)
- **Full License File:** [`assets/icons/licenses/TABLER_LICENSE`](assets/icons/licenses/TABLER_LICENSE)

```text
MIT License

Copyright (c) 2020-2026 Paweł Kuna

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 8. Lucide (`lucide-static@1.96.0`)

- **Website / Repository:** https://lucide.dev · https://github.com/lucide-icons/lucide
- **License:** ISC License (plus MIT License for Feather-derived icons listed verbatim in [`assets/icons/licenses/LUCIDE_LICENSE`](assets/icons/licenses/LUCIDE_LICENSE))
- **Bundled Asset:** `assets/icons/packs/lucide.tar.gz` (2,537 `outline` SVGs; webfonts/sprites/JS modules stripped)
- **Full License File (incl. full Feather icon list):** [`assets/icons/licenses/LUCIDE_LICENSE`](assets/icons/licenses/LUCIDE_LICENSE)

```text
ISC License

Copyright (c) 2026 Lucide Icons and Contributors

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

MIT License (Feather-derived subset listed verbatim in assets/icons/licenses/LUCIDE_LICENSE)

Copyright (c) 2013-present Cole Bemis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 9. Hugeicons Free (`@hugeicons/core-free-icons@4.5.1`)

- **Website / Repository:** https://hugeicons.com · https://github.com/hugeicons/hugeicons
- **License:** MIT License (**Free Stroke Rounded tier ONLY** — paid `@hugeicons-pro/*` packs are strictly excluded)
- **Bundled Asset:** `assets/icons/packs/hugeicons-free.tar.gz` (6,038 unique `stroke-rounded` SVGs compiled from the MIT ESM tuple definitions)
- **Full License File:** [`assets/icons/licenses/HUGEICONS_FREE_LICENSE`](assets/icons/licenses/HUGEICONS_FREE_LICENSE)

```text
MIT License

Copyright (c) 2025 Hugeicons

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## Bundled Offline Design Data (`assets/design-data/`)

## 10. UI UX Pro Max (`nextlevelbuilder/ui-ux-pro-max-skill`)

- **Upstream Repository:** https://github.com/nextlevelbuilder/ui-ux-pro-max-skill (`6ee57c6a2942d0ab868b02229f5a20c306e9f9a`)
- **Original Author:** Next Level Builder
- **License:** MIT License
- **Bundled Data in `figcraft-studio`:** 10 lean CSV reference datasets (`assets/design-data/*.csv`, ~523 KB uncompressed, checksum-verified in [`assets/design-data/manifest.json`](assets/design-data/manifest.json)): `styles.csv` (89), `colors.csv` (194), `typography.csv` (74), `products.csv` (194), `ui-reasoning.csv` (194), `charts.csv` (25), `landing.csv` (34), `ux-guidelines.csv` (141), `app-interface.csv` (32), and `motion.csv` (20), queried offline via zero-dependency `scripts/get-style.ps1` / `scripts/get-style.sh`. Heavy/redundant upstream assets (`google-fonts.csv`, `google-font-licenses.json`, `phosphor-icons-upstream.json`, `icons.csv`, `stacks/*.csv`, `react-performance.csv`, upstream metadata JSONs, and Python scripts/tests) are excluded.
- **Full License File:** [`assets/design-data/LICENSE`](assets/design-data/LICENSE)

```text
MIT License

Copyright (c) 2024 Next Level Builder

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 11. MengTo Illustration Style Specs (`MengTo/Skills`)

- **Upstream Repository:** https://github.com/MengTo/Skills (`agent-skills/illustration/`, commit `e822e1e038c94172ed35ecf986c81249795bb7a8`)
- **Original Author:** Meng To
- **License:** MIT License
- **Bundled / Adapted Assets in `figcraft-studio`:** 14 sanitized `style.json` specs (`assets/illustration-styles/*.json`, checksum-verified in [`assets/illustration-styles/manifest.json`](assets/illustration-styles/manifest.json), with `seedPaletteOnly: true` so upstream palettes are treated as role/value-ratio references only) plus FigCraft-adapted on-demand guide [`references/illustration-styles.md`](references/illustration-styles.md) (including `illustration-isometric-v2` and universal SVG craft/handedness/pose/contact rules distilled from `craft.md`). Excluded: all PNG/WebP example renders (~11.6 MB), HTML demos, example `.svg` files, Node runtime scripts, and all non-illustration skill categories (`3d/`, `game-*`, `procedural-film/`, `video-editing/`, `web-design/`, `codex/`, `workflow/`, `ui/`).
- **Full License File:** [`assets/illustration-styles/LICENSE`](assets/illustration-styles/LICENSE)

```text
MIT License

Copyright (c) 2026 Meng To

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 12. Jakub Krehel Skills — Non-Overlapping Additions (`jakubkrehel/skills`)

- **Upstream Repository:** https://github.com/jakubkrehel/skills (commit `fbe6ed9e134a8179a079e416c3111af30b0c13f5`)
- **Original Author:** Jakub Krehel
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:** Strictly non-overlapping additions distilled into on-demand [`references/state-machines.md`](references/state-machines.md) (`state-machine/` reachable-state matrix & out-of-system grouped switcher, `break/` cue-gated axis filter & on-canvas break notes, `interface-review/removed-signals.md` diff-regression checklist + equivalent-replacement whitelist, and unique precision deltas from `better-layout`, `better-ui`, `better-colors`, `better-writing`, and `better-typography`). Excluded: `upskill/`, `afk/`, `viewport-audit/` JS browser scripts (`measure.js`, `sweep.mjs`, `browsers.md`), `better-motion/` (reserved/covered by Stage 5 & `motion-recipes.md`), and all overlapping rules already covered by `taste-craft.md`, `impeccable-craft.md`, `visual-microcraft.md`, and `copy-and-qa.md`.

```text
MIT License

Copyright (c) 2026 Jakub Krehel

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 13. Platform Design Skills (`ehmo/platform-design-skills`)

- **Upstream Repository:** https://github.com/ehmo/platform-design-skills (commit `571fd52e2d9705253a73b8f919a424ff95ad5bbe`)
- **Original Author:** ehmo / Platform Design Skills contributors
- **License:** MIT License
- **Adapted Guides in `figcraft-studio`:** 6 concise on-demand native/web specs under [`references/platform-specs/`](references/platform-specs/web-wcag.md) (`ipados.md`, `macos.md`, `watchos.md`, `visionos.md`, `tvos.md`, `web-wcag.md`) plus surgical gap additions in `design-languages/apple-hig.md` (non-gesture alternatives, permission rationale, `≤3` skippable onboarding) and `design-languages/google-material-3.md` (Top App Bar action cap, Snackbar placement, Dialog button order). Excluded: `Apple_HIG.pdf` (`2.4 MB`), duplicate `AGENTS.md`/`CLAUDE.md`, and web/Swift runtime code examples. *(Note: Section 3 also records `impeccable`'s nested reuse of `ios`/`android` guidance from this repository.)*

```text
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
