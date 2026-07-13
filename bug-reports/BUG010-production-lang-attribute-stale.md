# BUG010 — [index.html] Production `lang` attribute is stale (`es` live vs. `en` in source)

**Environment:** Lighthouse audit (headless Chrome, mobile, simulated throttling) against the live production site `https://felipeherrera.app/`, July 2026.
**Steps to reproduce:**
1. Run a Lighthouse audit against `https://felipeherrera.app/` (or simply View Source on the live page).
2. Compare the `<html lang="...">` attribute against the local repository source at `FELIPEWEB/index.html`.

**Actual result:** The live page serves `<html lang="es">`. The Lighthouse accessibility audit flags this indirectly (screen readers will announce the English content with Spanish pronunciation rules).
**Expected result:** `<html lang="en">` — the local source already has the correct value.
**Root cause:** Not a code bug — it's a deployment gap. The site was translated to English on 2026-07-10, but `FELIPEWEB` hasn't been pushed to GitHub/Vercel since that date, so production is still serving the pre-translation build.
**Severity:** Medium — affects every screen reader user on every page, and is a visible correctness issue (`lang` mismatched with actual content language) that a recruiter's automated accessibility check would catch.
**Priority:** Medium — trivial fix (a deploy), but should happen before the site is used in job applications.
**Evidence:** `lighthouse/home.report.json` — `finalUrl` shows the audited page has `<html lang="es">` while `FELIPEWEB/index.html` in the repo (same commit tree at audit time) has `<html lang="en">`.
