# Order-Tracking-Dashboard
<div align="center">

# 📦 Live Order Tracking Dashboard

**An end-to-end order analytics project — from a relational database in SQL Server to an interactive Power BI dashboard.**

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge)

</div>

![Dashboard Preview](dashboard-preview.png)

---

## 📌 Table of Contents

- [About the Project](#-about-the-project)
- [Business Questions](#-business-questions)
- [Dashboard at a Glance](#-dashboard-at-a-glance)
- [Key Insights](#-key-insights)
- [Data Model](#-data-model)
- [Stored Procedures](#%EF%B8%8F-stored-procedures)
- [DAX Measures](#-dax-measures)
- [Project Structure](#-project-structure)
- [How to Run](#-how-to-run)
- [Future Improvements](#-future-improvements)
- [Author](#-author)

---

## 🚀 About the Project

A Export business needs a quick, reliable view of its orders: how much it is selling, what is still waiting to be delivered, and which products and cities drive revenue.

This project answers that by:

1. **Designing a relational database** (`Live_Order_Tracker`) in SQL Server with customers, products and orders.
2. **Writing stored procedures** that mirror day-to-day business operations — placing an order, checking pending orders, finding top products and tracking daily sales.
3. **Building an interactive Power BI dashboard** on top of the database, with KPIs, trends, maps and filters.

The "live" part is simulated: new orders are inserted through the `AddOrder` procedure with a `Pending` status, and a refresh in Power BI pulls them straight into the dashboard.

| | |
|---|---|
| **Period covered** | 1 March 2026 – 3 April 2026 |
| **Orders** | 100 |
| **Customers** | 100, across multiple Indian cities |
| **Tools** | SQL Server, Power BI, DAX |

---

## ❓ Business Questions

- What are total sales, and how do they move day to day?
- How many orders have been delivered, and how many are still pending?
- Which products sell the most?
- Which cities generate the most revenue?
- What are the most recent orders, and what is their status?

---

## 📊 Dashboard at a Glance

**KPI cards**

| Total Sales | Total Orders | Delivered | Pending | Total Customers | Top Product |
|:---:|:---:|:---:|:---:|:---:|:---:|
| **1.42M** | **100** | **67** | **33** | **100** | **Sofa** |

**Visuals**

| Visual | What it shows |
|---|---|
| 📈 Sales Trend | Daily sales across the period |
| 🍩 Order Status | Share of Delivered vs Pending orders |
| 🌍 Sales by City | Revenue by city on a map |
| 🏆 Top Selling Products | Best-selling products, ranked |
| 📋 Recent Orders | Latest orders with customer, product, quantity, status and date |
| 🎛 Filters | City, Product, Status and Date range slicers that update every visual |

---

## 💡 Key Insights

- 🏆 **Sofa is the top-selling product.**
- 🌍 **Pune generates the highest sales** of all cities.
- 📦 **67% of orders (67 of 100) have been delivered.**
- ⚠️ **33% of orders (33 of 100) are still pending** — one in three orders is waiting on fulfilment, which is the clearest area for the business to follow up on.
- 📈 **Daily sales are uneven**, with sharp single-day spikes rather than a steady trend.

---

## 🧱 Data Model

The database `Live_Order_Tracker` follows a simple star-style design: one transaction table (`orders`) linked to two lookup tables.

```mermaid
erDiagram
    customers ||--o{ orders : places
    products  ||--o{ orders : "is ordered in"

    customers {
        int customer_id PK
        string name
        string city
    }
    products {
        int product_id PK
        string product_name
        decimal price
    }
    orders {
        int order_id PK
        int customer_id FK
        int product_id FK
        date order_date
        int quantity
        string status
    }
```

| Table | Description |
|---|---|
| `customers` | Customer details — name and city |
| `products` | Product catalogue — name and price |
| `orders` | One row per order — customer, product, date, quantity and status (`Pending` / `Delivered`) |

```sql
-- add a new order (status starts as pending)
create procedure AddOrder
    @customer_id int,
    @product_id int,
    @quantity int
as
begin
    insert into orders (customer_id, product_id, order_date, quantity, status)
    values (@customer_id, @product_id, getdate(), @quantity, 'Pending');
end;
```

```sql
-- list all pending orders
create procedure GetPendingOrders
as
begin
    select *
    from orders
    where status = 'Pending';
end;
```

```sql
-- rank products by total quantity sold
create procedure GetTopProducts
as
begin
    select
        p.product_name,
        sum(o.quantity) as total_sold
    from orders o
    join products p on o.product_id = p.product_id
    group by p.product_name
    order by total_sold desc;
end;
```

```sql
-- total sales value per day
create procedure GetDailySales
as
begin
    select
        o.order_date,
        sum(p.price * o.quantity) as total_sales
    from orders o
    join products p on o.product_id = p.product_id
    group by o.order_date;
end;
```

</details>

**Example usage**

```sql
exec AddOrder @customer_id = 5, @product_id = 12, @quantity = 2;
exec GetPendingOrders;
```

---

## 🧠 DAX Measures

```dax
Total Sales =
SUMX ( orders, orders[quantity] * RELATED ( products[price] ) )

Total Orders =
COUNT ( orders[order_id] )

Delivered Orders =
CALCULATE ( COUNT ( orders[order_id] ), orders[status] = "Delivered" )

Pending Orders =
CALCULATE ( COUNT ( orders[order_id] ), orders[status] = "Pending" )
```

`Total Sales` uses `SUMX` with `RELATED` so that each order's quantity is multiplied by the price from the `products` table row by row, rather than storing a sales column in `orders`.

---

## 📂 Project Structure

```
live-order-tracking-dashboard-powerbi/
│
├── dashboard.pbix              # Power BI report
├── dashboard-preview.png       # Dashboard screenshot
├── README.md
└── sql/
    ├── create_tables.sql       # Database and table creation
    ├── insert_data.sql         # Sample data
    └── stored_procedures.sql   # Business-logic procedures
```

---

## ▶️ How to Run

**1. Set up the database**

Open SQL Server Management Studio and run the scripts in this order:

```
sql/create_tables.sql
sql/insert_data.sql
sql/stored_procedures.sql
```

**2. Open the dashboard**

1. Open `dashboard.pbix` in Power BI Desktop.
2. If prompted, update the data source to point to your SQL Server instance (*Transform data → Data source settings*).
3. Click **Refresh**.

**3. Try the "live" flow**

Run `exec AddOrder ...` in SQL Server, then refresh Power BI — the new order appears in the KPIs, the status chart and the Recent Orders table.

---

## 🔮 Future Improvements

- Use DirectQuery or scheduled refresh in Power BI Service for true real-time updates
- Add more order statuses (Shipped, Cancelled, Returned)
- Track delivery time from order date to delivery date
- Add a procedure to update an order's status from `Pending` to `Delivered`

---

## 👤 Author

**Shardul**
Aspiring Data Analyst | SQL · Power BI · Python
⭐ If you found this project useful, consider giving it a star!
