-- ============================================
-- SQL Sales Data Analysis Project
-- Author: Subash K
-- Dataset: 50-row sales transactions (same dataset used in Excel/Power BI projects)
-- ============================================

-- ============================================
-- SETUP: Create and populate the sales table
-- ============================================

CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    sale_date TEXT,
    product TEXT,
    category TEXT,
    region TEXT,
    units_sold INTEGER,
    price INTEGER,
    salesperson TEXT
);

INSERT INTO sales (sale_date, product, category, region, units_sold, price, salesperson) VALUES
('2026-05-04', 'Bookshelf', 'Furniture', 'Delhi', 4, 4500, 'Divya'),
('2026-05-04', 'Keyboard', 'Electronics', 'Bangalore', 1, 1400, 'Karthik'),
('2026-06-04', 'Keyboard', 'Electronics', 'Kolkata', 19, 1400, 'Divya'),
('2026-06-04', 'Laptop', 'Electronics', 'Delhi', 2, 44800, 'Suresh'),
('2026-05-05', 'Bookshelf', 'Furniture', 'Bangalore', 20, 4700, 'Suresh'),
('2026-05-05', 'Pen Set', 'Stationery', 'Mumbai', 9, 350, 'Divya'),
('2026-06-05', 'Monitor', 'Electronics', 'Kolkata', 8, 8800, 'Arun'),
('2026-05-06', 'Bookshelf', 'Furniture', 'Chennai', 12, 4500, 'Suresh'),
('2026-05-06', 'Pen Set', 'Stationery', 'Delhi', 21, 650, 'Karthik'),
('2026-05-06', 'Monitor', 'Electronics', 'Chennai', 13, 9000, 'Priya'),
('2026-05-06', 'Notebook', 'Stationery', 'Chennai', 25, 550, 'Divya'),
('2026-06-06', 'Monitor', 'Electronics', 'Chennai', 2, 9000, 'Karthik'),
('2026-05-07', 'Chair', 'Furniture', 'Kolkata', 20, 3000, 'Divya'),
('2026-05-07', 'Laptop', 'Electronics', 'Kolkata', 1, 44800, 'Divya'),
('2026-06-07', 'Bookshelf', 'Furniture', 'Chennai', 1, 4300, 'Divya'),
('2026-05-08', 'Keyboard', 'Electronics', 'Mumbai', 22, 1400, 'Suresh'),
('2026-06-08', 'Desk', 'Furniture', 'Bangalore', 1, 6800, 'Karthik'),
('2026-06-08', 'Bookshelf', 'Furniture', 'Mumbai', 18, 4500, 'Karthik'),
('2026-05-09', 'Notebook', 'Stationery', 'Kolkata', 6, 50, 'Suresh'),
('2026-05-10', 'Monitor', 'Electronics', 'Delhi', 7, 8800, 'Suresh'),
('2026-06-10', 'Mouse', 'Electronics', 'Chennai', 24, 500, 'Divya'),
('2026-06-10', 'Desk', 'Furniture', 'Mumbai', 12, 7000, 'Divya'),
('2026-05-11', 'Bookshelf', 'Furniture', 'Bangalore', 16, 4500, 'Priya'),
('2026-06-12', 'Chair', 'Furniture', 'Chennai', 20, 3000, 'Suresh'),
('2026-05-13', 'Pen Set', 'Stationery', 'Bangalore', 5, 350, 'Divya'),
('2026-05-14', 'Notebook', 'Stationery', 'Bangalore', 21, 250, 'Divya'),
('2026-05-15', 'Keyboard', 'Electronics', 'Chennai', 22, 1700, 'Arun'),
('2026-05-15', 'Pen Set', 'Stationery', 'Kolkata', 1, 650, 'Divya'),
('2026-05-15', 'Desk', 'Furniture', 'Chennai', 8, 6800, 'Karthik'),
('2026-05-15', 'Keyboard', 'Electronics', 'Kolkata', 16, 1000, 'Arun'),
('2026-06-15', 'Pen Set', 'Stationery', 'Bangalore', 8, 350, 'Suresh'),
('2026-06-15', 'Laptop', 'Electronics', 'Mumbai', 3, 44800, 'Karthik'),
('2026-05-16', 'Keyboard', 'Electronics', 'Bangalore', 13, 1200, 'Suresh'),
('2026-05-16', 'Monitor', 'Electronics', 'Chennai', 11, 8800, 'Suresh'),
('2026-05-17', 'Laptop', 'Electronics', 'Bangalore', 18, 44800, 'Priya'),
('2026-05-17', 'Keyboard', 'Electronics', 'Mumbai', 24, 1700, 'Suresh'),
('2026-05-17', 'Backpack', 'Accessories', 'Bangalore', 19, 1300, 'Karthik'),
('2026-05-17', 'Pen Set', 'Stationery', 'Chennai', 22, 50, 'Suresh'),
('2026-05-18', 'Laptop', 'Electronics', 'Mumbai', 23, 45200, 'Karthik'),
('2026-05-18', 'Keyboard', 'Electronics', 'Mumbai', 25, 1200, 'Arun'),
('2026-05-18', 'Desk', 'Furniture', 'Chennai', 10, 7200, 'Divya'),
('2026-05-18', 'Notebook', 'Stationery', 'Mumbai', 3, 250, 'Suresh'),
('2026-05-20', 'Monitor', 'Electronics', 'Chennai', 8, 9500, 'Arun'),
('2026-05-23', 'Bookshelf', 'Furniture', 'Bangalore', 15, 4300, 'Arun'),
('2026-05-24', 'Keyboard', 'Electronics', 'Kolkata', 25, 1700, 'Arun'),
('2026-05-26', 'Chair', 'Furniture', 'Chennai', 7, 3500, 'Karthik'),
('2026-05-26', 'Desk', 'Furniture', 'Bangalore', 17, 7200, 'Arun'),
('2026-05-30', 'Laptop', 'Electronics', 'Delhi', 17, 45000, 'Suresh'),
('2026-05-30', 'Chair', 'Furniture', 'Bangalore', 23, 3500, 'Priya'),
('2026-05-31', 'Bookshelf', 'Furniture', 'Mumbai', 4, 4300, 'Priya');

-- A second table to practice JOINs (manager's revenue targets per region)
CREATE TABLE targets (
    region TEXT,
    target_revenue INTEGER
);

INSERT INTO targets (region, target_revenue) VALUES
('Chennai', 700000),
('Mumbai', 1300000),
('Delhi', 900000),
('Bangalore', 1200000),
('Kolkata', 300000),
('Hyderabad', 500000);  -- intentionally has no matching sales data, used to test LEFT JOIN


-- ============================================
-- STAGE 1: Basic Queries
-- ============================================

-- Select specific columns only
SELECT product, region, price FROM sales;

-- Filter rows with WHERE
SELECT * FROM sales WHERE region = 'Chennai';

-- Filter on a numeric condition
SELECT * FROM sales WHERE price > 40000;

-- Sort results, highest price first
SELECT product, price FROM sales ORDER BY price DESC;

-- Limit results to the top 5
SELECT product, price FROM sales ORDER BY price DESC LIMIT 5;


-- ============================================
-- STAGE 2: Aggregation (GROUP BY / HAVING)
-- ============================================

-- Total revenue per region
SELECT region, SUM(units_sold * price) AS total_revenue
FROM sales
GROUP BY region;

-- Count of orders per salesperson
SELECT salesperson, COUNT(*) AS total_orders
FROM sales
GROUP BY salesperson;

-- HAVING: filter on the aggregated result (only regions over 1,000,000 revenue)
-- Note: WHERE cannot be used here because total_revenue does not exist
-- until after the GROUP BY/SUM has been calculated.
SELECT region, SUM(units_sold * price) AS total_revenue
FROM sales
GROUP BY region
HAVING total_revenue > 1000000;


-- ============================================
-- STAGE 3: JOINS
-- ============================================

-- INNER JOIN: combine sales with targets, matched by region
SELECT s.region, SUM(s.units_sold * s.price) AS actual_revenue, t.target_revenue
FROM sales s
JOIN targets t ON s.region = t.region
GROUP BY s.region;

-- Show the difference between actual revenue and target (positive = beat target)
SELECT s.region, 
       SUM(s.units_sold * s.price) AS actual_revenue, 
       t.target_revenue,
       (SUM(s.units_sold * s.price) - t.target_revenue) AS difference
FROM sales s
JOIN targets t ON s.region = t.region
GROUP BY s.region;

-- LEFT JOIN: keep every region from "targets", even with no matching sales
-- (Hyderabad has a target but no sales -- it disappears with INNER JOIN,
-- but shows up with NULL revenue when using LEFT JOIN)
SELECT t.region, SUM(s.units_sold * s.price) AS actual_revenue, t.target_revenue
FROM targets t
LEFT JOIN sales s ON s.region = t.region
GROUP BY t.region;


-- ============================================
-- STAGE 4: Subqueries
-- ============================================

-- Find the average revenue PER REGION (a subquery inside a subquery),
-- then return only regions performing above that average
SELECT region, SUM(units_sold * price) AS total_revenue
FROM sales
GROUP BY region
HAVING total_revenue > (
    SELECT AVG(region_total) FROM (
        SELECT SUM(units_sold * price) AS region_total
        FROM sales
        GROUP BY region
    )
);


-- ============================================
-- STAGE 5: Window Functions
-- ============================================

-- Rank salespeople by total revenue, highest first
SELECT salesperson, 
       SUM(units_sold * price) AS total_revenue,
       RANK() OVER (ORDER BY SUM(units_sold * price) DESC) AS rank
FROM sales
GROUP BY salesperson;

-- Running total of revenue, ordered by date
SELECT sale_date, region, (units_sold * price) AS revenue,
       SUM(units_sold * price) OVER (ORDER BY sale_date) AS running_total
FROM sales
ORDER BY sale_date;
