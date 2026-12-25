# Golmez spec index

Copied from `P:\Latex\hackathons\golmez-specs` on 2026-12-25. That folder is the original: edit there, then copy again.
Search the `.tex` files for text; open the PDFs to see a design. `screens-book.pdf` has every screen, one figure per page.

| Working on | Read |
| --- | --- |
| Build scope, order, what to cut, demo script | `chapters/50-plan.tex` |
| Phases, times, state machine | `chapters/04-sitting.tex`, `09-kinds.tex` (recipe YAML) |
| Seats, speaking line, late join, leaving | `chapters/05-people.tex` |
| Chits, pouring, warmth, points | `chapters/06-chits.tex` |
| Plan editor, leases, limits, sealing | `chapters/07-making.tex` |
| Owl marks, weights, judging pipeline, Tota | `chapters/08-owl.tex` |
| Owl and Tota prompts, feature-by-feature build prompts | `chapters/a5-prompts.tex` |
| Topics: rules, stop list / the 100 topics | `chapters/10-topics.tex` / `a3-topics.tex` |
| Routes and sitemaps | `chapters/11-sitemap.tex` |
| Sequence diagrams | `chapters/12-flows.tex` |
| Code layout | `chapters/13-arch.tex` |
| Event list, clock sync, reconnecting | `chapters/14-realtime.tex` |
| Gnani speech to text | `chapters/15-voice.tex` |
| Database tables and how long rows are kept | `chapters/16-data.tex` |
| Endpoint methods, access rules, error codes | `chapters/17-endpoints.tex` |
| Safety, privacy, security | `chapters/18-safety.tex` |
| Colours (exact hex, one block per sky) | `tokens.tex`; check with `contrast.py` |
| Type, motion, sound, sky rules | `chapters/21-brand.tex` |
| Widgets, accessibility, wording | `chapters/22-components.tex` |
| Phone screens (behaviour) | `chapters/40-start.tex`, `41-sitting.tex`, `42-around.tex` |
| Big screen / web | `chapters/45-stage.tex` / `46-web.tex` |
| Which file holds which screen, and its tier | `chapters/a2-screens.tex` |
| Exact layout and copy of a screen | `screens/p-*` phone, `s-*` big screen, `d-*` web; shapes in `screens/kit.tex` |
| Drawn pictures instead of icons, tiles, who speaks | `chapters/22-components.tex`; `pics.py` |
| The 3D terrace: gestures, who answers what | `chapters/40-start.tex` (Home); figures drawn by `terrace.py` |
| Rules: everything answers, no accidental scrolling | `chapters/22-components.tex` |
| Your place, shop, presents, bigger evenings | `chapters/42-around.tex`, `19-money.tex`; why: `payments/golmez-payments.pdf` |
| Friends on the same Wi-Fi | `chapters/40-start.tex`, `17-endpoints.tex` (`nearby`) |
| Logo | `logo/`, `brand.tex` |

Tiers: `\mvp` = hackathon build, `\phtwo` = phase two, `\future` = later.

## Where the spec disagrees with itself

- **Seal count.** The rule is ceil(2n/3), so 2 of 3 and 4 of 6. The recipe's `need: 0.667` gives 3 of 3 and 5 of 6 if used directly. Use integers: `(2 * n + 2) ~/ 3`.
- **Owl time.** The pace table says 20 s, the recipe says `judge: 30`. 20 s is the goal; 30 s is when the owl falls asleep.
- **Turn length** is only written out for Full (45 s). The cost table implies Quick 20 s and Deep 90 s. Demo is not given.
- **Riverpod** is required by the build prompts but is not yet in `golmez_flutter/pubspec.yaml`.
