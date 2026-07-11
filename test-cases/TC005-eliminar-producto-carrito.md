# TC005 — Remove product from cart

**Precondition:** At least 1 product has been added to the cart (see TC004).
**Steps:**
1. Go to "Cart"
2. Locate the added product in the table
3. Click "Delete" on the product's row

**Expected result:** The product disappears from the cart table without reloading the whole page, and the total updates to $0 (or subtracts the deleted product's price if there was more than one).
**Actual result:** The product disappears from the cart table without reloading the page. There is no notification/alert on removal (unlike "Add to cart" which does show "Product added.") — the product simply disappears.
**Status:** Pass
**Severity:** N/A (only applies to bugs)
