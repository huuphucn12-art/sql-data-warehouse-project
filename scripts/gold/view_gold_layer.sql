/*
======================================
Create Gold Layer
======================================

Script's Purpose:
	This script will create 3 table views by combining all relevant data in the silver layer 
	into 3 categorys (dim_customers, dim_products, fact_sales) for business analysis

*/


CREATE OR ALTER VIEW gold.dim_customers AS
SELECT 
	ROW_NUMBER() OVER(ORDER BY ci.cst_id) as customer_key,
	ci.cst_id as customer_id,
	ci.cst_key as customer_number,
	ci.cst_firstname as first_name,
	ci.cst_lastname as last_name,
	la.cntry as country,
	ci.cst_marital_status as marital_status,
	CASE
		WHEN ci.cst_gender='Unknown' AND ca.gen IN('Male', 'Female') THEN ca.gen
		WHEN ci.cst_gender!=ca.gen THEN ci.cst_gender
		ELSE ci.cst_gender
	END AS gender,
	ca.bdate as birthdate,
	ci.cst_create_date as create_date
FROM silver.crm_cust_info as ci
LEFT JOIN silver.erp_cust_az12 as ca
ON ci.cst_key=ca.cust_id
LEFT JOIN silver.erp_loc_a101 as la
ON ci.cst_key=la.cid
GO

CREATE or ALTER VIEW gold.dim_products AS 
SELECT 
	ROW_NUMBER() OVER(ORDER BY pi.prd_id) as product_key,
	pi.prd_id as product_id,
	pi.prd_key_sales as product_number,
	pi.prd_nm as name,
	pi.prd_key_cat as category_id,
	COALESCE(pc.cat,'Unknown') as category,
	COALESCE(pc.subcat,'Unknown') as subcategory,
	pi.prd_line as product_line,
	pi.prd_cost as cost,
	COALESCE(pc.maintenance,'Unknown') as maintenance,
	pi.prd_start_dt as start_date
FROM silver.crm_prd_info AS pi
LEFT JOIN silver.erp_px_cat_g1v2 as pc
ON pi.prd_key_cat=pc.id
GO

CREATE OR ALTER VIEW gold.fact_sales AS
SELECT 
	sd.sls_ord_num as order_number,
	dp.product_key,
	dc.customer_key,
	sd.sls_order_dt as order_date,
	sd.sls_ship_dt as ship_date,
	sd.sls_due_dt as due_date,
	sd.sls_sales as sales_amount,
	sd.sls_quantity as quantity,
	sd.sls_price as price
FROM silver.crm_sales_details as sd
LEFT JOIN gold.dim_products as dp
ON sd.sls_prd_key=dp.product_number
LEFT JOIN gold.dim_customers as dc
ON sd.sls_cust_id=dc.customer_id 
