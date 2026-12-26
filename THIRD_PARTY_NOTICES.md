# Third-Party Notices & Open-Source Attributions

`figcraft-studio` distills compact UI craft rules, anti-slop heuristics, and code-generation interaction engineering principles from the following free, open-source projects. Only concise, adapted guidelines were incorporated—no upstream repositories were bundled wholesale.

---

## 1. Taste Skill, Taste Skill Classics & Unlazy

- **Upstream Repositories:**
  - https://github.com/Leonxlnx/taste-skill (including `skills/taste-copywriting`)
  - https://github.com/Leonxlnx/taste-skill-classics
  - https://github.com/Leonxlnx/unlazy
- **Original Author:** Leonxlnx
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:**
  - 1-line Design Read before generation (`rules/design-standards.md`, `skills/design-explore/SKILL.md`, `skills/design-ui/SKILL.md`)
  - Business-Type Aesthetic Matching (calm flat surfaces and sharp typography for cafes, retail, hospitality, and everyday physical services; dark glassmorphism/neon restricted to software/dev-tools/gaming unless requested)
  - Anti-slop prohibitions (Lila Rule against default AI-purple glows, no generic 3-equal-card rows, Shape Consistency Lock)
  - Optional 1–10 steering dials (`DESIGN_VARIANCE`, `VISUAL_DENSITY`, `MOTION_INTENSITY`)
  - Plain-language, anti-buzzword interface copywriting rules (`taste-copywriting`: 2–4 word action+object CTAs, item-specific retry buttons, no AI-slop clichés)
  - Testable brief acceptance criteria verified during the 1-shot Visual Self-QA Gate (inspired by `unlazy`)
  - *Adaptation Note:* `figcraft-studio` adds an explicit **Font-Conflict Precedence Rule** ensuring company design-language specifications (`design-languages/*.md`), user-requested fonts, and cross-OS bundled OFL fallbacks (`Inter`, `Roboto`, `Noto Sans`) take strict precedence over Taste Skill's legacy `Inter` ban while preserving all layout, hierarchy, and anti-slop rules.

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

- **Upstream Repository:** https://github.com/emilkowalski/skills
- **Original Author:** Emil Kowalski
- **License:** MIT License
- **Adapted Concepts in `figcraft-studio`:**
  - **Phase 2 (`skills/figcraft-to-code/SKILL.md`, `references/code-polish-checklist.md`):** Animation Decision Framework (never animate 100+/day high-frequency keyboard actions), easing & spring physics discipline (`ease-out` < 300ms, interruptible springs, no `transition: all`), tactile component craft (`scale(0.97)` on `:active`, `scale(0.95) + opacity: 0`, trigger-anchored `transform-origin`), touch/a11y polish (`@media (hover: hover) and (pointer: fine)`, `tabular-nums`, `65ch` prose cap, `prefers-reduced-motion`), and mobile-native web & zero-CLS fixes (`mobile-native`, `gestures`, `fix-layout-shift`, `ui-cheatsheet.md`).
  - **Phase 1 Canvas Craft & Stress States (`skills/design-ui/SKILL.md`, `skills/design-states/SKILL.md`, `references/code-polish-checklist.md` §4):** Static visual micro-craft from `ui-cheatsheet.md` (eased multi-stop gradients, `-0.02em` large display tracking, absolute dates after 1 week, accurate pluralization) and worst-case adversarial stress-test fixtures from `break-ui`.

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
  - Four surface intent modes (`Operate`, `Persuade`, `Read`, `Experience`)
  - Compact anti-slop defect checks (no nested cards, no repetitive icon+heading+text card grids, no kicker/eyebrow clutter, no gradient text, no one-sided accent bars on rounded boxes, no emoji-as-icons)
  - Bounded verification passes, 5-dimension structured audit discipline, Cognitive Load & `P0–P3` severity bands (`critique-rubric.md`, `critique.md` -> `skills/design-audit/SKILL.md`)
  - Native iOS & Android "slop test" platform fidelity checks (`ios.md`, `android.md` -> `design-languages/apple-hig.md`, `design-languages/google-material-3.md`) and edge-case hardening (`harden.md` -> `skills/design-states/SKILL.md`)
  - Concise steering cues (`critique`, `audit`, `polish`, `bolder`, `quieter`, `distill`)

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
Compact distilled checklists, surface intent classifications, anti-slop
heuristics, and audit concepts from Impeccable were adapted and reformulated
for native FigCraft (storytold/figcraft) canvas and JSON-audit workflows inside
figcraft-studio.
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
