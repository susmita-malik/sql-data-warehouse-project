/*
============================================================================
Quality checks
============================================================================
Script purpose:
    This scripts performs various quality checks for data consistency,accuracy,
    and standarization across the 'silver' schemas.It includes checks for:
    -Null or duplicate primary keys.
    -Unwanted spaces in  strings fields.
    -Data standarization & consistency.
    -Invalid date ranges and orders.
    -Data consistency between related fields.

Usage notes:
       -Run these checks after data loading silver layer.
       -Investigate and resolve any discrepancies found during the checks.
=============================================================================
*/

--===============================================================================
------Checking silver.crm_cust_info
--===============================================================================
--check for nulls or duplicates in primary key
--Expectation:  no result

SELECT
cst_id,
COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*)>1 OR cst_id IS NULL

--Check for unwanted spaces
--Expectation: no result
SELECT
cst_firstname
FROM silver.crm_cust_info
WHERE cst_firstname !=TRIM(cst_firstname)

SELECT
cst_lastname
FROM silver.crm_cust_info
WHERE cst_lastname !=TRIM(cst_lastname)

SELECT
cst_gndr
FROM silver.crm_cust_info
WHERE cst_gndr !=TRIM(cst_gndr)

SELECT
cst_key
FROM silver.crm_cust_info
WHERE cst_key !=TRIM(cst_key)

--Data standarization & consistency

SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info

SELECT DISTINCT cst_material_status
FROM bronze.crm_cust_info

--===============================================================================
------Checking silver.crm_prd_info
--===============================================================================

--check for nulls or duplicates in primary key
--Expectation:  no result

SELECT
prd_id,
COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*)>1 OR prd_id IS NULL

--Check for unwanted spaces
--Expectation: no result
SELECT
prd_nm
FROM silver.crm_prd_info
WHERE prd_nm!=TRIM(prd_nm)

--check for nulls or negative numbers
--Expectation: No Results
SELECT
prd_cost
FROM silver.crm_prd_info
WHERE prd_cost <0 OR prd_cost IS NULL

--Data standarization & Consistency
SELECT DISTINCT
prd_line
FROM silver.crm_prd_info

--Check for invalid date orders
SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt <prd_start_dt

--===============================================================================
------Checking siler.crm_sales_details
--===============================================================================

--check for invalid dates

SELECT
sls_order_dt
FROM silver.crm_sales_details
WHERE sls_order_dt<=0

SELECT
sls_ship_dt
FROM silver.crm_sales_details
WHERE sls_ship_dt<=0

SELECT
sls_due_dt
FROM silver.crm_sales_details
WHERE sls_due_dt<=0

--check for invalid date orders

SELECT
*
FROM silver.crm_sales_details
WHERE sls_order_dt>sls_ship_dt OR sls_order_dt>sls_due_dt

--Check data consistency: Between sales,Quantity and Pricd
-->> Sales = Quantity * Price
-->> Values must not be Null , Zero or Negative.

SELECT DISTINCT
sls_sales,
sls_quantity,
sla_price
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity*sla_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sla_price IS NULL
OR sls_sales <=0 OR sls_quantity <=0 OR sla_price <=0

--===============================================================================
------Checking silver.erp_cust_az12
--===============================================================================

--Check the data
SELECT
*
FROM silver.erp_cust_az12
WHERE cid LIKE '%AW00011000%'

--Identify out of range date

SELECT DISTINCT
bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01' AND bdate > GETDATE()

--Data standarization & Consistency

SELECT DISTINCT gen
FROM silver.erp_cust_az12

--===============================================================================
------Checking silver.erp_loc_a101
--===============================================================================

--Data standarization & Consistency
SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry

--===============================================================================
------Checking silver.erp_px_cat_g1v2
--===============================================================================

--Chck for unwanted spaces

SELECT * FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance)

--Data standarization & Consistency
SELECT DISTINCT
cat,
subcat,
maintenance
FROM silver.erp_px_cat_g1v2
