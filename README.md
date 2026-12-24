# Maven Toys -- Retail Sales & Inventory SQL Analysis

## Project Overview

This project analyses Maven Toys retail sales, product, store, and
inventory data using SQL. It uses a relational database structure and a
set of business-focused queries to explore sales volume, product demand,
store performance, inventory availability, and sales patterns.

The project is organised into two SQL scripts: -
**`SQL final project (shahar shabeen)(2).sql`** -- creates the
`maven_toys` database, defines the tables and relationships, and loads
the project data. - **`final project queries(1).sql`** -- contains 15
SQL business questions and their queries.

## Project Objectives

-   Understand the overall size and date coverage of the retail
    business.
-   Compare the number of stores across location types.
-   Identify store--product combinations with zero stock.
-   Analyse products and sales across product categories.
-   Compare sales performance by store, product, and city.
-   Classify transactions by units sold.
-   Identify products priced above the catalogue average.
-   Rank products and identify category-level best sellers.

## Database Structure

The project uses the `maven_toys` database with five tables:

  -----------------------------------------------------------------------
  Table                               Description
  ----------------------------------- -----------------------------------
  `sales`                             Central sales transaction table
                                      containing sale date, store,
                                      product, and units sold.

  `products`                          Product details, including name,
                                      category, cost, and selling price.

  `stores`                            Store details, including name,
                                      city, location type, and opening
                                      date.

  `inventory`                         Current stock on hand for each
                                      store--product combination.

  `calendar`                          Date values used for
                                      calendar-related analysis.
  -----------------------------------------------------------------------

### Table Relationships

-   `sales.store_id` references `stores.store_id`.
-   `sales.product_id` references `products.product_id`.
-   `inventory.store_id` references `stores.store_id`.
-   `inventory.product_id` references `products.product_id`.

The `sales` table acts as the central transaction table. The `products`
and `stores` tables provide descriptive details for sales analysis. The
`inventory` table stores stock levels separately from sales
transactions.

## SQL Analysis Included

The query script contains 15 business questions covering:

1.  Overall business size, total transactions, units sold, and date
    range.
2.  Store count by location type.
3.  Number of out-of-stock store--product combinations.
4.  Product count by category.
5.  Number of stores opened in 2012 or later.
6.  Product names and units sold in sales records.
7.  Total units sold by product category.
8.  Total units sold by store and product.
9.  Sales transaction classification using `CASE`.
10. Products priced above the average selling price.
11. Total units sold by store using a CTE.
12. Ranking sales transactions by units sold.
13. Top five products by total units sold.
14. Highest-selling product in each category.
15. Total units sold by city.

## SQL Concepts and Skills

-   Database and table creation: `CREATE DATABASE`, `CREATE TABLE`
-   Primary keys and foreign keys
-   `SELECT`, `WHERE`, and column aliases
-   `INNER JOIN`
-   Aggregate functions: `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`
-   `GROUP BY` and `ORDER BY`
-   `CASE WHEN`
-   Subqueries
-   Common Table Expressions (CTEs)
-   Window functions: `ROW_NUMBER()` and `RANK()`
-   Data type conversion and text cleaning with `TRIM()`, `REPLACE()`,
    and `CAST()`
-   Constraints and indexes

## Tools

-   MySQL / MySQL Workbench (queries use MySQL-style syntax)
-   SQL

## How to Run the Project

1.  Install and open MySQL Workbench or another compatible MySQL client.
2.  Connect to your MySQL server.
3.  Open and run **`SQL final project (shahar shabeen)(2).sql`** first.
    This creates the database, tables, relationships, and inserts the
    data.
4.  After the database setup finishes, open
    **`final project queries(1).sql`**.
5.  Run the business queries individually or section by section.
6.  Review the result grids to understand each business question.

## Important Notes

-   Run the database setup script before running the analysis queries.
-   The `product_cost` and `product_price` fields are stored as text
    values with currency symbols in the table definition. Query 10
    removes the dollar sign and extra spaces and converts the price to a
    decimal value before comparing it with the average.
-   The `calendar` table stores dates in a text column (`date_text`).
    Convert these values to a date type before using them in date
    calculations or relationships.
-   The `inventory` table represents stock-on-hand records; it should
    not be treated as a historical stock movement table.
-   Store city names are used as written in the supplied data. Check
    spelling and standardise city names before drawing location-level
    conclusions.
-   Query results depend on the data loaded into the database and the
    SQL environment used.

## Project Purpose

This project demonstrates how SQL can be used to build and query a
relational retail database, answer practical business questions, and
generate insights about sales, products, stores, and inventory.

------------------------------------------------------------------------

**Project:** Maven Toys -- Retail Sales & Inventory Analysis\
**Database:** `maven_toys`

