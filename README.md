# SQL-Sales-Analysis
SQL practice project covering joins, subqueries, and window functions

# SQL Sales Data Analysis

SQL practice project using the same 50-row sales dataset from my 
Excel and Power BI projects, demonstrating progressively advanced 
querying techniques.

## Topics Covered
1. Basic Queries — SELECT, WHERE, ORDER BY, LIMIT
2. Aggregation — GROUP BY, HAVING, SUM, COUNT
3. Joins — INNER JOIN, LEFT JOIN (tested with a region that has no sales data)
4. Subqueries — including a subquery nested inside another subquery
5. Window Functions — RANK(), running totals with SUM() OVER()

## Key Concepts Demonstrated
- **WHERE vs HAVING:** WHERE filters rows before grouping; HAVING filters 
  after aggregation (used when filtering on a SUM/COUNT result)
- **INNER JOIN vs LEFT JOIN:** Tested by adding a "Hyderabad" region with 
  a target but no sales — it disappears with INNER JOIN, but shows up 
  with NULL revenue using LEFT JOIN
- **Nested Subqueries:** Calculated the average revenue per region 
  (not per transaction) to correctly identify above-average performers

## Sample Insight
Bangalore, Delhi, and Mumbai all exceeded their revenue targets, while 
Chennai and Kolkata fell short — found using a single JOIN query 
comparing actual vs target revenue.

## Tools Used
SQLite (via sqliteonline.com)

## Related Projects
- Excel: github.com/subashk-ds/excel-sales-analysis
- Power BI: github.com/subashk-ds/powerbi-sales-dashboard

## Author
Subash K | [LinkedIn](https://linkedin.com/in/subash-ds)
