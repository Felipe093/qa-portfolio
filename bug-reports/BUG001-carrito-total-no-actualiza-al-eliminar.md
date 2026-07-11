# BUG001 — [Cart] Total doesn't update when removing a product

**❌ NOT REPRODUCED (2026-07-10)** — while executing TC005, the product was correctly removed from the cart table (no reload needed). No issue was observed with the total when doing so.

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Add 2 products to the cart
2. Go to "Cart" — verify the total is the sum of both
3. Click "Delete" on one of the products
4. Observe the total WITHOUT manually reloading the page

**Actual result:** Not reproduced — the product is removed correctly and no issue with the total was observed.
**Expected result:** The total should update immediately to reflect only the remaining products.
**Severity:** N/A — not reproduced
**Priority:** N/A
