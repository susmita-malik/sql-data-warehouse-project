/*
============================================================================
Quality checks
============================================================================
Script purpose:
    This scripts performs various quality checks for validate the data integrity,
    consistency  and accuracy of 'gold' layer. This checks ensure :
    -uniqueness of surrogate keys in the dimension table.
    -refrencial integrity between fact and dimension table
    -validation of relationships in the data model for analytical purpose.

Usage notes:
       -Run these checks after data loading silver layer.
       -Investigate and resolve any discrepancies found during the checks.
=============================================================================
*/

--===============================================================================
------Checking gold.dim _customer
--===============================================================================
--check for uniqueness of customer_key in gold dim_customer
--Expectation:  no result

SELECT
customer_key,
COUNT(*) AS duplicate_counts
FROM gold.dim_customer
GROUP BY customer_key
HAVING COUNT(*)>1;

--================================================================================
------Checking gold.dim _product
--===============================================================================
--check for uniqueness of product_key in gold dim_product
--Expectation:  no result

SELECT
product_key,
COUNT(*) AS duplicate_counts
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*)>1;

--================================================================================
------Checking gold.fact_sales
--===============================================================================
--check for data model connectivity between fact and dimension



SELECT 
*
FROM gold.fact_sales f
LEFT JOIN gold.dim_customer c
ON c.customer_key = f.customer_key
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE c.customer_key IS NULL OR p.product_key IS NULL
