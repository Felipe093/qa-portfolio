# Lighthouse Audit — felipeherrera.app

**Site under test:** [felipeherrera.app](https://felipeherrera.app/) — my own live portfolio (production)
**Testing type:** Performance, Accessibility, Best Practices and SEO audit — automated, via Lighthouse CLI
**Tooling:** Lighthouse 13.4.0, headless Chrome, mobile form factor, simulated throttling (150ms RTT, 4x CPU slowdown — standard "mid-tier mobile on slow 4G" profile)
**Pages audited:** `index.html` (`home.report.json` / `.html`), `uxui.html` (`uxui.report.json` / `.html`)

## Why audit my own site

Most portfolio "performance testing" projects run Lighthouse against a random public site once and stop there. I audited my own production site instead, for two reasons: it's the one app where I can actually act on every finding, and it doubles as an honesty check — if I'm applying for QA roles, my own site should hold up to the same bar I'd apply to someone else's.

## Scores

| Page | Performance | Accessibility | Best Practices | SEO |
|---|---|---|---|---|
| `/` (home) | 89 | 87 | 100 | 100 |
| `/uxui.html` | 89 | 87 | 100 | 100 |

## Findings

### Accessibility

- **Color contrast (both pages).** Several text/background pairs fall short of the WCAG AA 4.5:1 ratio, e.g. `.hero-hint` on home (4.45:1), the pink `nav-card-desc` overlay (4.17:1), and `.helper-note` / footer links on both pages (3.77:1). All measured directly by Lighthouse's contrast checker, not eyeballed.
- **Missing `<main>` landmark (home only).** `index.html` has no element with the `main` role, so screen reader users have no way to skip straight to page content.
- **Heading order (`uxui.html`).** An `<h3 class="section-title">` appears without a preceding `<h2>` in the same subtree — heading levels should descend sequentially so screen reader users can navigate by heading level.
- **BUG010 — stale production `lang` attribute.** The live page serves `<html lang="es">` even though the English translation was already correct in the repo's source at audit time — a deployment gap, not a code bug. Full writeup: `../bug-reports/BUG010-production-lang-attribute-stale.md`.

### Performance

- **Render-blocking requests** (both pages) — an estimated 1.9–2.0s of savings available by deferring non-critical CSS/font loading.
- **Image delivery** — 107–171 KiB of estimated savings from serving better-sized/compressed images (mostly the case-study screenshots).
- **LCP discovery chain (home)** — the Largest Contentful Paint element isn't discoverable early in the HTML, adding latency before it can start loading.
- None of these tank the score (Performance sits at 89/100 on both pages audited) — they're optimization opportunities, not defects.

### Best Practices & SEO

Both pages score 100/100 — no findings.

## How to reproduce

```
npx lighthouse "https://felipeherrera.app/" \
  --output=json --output=html --output-path="./home" \
  --chrome-flags="--headless=new" \
  --only-categories=performance,accessibility,best-practices,seo
```

Full raw reports (JSON + interactive HTML) are in this folder: `home.report.json/html`, `uxui.report.json/html`.

## Recommendations (priority order)

1. **Push the pending `FELIPEWEB` commits to GitHub/Vercel** — fixes BUG010 for free along with everything else already done locally but not deployed.
2. Fix the 4 flagged color-contrast pairs (mostly a matter of darkening text or lightening backgrounds a few percent in `styles.css`).
3. Add a `<main>` landmark wrapping the page content in `index.html`.
4. Fix the heading order gap on `uxui.html`.
5. Defer render-blocking font/CSS requests and compress the heavier case-study screenshots — lower priority, since Performance is already at 89/100.
