# BUG007 — [Checkout] The system allows completing a purchase with an empty cart (Total: 0 USD)

**✅ CONFIRMED (2026-07-10) by Felipe on demoblaze.com.**

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Without adding any product to the cart, reach the "Place Order" modal (or empty the cart before doing Place Order)
2. Fill the form with any data
3. Click "Purchase"

**Actual result:** The system processes the order anyway and shows the "Thank you for your purchase!" confirmation modal with a real order ID generated, but "Amount: 0 USD" — there's no validation that the cart has at least one product before allowing checkout.
**Expected result:** The system should block access to "Place Order" (or the "Purchase" button) when the cart is empty, or at least not generate a valid order ID with a $0 amount.
**Severity:** High — this is a core business logic failure: it allows "purchasing" without buying anything, which in a real system would generate phantom orders.
**Priority:** High
**Evidence:** `FELIPEWEB/assets/qa_assets/demoblaze/error_purchase_with_0_articles_in_cart.webp`
