# Query Results — captured from a real run against `ecommerce.db`

All results below were captured by actually executing `queries.sql` against the seeded database (`schema.sql` + `seed.sql`) — nothing here is hand-typed or guessed.

## Q1 — Duplicate customers by email

| email | duplicate_count | customer_ids |
|---|---|---|
| ana.torres@mail.com | 2 | 1, 13 |

**Finding:** customer `id=13` is a duplicate signup of `id=1` (same email, same name) — the kind of dedup bug that inflates customer counts and can cause loyalty/order-history to split across two accounts.

## Q2 — Customers missing a required field (email)

| id | name | email |
|---|---|---|
| 14 | Julia Kim | NULL |

**Finding:** one customer record has no email at all — would break any flow that emails order confirmations or password resets.

## Q3 — Orphaned order_items (referencing a non-existent product)

| order_item_id | order_id | product_id |
|---|---|---|
| 11 | 7 | 99 |

**Finding:** order 7 has a line item pointing at `product_id=99`, which doesn't exist in `products`. In a real system this is the kind of row that crashes a "render order history" screen with a null-reference error the moment it tries to join in the product name.

## Q4 — Orders where stored total ≠ sum of line items

| order_id | stored_total | calculated_total |
|---|---|---|
| 4 | 50.00 | 57.74 |

**Finding:** order 4's stored `total_amount` (50.00) doesn't match what its line items actually add up to (57.74) — a $7.74 discrepancy. Same category of bug as a UI cart total not updating, just caught at the data layer instead of by clicking around.

## Q5 — Orders with a missing customer_id

| id | order_date | total_amount |
|---|---|---|
| 9 | 2026-06-09 | 9.99 |

**Finding:** order 9 has no linked customer — a guest checkout that never got associated with an account, or a broken foreign key on write.

## Q6 — Products with an invalid price

| id | name | price |
|---|---|---|
| 11 | Broken Listing | 0.00 |

**Finding:** a $0.00 product listing exists and is purchasable in theory — should never pass a "price > 0" validation on create.

## Q7 — Full order detail (3-table JOIN)

17 rows returned, joining `orders` → `customers` → `order_items` → `products`. Confirms the join resolves correctly for every order that has a valid customer (note: order 9's guest order and order 7's orphaned item are correctly excluded/incomplete here — inner joins don't paper over the Q3/Q5 issues, which is the point).

## Q8 — Top customers by total spend

| name | total_spent |
|---|---|
| Luis Gomez | 80.99 |
| Ana Torres | 79.98 |
| Diego Herrera | 71.99 |
| Lucia Romero | 69.98 |
| Marco Rossi | 62.00 |
| John Smith | 57.74 |
| Carlos Ruiz | 45.00 |
| Pedro Alvarez | 39.50 |
| Maria Fernandez | 34.98 |
| Emma Wilson | 25.50 |

## Q9 — Products never ordered

| id | name |
|---|---|
| 11 | Broken Listing |

**Finding:** consistent with Q6 — the one invalid-price product is also the one nobody ordered, which tracks (it's a planted example, not a coincidence you'd expect to always see this cleanly in real data).

---

## Summary — data issues found (5)

| # | Issue | Query | Severity |
|---|---|---|---|
| 1 | Duplicate customer record (same email) | Q1 | Medium |
| 2 | Customer missing required email | Q2 | Medium |
| 3 | Order line item references a non-existent product (orphaned FK) | Q3 | High |
| 4 | Order's stored total doesn't match its line items | Q4 | High |
| 5 | Order missing its customer link | Q5 | Medium |

Severity reasoning mirrors the bug-reports in `../bug-reports/`: anything that corrupts financial totals or breaks a join (#3, #4) is High: it either shows the customer the wrong amount or crashes a page. Data-quality gaps that don't break a specific flow but would surface downstream (#1, #2, #5) are Medium.
