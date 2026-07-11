# TC009 — Catalog pagination (Next/Previous)

**Precondition:** None.
**Steps:**
1. Go to demoblaze.com (Home) — the first products are listed
2. Scroll to the bottom of the page and click "Next"
3. Verify different products are shown vs. the first page
4. Click "Previous"

**Expected result:** "Next" shows the next page of products without repeating ones already seen; "Previous" correctly returns to the previous page with the original products.
**Actual result:** Pagination works correctly. Additional check: navigating between catalog pages doesn't affect the cart — products already added don't disappear when using Next/Previous.
**Status:** Pass
**Severity:** N/A (only applies to bugs)
