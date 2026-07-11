# BUG002 — [Checkout] "Purchase" accepts the form without required fields filled

**❌ NOT REPRODUCED (2026-07-10) — original hypothesis discarded, see related finding.**

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Add 1 product to the cart
2. "Cart" → "Place Order"
3. Leave all fields empty (Name, Country, City, Credit Card, Month, Year)
4. Click "Purchase"

**Actual result:** The system DOES validate — it shows an alert "Please fill out Name and Creditcard." and blocks the purchase. It wasn't tested in isolation whether empty Country/City/Month/Year (with Name and Credit Card filled) also block, or if only those two fields are checked.
**Expected result:** The system should block the purchase and require at least Name and Credit Card before processing. (met)
**Severity:** N/A — not reproduced
**Priority:** N/A
**Evidence:** `FELIPEWEB/assets/qa_assets/demoblaze/purchase_blank_spaces.webp`

**Note:** the real, more severe finding of this round wasn't "empty fields" but "empty cart" — see [[BUG007]] (`BUG007-checkout-permite-compra-carrito-vacio.md`).
