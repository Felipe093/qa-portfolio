# TC007 — Checkout with required fields empty

**Precondition:** At least 1 product is in the cart.
**Steps:**
1. Go to "Cart" → "Place Order"
2. Leave all modal fields empty (Name, Country, City, Credit Card, Month, Year)
3. Click "Purchase"

**Expected result:** The system should not process the purchase without minimum data (at least Name and Credit Card), and should show some validation.
**Actual result:** The system showed the alert "Please fill out Name and Creditcard." and blocked the purchase. Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/purchase_blank_spaces.webp`. Note: this only confirms validation of Name/Credit Card — it wasn't isolated whether empty Country/City/Month/Year also block.
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (Boundary Value Analysis):** edge case of the checkout form — the "minimum" possible input value, complements the TC006 happy path.
