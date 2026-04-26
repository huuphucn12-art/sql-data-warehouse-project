/*
================================================
Create Bronze Layers
================================================

Script's Purpose:
	This script will drop tables that have the same name ('crm_cust_info, crm_prd_info, crm_sales_details, erp_cust_az12, erp_loc_a101, erp_px_cat_g1v2')
	Then it will create the table with the name in the bronze layer
WARNING:
	If there is a table's name ('crm_cust_info, crm_prd_info, crm_sales_details, erp_cust_az12, erp_loc_a101, erp_px_cat_g1v2'), 
	ALL data of this table will be DROPPED
	Caution: Ensure you have a backup before running this script
*/


IF OBJECT_ID('bronze.crm_cust_info','U') is not null
	DROP TABLE bronze.crm_cust_info;
CREATE TABLE bronze.crm_cust_info
(
	cst_id INT,
	cst_key VARCHAR(50),
	cst_firstname VARCHAR(50),
	cst_lastname VARCHAR(50),
	cst_marital_status VARCHAR(10),
	cst_gndr VARCHAR(50),
	cst_create_date DATE 
);

IF OBJECT_ID('bronze.crm_prd_info','U') is not null
	DROP TABLE bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info
(
	prd_id INT,
	prd_key VARCHAR(50),
	prd_nm VARCHAR(50),
	prd_cost INT,
	prd_line VARCHAR(50),
	prd_start_dt DATE,
	prd_end_dt DATE
);

IF OBJECT_ID('bronze.crm_sales_details','U') is not null
	DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details
(
	sls_ord_num VARCHAR(50),
	sls_prd_key VARCHAR(50),
	sls_cust_id INT,
	sls_order_dt VARCHAR(50),
	sls_ship_dt VARCHAR(50),
	sls_due_dt VARCHAR(50),
	sls_sales INT,
	sls_quantity INT,
	sls_price INT
);

IF OBJECT_ID('bronze.erp_cust_az12','U') is not null
	DROP TABLE bronze.erp_cust_az12;
CREATE TABLE bronze.erp_cust_az12
(
	cid VARCHAR(50),
	bdate DATE,
	gen VARCHAR(10)
);
IF OBJECT_ID('bronze.erp_loc_a101','U') is not null
	DROP TABLE bronze.erp_loc_a101;
CREATE TABLE bronze.erp_loc_a101
(
	cid VARCHAR(50),
	cntry VARCHAR(50)
);

IF OBJECT_ID('bronze.erp_px_cat_g1v2','U') is not null
	DROP TABLE bronze.erp_px_cat_g1v2 ;
CREATE TABLE bronze.erp_px_cat_g1v2 
(
	id VARCHAR(50),
	cat VARCHAR(50),
	subcat VARCHAR(50),
	maintenance VARCHAR(10)
);
