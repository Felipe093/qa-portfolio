# BUG008 — [API] GET /products/:id with a non-existent id returns 200 instead of 404

**Environment:** Fake Store API (fakestoreapi.com), tested via curl and Postman, July 2026.
**Steps to reproduce:**
1. Send `GET https://fakestoreapi.com/products/99999` (an id outside the valid range of 1–20)

**Actual result:** HTTP `200 OK` with a completely empty response body.
**Expected result:** HTTP `404 Not Found` with an error message indicating the product doesn't exist.
**Severity:** Medium — a client following REST conventions (checking for `404`) will misread this as a successful, empty response rather than "not found," and may fail to handle the empty body safely (e.g. crash on `JSON.parse`).
**Priority:** Medium
**Evidence:** Reproduced via curl (`curl -s https://fakestoreapi.com/products/99999` returns empty output with `HTTP 200`) and via the Postman request "Get single product - non-existent id (BUG008)" in `../postman/FakeStoreAPI.postman_collection.json`.
