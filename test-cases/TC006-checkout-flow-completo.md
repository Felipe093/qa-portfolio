# TC006 — Full checkout flow (happy path)

**Precondition:** At least 1 product is in the cart.
**Steps:**
1. Go to "Cart"
2. Click "Place Order"
3. Fill out the modal form: Name, Country, City, Credit Card, Month, Year
4. Click "Purchase"

**Expected result:** A confirmation modal appears with a thank-you message, order ID, amount and date. After closing it, the cart is empty.
**Actual result:** The confirmation modal appeared correctly ("Thank you for your purchase!", Id 6721624, Amount 360 USD, correct Name/date). Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/complete_purchase.webp`. Note: the happy path itself works — the data validation issue is documented separately in [[BUG003]]/[[BUG006]].
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (State Transition):** closes the empty cart → with product → checkout → confirmation flow started in TC004.
