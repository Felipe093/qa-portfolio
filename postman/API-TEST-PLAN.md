# API Test Plan — Fake Store API

**App under test:** [fakestoreapi.com](https://fakestoreapi.com/) — public sandbox REST API (products, categories, carts, users, auth), no real data or payments
**Testing type:** API testing (Postman), functional, black-box
**Collection:** `FakeStoreAPI.postman_collection.json` (import together with `FakeStoreAPI.postman_environment.json`)

## Scope — what's covered

- Auth: login with valid and invalid credentials, token capture
- Products: list all, get by id (valid/invalid), pagination (`limit`), sorting (`sort`), create (mock)
- Categories: list all, filter products by valid/invalid category
- Carts: list all, get by id, add product, delete
- Users: list all, get by id

## Out of scope

- Persistence of writes (`POST`/`PUT`/`DELETE`) — this sandbox echoes a plausible response but does not actually change server state, confirmed manually before writing the tests
- Performance / load
- Full CRUD on users (not needed for this round)
- The plaintext-password characteristic of `GET /users` — a known trait of this public sandbox, not a defect under test

## Design techniques applied

- **Equivalence partitioning:** valid vs. invalid login credentials; valid vs. invalid category
- **Boundary value analysis:** product id at the edge of the valid range (1–20) vs. outside it (99999)
- **Parameter interaction testing:** `sort` and `limit` combined on the same request (see BUG009)

## How to run

1. Import both JSON files into Postman (`Import` → select both files).
2. Select the **Fake Store API - QA** environment.
3. Run the collection with the Collection Runner, or open each request and hit Send.
4. All requests assert status code plus response schema/business rules via `pm.test`.

## Defects found during this round

- **BUG008** — `GET /products/:id` with a non-existent id returns `200` with an empty body instead of `404`. See `../bug-reports/BUG008-products-invalid-id-returns-200.md`.
- **BUG009** — `GET /products?sort=desc&limit=N` applies `limit` before `sort`, returning the bottom N ids in reverse instead of the top N. See `../bug-reports/BUG009-products-sort-limit-interaction.md`.

## Environment

Tested directly against the public API via curl and Postman, July 2026. No auth required for read endpoints; `POST /auth/login` returns a JWT used for reference (not required by other endpoints in this sandbox).
