# BUG006 — [Checkout] Name, Country and City accept numeric values

**✅ CONFIRMED (2026-07-10) by Felipe on demoblaze.com.**

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Add 1 product to the cart
2. "Cart" → "Place Order"
3. Type only numbers into "Name" (e.g. "4545456")
4. Click "Purchase"

**Actual result:** The system accepts numbers in the "Name" field (and there's no visible restriction on "Country"/"City" either) and processes the purchase with no error, generating an order with a name that isn't a real name.
**Expected result:** "Name", "Country" and "City" should reject purely numeric values or at least warn that the format is invalid.
**Severity:** Low/Medium — doesn't break the purchase, but allows inconsistent order data (same root pattern as [[BUG003]]: no checkout form field validates data type).
**Priority:** Medium
**Evidence:** `FELIPEWEB/assets/qa_assets/demoblaze/error_letters_in_credit_card.webp` (same screenshot shows "Name: 4545456")
