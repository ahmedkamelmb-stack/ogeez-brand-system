# Assets

The binary asset folder. Ship logos, fonts, textures here.

## Currently expected

| Path | Asset | Status |
|---|---|---|
| `logo/ogeez-wordmark.svg` | Primary Latin wordmark | **Pending — drop in by hand** |
| `logo/ogeez-wordmark-ar.svg` | Arabic lockup أوچييز ستوديوز | **Pending — drop in by hand** |
| `logo/ogeez-mark.svg` | Standalone mouth mark (the discipline mark) | Available — at `../06-components/parametric-mouth.svg` (parametric source) |
| `fonts/ModernEra-Black.woff2` | Modern Era Black | License pending |
| `fonts/ModernEra-Bold.woff2` | Modern Era Bold | License pending |
| `fonts/ModernEra-Regular.woff2` | Modern Era Regular | License pending |
| `fonts/ModernEra-Mono.woff2` | Modern Era Mono | License pending |
| `fonts/NeueFrutigerArabic-Bold.woff2` | Neue Frutiger Arabic Bold | License pending |
| `fonts/NeueFrutigerArabic-Regular.woff2` | Neue Frutiger Arabic Regular | License pending |
| `fonts/IBMPlexSansArabic-Bold.woff2` | IBM Plex Sans Arabic Bold | SIL OFL — can ship today |
| `fonts/IBMPlexSansArabic-Regular.woff2` | IBM Plex Sans Arabic Regular | SIL OFL — can ship today |
| `textures/grain-fine.png` | Fine film grain | Optional — opt-in only |
| `textures/grain-coarse.png` | Coarse grain | Optional — opt-in only |
| `textures/paper-fiber.png` | Paper fiber texture | Optional — for `oncamera-heritage` only |

## To add real wordmark SVGs

1. Locate the master logo file (likely with the OGeez team / brand kit).
2. Export at 1× and 2× SVG.
3. Drop into `logo/`.
4. Update `01-tokens/tokens.css` if needed (the variable `--logo-mark` already references `assets/logo/`).
5. Commit + push.

## To add fonts

1. Settle Modern Era + Neue Frutiger Arabic licensing.
2. Export `.woff2` (web) and `.otf` (print).
3. Drop into `fonts/`.
4. Add `@font-face` declarations to `01-tokens/tokens.css`.
5. Commit + push.

Until fonts are added, the renderer drops to system-ui (the **honest** fallback per `02-typography/fallback-waterfall.md`). **Do NOT substitute Geist or Inter.**
