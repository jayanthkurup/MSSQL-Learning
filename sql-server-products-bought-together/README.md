# sql-server-products-bought-together

Companion scripts for a video on **products frequently bought together** (market basket): counting product pairs
with one self-join.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. Everything is created
in a schema called `BasketDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `05` in order.
3. Run `06` to remove the `BasketDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-order-items.sql`](01-setup-order-items.sql) | six orders and the products in them | 2016 | 0:59 |
| [`02-product-pairs.sql`](02-product-pairs.sql) | join each order to itself, first product < second | 2016 | 1:18 |
| [`03-the-traps.sql`](03-the-traps.sql) | <> counts each pair twice, and repeats count again | 2016 | 1:52 |
| [`04-bought-with-paper.sql`](04-bought-with-paper.sql) | what else is in the paper orders, and the share | 2016 | 2:22 |
| [`05-minimum-count-having.sql`](05-minimum-count-having.sql) | on a large table: keep the pairs with a minimum count | 2016 | 3:30 |
| [`06-cleanup.sql`](06-cleanup.sql) | drops the demo table and schema | 2016 | 3:52 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:38 A stack of receipts · 0:59 The demo: six orders · 1:18 Pairs: join each order to itself · 1:41 The pairs · 1:52 The traps: not equal and repeats · 2:22 Start from one product · 2:38 Bought with paper · 2:55 Advanced: lift, triples, a minimum count · 3:30 A minimum count with HAVING · 3:52 Common mistakes · 4:18 Recap

## License

MIT. See [LICENSE](LICENSE).
