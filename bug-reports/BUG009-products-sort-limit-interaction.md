# BUG009 — [API] GET /products applies `limit` before `sort`, breaking `sort=desc&limit=N`

**Environment:** Fake Store API (fakestoreapi.com), tested via curl and Postman, July 2026.
**Steps to reproduce:**
1. Send `GET https://fakestoreapi.com/products?sort=desc` alone → confirm it correctly returns ids in descending order (20, 19, 18, 17, 16, 15, ...)
2. Send `GET https://fakestoreapi.com/products?sort=desc&limit=5` → compare

**Actual result:** Step 2 returns ids `[5, 4, 3, 2, 1]` — the first 5 items of the *ascending* list, then reversed. `limit` is applied before `sort`, so the "top 5 descending" the caller asked for never happens.
**Expected result:** Step 2 should return ids `[20, 19, 18, 17, 16]` — the actual top 5 products in descending order, consistent with what `sort=desc` alone returns.
**Severity:** Medium — each parameter works correctly in isolation, but the combination silently returns the wrong slice of data with no error, which is easy to miss without an isolated test per parameter and one for the combination.
**Priority:** Medium
**Evidence:** Reproduced via curl (three calls: `sort=desc` alone, `sort=desc&limit=5`, and `sort=desc&limit=3`, all showing the same pattern) and via the Postman request "Get products sorted+limited (BUG009)" in `../postman/FakeStoreAPI.postman_collection.json`.
