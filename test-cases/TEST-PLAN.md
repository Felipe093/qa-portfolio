# Test Plan — DemoBlaze

**App under test:** [demoblaze.com](https://www.demoblaze.com/) — demo online store (Selenium/QA practice site, no real data or payments)
**Testing type:** Manual, functional, black-box

## Scope — what's covered

- Login (valid credentials, invalid, empty fields)
- Catalog: product navigation and browsing
- Cart: add, remove, verify total
- Checkout: full purchase flow (happy path)

## Out of scope

- Real payments (the app doesn't process real payments, it's a mock)
- Performance / load
- Cross-browser compatibility (tested only in Chrome this round)
- Accessibility (separate audit, not covered this round)

## Design techniques applied

- **Equivalence Partitioning:** valid vs. invalid credentials as groups, without repeating redundant variants within the same group
- **Boundary Value Analysis:** number of products in cart (0, 1, several)
- **State Transition:** empty cart → with product → checkout → confirmation

## Environment

Chrome (latest stable version), Windows 11, no blocking extensions active.
