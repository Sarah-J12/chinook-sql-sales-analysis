-- Chinook Sales Analysis
-- Author: Sarah Abdullah

-- 01. Dataset Overview

SELECT COUNT(*) AS total_customers
FROM Customer;

SELECT COUNT(*) AS total_invoice_lines
FROM InvoiceLine;

SELECT COUNT(*) AS total_tracks
FROM Track;

-- 02. Sales KPIs
SELECT COUNT(InvoiceId) AS total_invoices,
       COUNT(DISTINCT CustomerId) AS unique_customers,
       SUM(Total) AS total_revenue,
       AVG(Total) AS avg_invoice_value
FROM Invoice;

-- 03. Revenue by Country
SELECT
    Customer.Country AS country,
    COUNT(Invoice.InvoiceId) AS total_invoices,
    SUM(Invoice.Total) AS total_revenue
FROM Invoice
INNER JOIN Customer
    ON Invoice.CustomerId = Customer.CustomerId
GROUP BY Customer.Country
ORDER BY total_revenue DESC;

-- 04. Customers Without Invoices
SELECT COUNT(*) AS customers_without_invoices
FROM Customer
LEFT JOIN Invoice
    ON Customer.CustomerId = Invoice.CustomerId
WHERE Invoice.InvoiceId IS NULL;

-- 05. Revenue by Genre
SELECT
    Genre.Name AS genre,
    SUM(InvoiceLine.Quantity) AS units_sold,
    SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS total_revenue
FROM InvoiceLine
INNER JOIN Track
    ON InvoiceLine.TrackId = Track.TrackId
INNER JOIN Genre
    ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY total_revenue DESC;

-- 06. Revenue Validation
SELECT
    (SELECT SUM(Invoice.Total) FROM Invoice) AS invoice_revenue,
    (SELECT SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity)
     FROM InvoiceLine) AS line_revenue;

-- 07. High-Value Invoices
SELECT
    COUNT(InvoiceId) AS high_value_invoices,
    SUM(Total) AS high_value_revenue
FROM Invoice
WHERE Invoice.Total > (
    SELECT AVG(Invoice.Total)
    FROM Invoice
);

-- 08. Top Customers
WITH customer_sales AS (
    SELECT
        Invoice.CustomerId,
        COUNT(Invoice.InvoiceId) AS total_invoices,
        SUM(Invoice.Total) AS total_spent
    FROM Invoice
    GROUP BY Invoice.CustomerId
)
SELECT
    Customer.FirstName,
    Customer.LastName,
    customer_sales.total_invoices,
    customer_sales.total_spent
FROM customer_sales
INNER JOIN Customer
    ON customer_sales.CustomerId = Customer.CustomerId
ORDER BY customer_sales.total_spent DESC;

-- 09. Yearly Sales Trend
WITH yearly_sales AS (
    SELECT
        strftime('%Y', InvoiceDate) AS sales_year,
        COUNT(InvoiceId) AS total_invoices,
        SUM(Total) AS total_revenue
    FROM Invoice
    GROUP BY sales_year
)
SELECT
    sales_year,
    total_invoices,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY sales_year
    ) AS previous_year_revenue
FROM yearly_sales
ORDER BY sales_year ASC;