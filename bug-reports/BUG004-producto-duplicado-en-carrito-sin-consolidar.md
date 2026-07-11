# BUG004 — [Cart] Adding the same product twice creates duplicate rows instead of adding quantity

**✅ CONFIRMED (2026-07-10) by Felipe on demoblaze.com.**

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Open a product's detail page (e.g. "Iphone 6 32gb")
2. Click "Add to cart"
3. Go back to the same product and click "Add to cart" again
4. Go to "Cart"

**Actual result:** Confirmed — the cart shows "Iphone 6 32gb" in two separate rows ($790 each) and "Sony vaio i5" also in two separate rows ($790 each), instead of a single row with quantity 2. The total does add up correctly (4040), only the presentation doesn't consolidate.
**Expected result:** Open to discussion whether the correct behavior is to consolidate into one row with a quantity, or if 2 separate rows is acceptable for this type of store — documented as a real observation, doesn't block the purchase.
**Severity:** Low — it's a UX/presentation issue, not broken functionality (the total is correct).
**Priority:** Low
**Evidence:** `FELIPEWEB/assets/qa_assets/demoblaze/add_many_products.webp`
