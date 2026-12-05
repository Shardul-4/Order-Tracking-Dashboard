# Order-Tracking-Dashboard
📊 Live Order Tracking Dashboard (SQL + Power BI)
🚀 Project Overview
This project demonstrates an end-to-end Data Analyst solution using SQL Server and Power BI.

It involves designing a relational database, creating stored procedures, and building an interactive dashboard to analyze sales performance, order status, and product trends.

🧱 Database Design (SQL Server)
The project uses a structured database named:

👉 Live_Order_Tracker

📂 Tables Created
customers → Stores customer details (name, city)
products → Stores product information (name, price)
orders → Stores transactional order data (date, quantity, status)
🔗 Relationships
customers → orders (customer_id)
products → orders (product_id)
⚙️ Stored Procedures
The following stored procedures were created to simulate real-world business logic:

➤ Add New Orders
CREATE PROCEDURE AddOrder
    @customer_id INT,
    @product_id INT,
    @quantity INT
AS
BEGIN
    INSERT INTO orders (customer_id, product_id, order_date, quantity, status)
    VALUES (@customer_id, @product_id, GETDATE(), @quantity, 'Pending');
END;
➤ Get Pending Orders
CREATE PROCEDURE GetPendingOrders
AS
BEGIN
    SELECT * FROM orders
    WHERE status = 'Pending';
END;
➤ Get Top Selling Products
CREATE PROCEDURE GetTopProducts
AS
BEGIN
    SELECT 
        p.product_name,
        SUM(o.quantity) AS total_sold
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY p.product_name
    ORDER BY total_sold DESC;
END;
➤ Get Daily Sales
CREATE PROCEDURE GetDailySales
AS
BEGIN
    SELECT 
        order_date,
        SUM(p.price * o.quantity) AS total_sales
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY order_date;
END;
📊 Power BI Dashboard
An interactive dashboard was built using Power BI to visualize key business metrics.

📸 Dashboard Preview
Dashboard Preview

🎯 Key Features
📈 Sales Trend Analysis (daily tracking)
🥧 Order Status Distribution (Delivered vs Pending)
🏆 Top Selling Products (Top 10)
🌍 Sales by City (map visualization)
📋 Recent Orders Table
🎛 Interactive Filters (City, Product, Status, Date)
🧠 DAX Measures Used
Total Sales = 
SUMX(orders, orders[quantity] * RELATED(products[price]))

Delivered Orders = 
CALCULATE(COUNT(orders[order_id]), orders[status] = "Delivered")

Pending Orders = 
CALCULATE(COUNT(orders[order_id]), orders[status] = "Pending")

Total Orders = 
COUNT(orders[order_id])
💡 Key Insights
🏆 Sofa is the top-selling product
🌍 Pune generates the highest sales
📦 67% of orders are successfully delivered
⚠️ 33% of orders are still pending
🛠 Tools & Technologies
SQL Server (Database & Stored Procedures)
Power BI (Dashboard & Visualization)
DAX (Data Analysis Expressions)
📂 Project Structure
live-order-tracking-dashboard-powerbi/
│
├── dashboard.pbix
├── dashboard-preview.png
├── README.md
├── sql/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   └── stored_procedures.sql
🚀 How to Run the Project
🔹 Step 1: Setup Database
Open SQL Server

Run:

create_tables.sql
insert_data.sql
stored_procedures.sql
🔹 Step 2: Open Dashboard
Open Power BI Desktop
Load .pbix file
Refresh data
📌 Conclusion
This project demonstrates how SQL and Power BI can be combined to build a complete data analytics solution, from data storage to business insights.

🙌 Connect With Me
If you found this project helpful, feel free to connect and share feedback 🚀
