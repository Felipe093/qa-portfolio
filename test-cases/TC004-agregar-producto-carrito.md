# TC004 — Add product to cart

**Precondition:** None (adding to cart doesn't require login on DemoBlaze).
**Steps:**
1. Go to demoblaze.com
2. Click any product in the catalog (e.g. a laptop)
3. On the detail page, click "Add to cart"
4. Accept the browser's confirmation alert
5. Go to "Cart" (top menu)

**Expected result:** The added product appears listed on the cart page, with the correct name and price.
**Actual result:** The system showed the alert "Product added." and the product (Samsung galaxy s6, $360) appeared correctly in the cart. Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/add_product.webp`
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (State Transition):** first step of the empty cart → with product → checkout flow, completed in TC010.
