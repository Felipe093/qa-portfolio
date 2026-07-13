# SQL — Data Validation

**Dataset:** a small e-commerce schema I built myself (customers, products, orders, order_items) — same domain as the rest of this portfolio, seeded with realistic data that includes deliberate, labeled data-quality issues.
**Testing type:** data validation via SQL — the layer of QA that checks whether the database actually holds what the UI/API claims it does.
**Tooling:** standard SQLite syntax — importable into [sqliteonline.com](https://sqliteonline.com/), DB Browser for SQLite, or any SQLite client. `ecommerce.db` is the ready-to-open database file.

## Files

- `schema.sql` — table definitions (customers, products, orders, order_items)
- `seed.sql` — seed data, with every intentional anomaly commented inline (duplicate email, missing required field, orphaned foreign key, mismatched order total, missing customer link, invalid price)
- `queries.sql` — 9 documented validation queries
- `RESULTS.md` — actual results from running `queries.sql` against the seeded database, plus a summary of the 5 data issues they surface
- `ecommerce.db` — the pre-built SQLite database (schema + seed already applied) — open it directly, no setup needed

## What's covered

- Duplicate detection (`GROUP BY ... HAVING COUNT(*) > 1`)
- Required-field / NULL validation
- Referential integrity (`LEFT JOIN ... WHERE ... IS NULL` to find orphaned foreign keys)
- Business-rule validation (comparing a stored total against a calculated one)
- Multi-table JOINs (3-way join across orders/customers/order_items/products)
- Aggregation (`GROUP BY`, `SUM`, `ORDER BY` for a top-spenders report)
- Anti-join pattern (products that were never ordered)

## How to run

```
sqlite3 ecommerce.db < queries.sql
```

or import `schema.sql` + `seed.sql` into any SQLite GUI and run `queries.sql` interactively.
