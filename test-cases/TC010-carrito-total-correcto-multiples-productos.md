# TC010 — Correct cart total with multiple products

**Precondition:** None.
**Steps:**
1. Add 2-3 different products to the cart (with known prices, e.g. from the catalog)
2. Go to "Cart"
3. Manually add up the individual prices shown in the table
4. Compare against the total shown at the bottom of the table

**Expected result:** The total shown must be exactly the sum of the individual prices of each product in the cart.
**Actual result:** With 6 products in the cart (230+790+650+790+790+790), the total shown was 4040 — correct sum. Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/add_many_products.webp`. Note: this same screenshot is the evidence for [[BUG004]] (the 2 repeated products appear as separate rows, not consolidated).
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (Boundary Value Analysis):** case with "several" products (2-3), complements TC004 which covers the single-product case — covers the "cart with multiple items" equivalence group, where sum errors are more likely to appear.
