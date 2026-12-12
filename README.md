# Demo Shop Sales Dashboard

A two-page Power BI dashboard that shows how a small retail business can see its sales, profit and best-selling products in one place.

**The data is simulated.** It was generated for this demonstration and does not come from a real business or client.

Built by **Kwamba Data Labs** (Nairobi, Kenya) · https://mikeambasa1.github.io/

## The problem

A small shop with three branches records every sale, but the records sit in rows and rows of data. The owner cannot quickly answer simple questions: Which branch earns the most? Which products bring in the money? Which months are slow?

## What I did

1. Created a simulated dataset of 3,486 sales (January to November 2026) across three branches, 16 products and 150 customers, stored as three linked tables: `sales`, `products` and `customers`.
2. Used SQL in DB Browser for SQLite to explore the data first: totals, monthly revenue and profit, top products, branch comparison, payment methods and best customers (`queries.sql`).
3. Loaded the tables into Power BI Desktop, linked them by `product_id` and `customer_id`, and wrote measures for total revenue, total profit and profit margin.
4. Built a two-page dashboard with filters for branch and product category.

## What the dashboard shows

![Overview page](Overview.png)
![Breakdown page](Breakdown.png)

**Overview page:** total revenue, total profit and profit margin, monthly revenue, and the top 5 products by revenue.

**Breakdown page:** revenue by branch and by payment method, with filters for branch and category.

From the simulated data:

- Total revenue is about KES 1.28 million, with a profit margin of about 25%.
- Juja is the strongest branch.
- M-Pesa carries most of the revenue (about 59%).
- Revenue rises in January and August, the back-to-school months.

These figures describe the demo data only.

## Files

| File | What it is |
|---|---|
| `sales.csv`, `products.csv`, `customers.csv` | The simulated tables |
| `demo_shop.db` | The same data as a SQLite database |
| `queries.sql` | SQL queries used to explore the data |
| `demo-shop-dashboard.pdf` | The finished dashboard |

## Tools

Power BI Desktop, DAX, SQL (SQLite), DB Browser for SQLite.

## Work with me

Need a dashboard like this for your own business, school or research data? Message Kwamba Data Labs on WhatsApp: https://wa.me/254769659712
