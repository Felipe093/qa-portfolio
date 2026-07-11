# BUG003 — [Checkout] Credit Card, Month and Year accept non-numeric text

**✅ CONFIRMED (2026-07-10) by Felipe on demoblaze.com.**

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Add 1 product to the cart
2. "Cart" → "Place Order"
3. Type text into "Credit card" ("asdasda"), "Month" ("adasda") and "Year" ("asdasd")
4. Click "Purchase"

**Actual result:** The system accepts the text without validating format in all three fields and processes the purchase anyway, showing the confirmation modal with "Card Number: asdasd" (order Id 7883723 generated with non-numeric data in fields that should be numeric).
**Expected result:** "Credit card" should accept only digits, "Month" only 1-12, "Year" only valid years; the system should reject non-numeric values before processing the order.
**Severity:** Medium — there's no real transaction (payment mock), but it's a data validation failure in a critical business flow.
**Priority:** Medium
**Evidence:** `FELIPEWEB/assets/qa_assets/demoblaze/error_letters_in_credit_card.webp`
