# akshaypatswal.github.io

My personal developer portfolio. Live at [https://beamish-tapioca-337909.netlify.app/#projects/](https://beamish-tapioca-337909.netlify.app/#projects)

Built from scratch as a single self-contained HTML file — no framework, no build step, no bundler, no `node_modules`. Clone it and double-click `index.html` and it runs.

## Why no framework

The site is one page of mostly static content with a handful of interactions. Reaching for React would have meant shipping a runtime and a build pipeline to solve problems this page doesn't have. Writing it in vanilla JS with hand-authored CSS kept the payload small and made every byte on the page something I chose deliberately. It was also a better exercise: no library abstracted away the parts worth understanding.

## What's in it

**Animated contour field (hero)** — the background isn't an image or a canned particle library. It's a scalar field sampled on a grid and rendered with a marching-squares isoline algorithm on `<canvas>`. Eleven contour levels are traced per frame by interpolating field crossings along each cell edge. A Gaussian well follows the pointer, so the isolines deform around the cursor. It's throttled to ~30fps, paused by an `IntersectionObserver` when scrolled out of view, and rendered as a single static frame when `prefers-reduced-motion` is set.

**Theming** — a CSS custom-property token system with a `[data-theme="light"]` override. Both themes were designed rather than auto-inverted, and both were checked against WCAG AA contrast ratios. Choice persists in `localStorage`, first visit falls back to `prefers-color-scheme`.

**Case study modal** — clicking a project opens an accessible dialog: `role="dialog"`, `aria-modal`, focus saved and restored, Tab trapped inside, Esc to close, background scroll locked. Content comes from a `CASES` data object so the copy can be edited without touching markup.

**Live GitHub data** — the coding-activity section fetches real numbers from the GitHub REST API on load. Nothing is hardcoded; if the request fails the stats render as `—` rather than showing stale or invented figures.

**Also** — scroll progress bar, active-section nav indicator, scroll-reveal via `IntersectionObserver`, project filtering by technology, copy-email button with toast, back-to-top, and a `mailto:` contact form with real client-side validation and `aria-invalid` wiring.

## Accessibility and performance

Semantic HTML, keyboard navigable end to end, visible focus states, `prefers-reduced-motion` respected throughout, AA contrast in both themes, ARIA used only where semantics don't already cover it. Fluid `clamp()`-based type and spacing scales mean the layout adapts continuously instead of jumping between breakpoints — tested from 320px up to 1440px.

## Tech

Vanilla HTML, CSS, and JavaScript. Fonts are Bricolage Grotesque, Instrument Sans, and JetBrains Mono via Google Fonts. Icons are inline SVG. Structured data via schema.org JSON-LD.

## Running locally

```
git clone https://github.com/Akshaypatswal/Akshaypatswal.github.io.git
cd Akshaypatswal.github.io
```

Then open `index.html` in a browser. There is nothing to install.

## Contact

- Email: kumarakshay39735@gmail.com
- LinkedIn: https://linkedin.com/in/akshay-patswal-ba88b6249
- LeetCode: https://leetcode.com/u/akshaykumar13

---

Designed and built by Akshay Kumar.
