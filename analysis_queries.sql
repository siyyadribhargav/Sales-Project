-- Create table
CREATE TABLE sales (
    order_id INT,
    order_date DATE,
    region VARCHAR(20),
    product_category VARCHAR(50),
    product_name VARCHAR(50),
    quantity INT,
    unit_price INT,
    sales INT
);

-- Total sales
SELECT SUM(sales) AS total_sales FROM sales;

-- Sales by region
SELECT region, SUM(sales) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- Top selling products
SELECT product_name, SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_name
ORDER BY total_quantity DESC;

-- Monthly sales trend
SELECT strftime('%Y-%m', order_date) AS month, SUM(sales) AS monthly_sales
FROM sales
GROUP BY month
ORDER BY month;