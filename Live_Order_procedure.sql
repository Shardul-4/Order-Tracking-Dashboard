---------------Add_New_Orders--------------
CREATE PROCEDURE AddOrder
    @customer_id INT,
    @product_id INT,
    @quantity INT
AS
BEGIN
    INSERT INTO orders (customer_id, product_id, order_date, quantity, status)
    VALUES (@customer_id, @product_id, GETDATE(), @quantity, 'Pending');
END;
exec AddOrder 10,111,3;
----------Pending_ORDERS---------------
CREATE PROCEDURE GetPendingOrders
AS
BEGIN
    SELECT * FROM orders
    WHERE status = 'Pending';
END;
EXEC GetPendingOrders;
-------------Top Selling Products----------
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
EXEC GetTopProducts;

----------------Daily_Sales_Product--------------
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

exec GetDailySales

