# Golmez specs

Product and design specification for **Golmez** (*gol mez*, round table), a game for 2 to 8 people who talk through a problem, rate every idea and make one plan together. An AI judge arrives only at the end. Theme: *One Table, One Day*: the sky changes from sunrise to a starry night as a sitting goes on.

| File | What it is |
| --- | --- |
| `main.pdf` | The full specification: rules, diagrams, sitemaps, endpoints, data, and every screen |
| `screens-book.pdf` | The same screens, one figure per landscape page, for showing people |
| `logos.pdf` | The eight logo ideas. Number 1, Sunrise Table, was chosen |

It replaces the debate game in `../bolbaan-specs`, which lives on here as Sprint Debate.

## Build

Windows: `./build.ps1`   Linux or macOS: `./build.sh`

Needs pdfLaTeX (TeX Live 2023 or newer, or MiKTeX) with: XCharter, FiraSans, inconsolata, nunito, alfaslabone, fontawesome5, tfrupee, tcolorbox, needspace. The build draws each file in `screens/` into `fig/`, then builds both books.

## Folders

| Path | Holds |
| --- | --- |
| `tokens.tex` | Every colour, with one block for each of the six skies |
| `pics.py` | Brings the app's small pictures into `screens/pics` |
| `terrace.py` | Draws the 3D terrace for the screens with the app's own camera (writes `screens/terrace.tex`) |
| `contrast.py` | Checks that words are readable on every sky |
| `logos.tex`, `logos.py` | Logo options and the script that draws them. Marks 1 to 7 are also in `fig/` as SVG |
| `pano.py`, `art.py` | Draw the whole-day pictures and the other illustrations |
| `brand.tex` | The logo |
| `preamble.tex` | Page style, boxes and figure commands. The name is the macro `\bb` |
| `screens/kit.tex` | The game kit: six skies, table, chits, chai, people, owl, buttons, phone, big screen and web frames |
| `screens/p-*.tex` | Phone screens, three to a file |
| `screens/s-*.tex`, `d-*.tex`, `x-*.tex` | Big screen, web, illustrations and part openers |
| `chapters/` | The text and diagrams |
| `fig/` | Built figures, ready to drop into slides |

Appendix B lists which file holds which screen. Names, scores, sales and prices in the pictures are invented samples.
