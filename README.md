# QA Portfolio — Felipe Herrera

UX/UI Designer transitioning into Manual QA, with a background in web auditing (Herbalife) and an active QA Testing BootCamp. This repo documents real manual testing on public applications while I complete the bootcamp and work toward automation.

Site: [felipeherrera.app](https://felipeherrera.app) · CV and contact on the site.

## Contents

- `test-cases/` — 10 test cases in a standard format on [DemoBlaze](https://www.demoblaze.com/) (login, catalog, cart, checkout)
- `bug-reports/` — bugs documented with reproduction steps, severity and priority (UI on DemoBlaze, API on Fake Store API)
- `postman/` — API test suite on [Fake Store API](https://fakestoreapi.com/): Postman collection + environment covering auth, products, categories, carts and users, with automated `pm.test` assertions. Found and documented 2 real defects (BUG008, BUG009)
- `sql/` — data validation queries over a seeded e-commerce database (duplicates, referential integrity, mismatched totals, aggregation, JOINs). 5 data issues found and documented in `sql/RESULTS.md`
- `lighthouse/` — Performance/Accessibility/SEO audit of my own live site (felipeherrera.app) via Lighthouse CLI. Found a real deployment gap (BUG010) plus accessibility and performance findings, documented in `lighthouse/README.md`
- `automation/` — Playwright + Python framework (coming soon, Phase 5 of the roadmap)

## Testing stack used

Manual testing (black-box: equivalence partitioning, boundary value analysis), bug documentation with severity/priority, Postman for API testing (collections, environments, automated assertions, parameter interaction testing), SQL for data validation, Lighthouse for performance/accessibility/SEO auditing. In active development: Python, Playwright.
