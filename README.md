# RETAIL FASHION SALES ANALYSIS

This project analyzes retail fashion sales data to understand overall revenue performance, product category performance, store performance, customer purchasing behavior, discounts, and product returns. The analysis is performed using MySQL to clean data, perform queries, and identify meaningful business insights. The project uses multiple tables and SQL techniques to support data-driven business decisions.

## DATASET OVERVIEW

The dataset consists of four tables:

- Customer: Contains customer details such as age, gender, city, and email.
- Product: Contains product information such as category, color, size, season, supplier, cost price, and list price.
- Store: Contains store details such as store name, region, and store size.
- Sales: Contains transaction details such as date, product, store, customer, quantity, discount, and return status.

## DATA CLEANING

Data cleaning was performed using SQL to improve data quality and consistency.

- Checked missing and NULL values across all four tables.
- Identified and handled missing customer email values.
- Replaced unknown gender values with 'Unknown'.
- Checked invalid email formats.
- Replaced missing product colors with 'Unknown'.
- Replaced unknown product categories with 'Unknown'.
- Checked empty values and unnecessary spaces.
- Verified primary key and foreign key relationships.
- Checked sales transaction data for missing and inconsistent values.

## BUSINESS QUESTIONS

1. What is the total revenue generated from all sales?
2. Which product category has the highest number of units sold?
3. Which store has generated the highest revenue?
4. What is the average discount offered for each product category?
5. Which region generates the highest total sales revenue?
6. How many transactions were returned, and what is the overall return rate?
7. Which customers have made more than 5 transactions?
8. Rank stores based on total revenue using a window function.
9. Which stores have the highest number of returned transactions?
10. Which product categories generate revenue above the average category revenue?

## KEY FINDINGS

- The business generated a total revenue of 10,137,231.97 from non-returned transactions.
- Accessories recorded the highest sales quantity with 20,412 units, followed closely by Shoes with 20,347 units.
- Faro Outlet generated the highest revenue of 2,060,627.31, making it the top-performing store.
- Shoes had the highest average discount of 5.96%.
- Algarve generated the highest regional revenue of 2,060,627.31, followed by Lisbon with 2,055,741.22.
- Out of 45,312 transactions, 4,492 transactions were returned, resulting in an overall return rate of 9.91%.
- Customer C006278 and C011508 recorded the highest number of transactions, with 9 transactions each.
- Faro Outlet secured the first rank in store revenue, followed by Lisbon Flagship.
- Porto Center recorded the highest number of returned transactions, with 943 returns.
- Shoes recorded the highest category revenue of 2,024,971.63, while Bottoms generated 1,975,061.83.

## SQL CONCEPTS USED

- Database and Table Creation
- Primary Keys and Foreign Keys
- Data Cleaning and Data Transformation
- Aggregate Functions (SUM, AVG, COUNT)
- Joins (INNER JOIN)
- GROUP BY and HAVING
- Subqueries and Nested Subqueries
- CASE Statements
- ORDER BY and LIMIT
- Window Functions (RANK)
- String Functions (TRIM)
- NULL Handling
- Regular Expressions (REGEXP)

## RECOMMENDATIONS

- Analyze customer preferences to identify popular products and improve product planning.
- Review pricing and discount strategies to increase profit margins.
- Investigate the reasons for high product returns and take steps to reduce them.
- Develop targeted marketing campaigns for low-performing regions.
- Introduce customer loyalty programs to increase repeat purchases.
- Compare store performance regularly and improve sales strategies in underperforming stores.
- Maintain proper inventory levels based on product demand to avoid overstocking and stock shortages.
- Monitor monthly revenue trends to support better business planning.

## TOOLS USED

- MySQL – Database Management and SQL Analysis
- MySQL Workbench – Query Execution and Data Management
