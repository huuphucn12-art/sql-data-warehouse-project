/*
=========================================
Load Data Into Silver Layer
=========================================

Script's Purpose
	Transform and load data Bronze->Silver layer for CRM and ERP source
	Include: Data Cleansing, Standardization, Deduplication, Derived Columns.

Parameters:
	None
	This stored procedure does not accept any parameters and does not return any values

Usage:
	EXEC silver.load_silver


WARNING:
	If there is data in the same name table in the silver layer, the procedure will truncate all data in that table 
	Caution: Ensure bronze layer has been load successfully before running this script


*/




CREATE OR ALTER PROCEDURE silver.load_silver as
BEGIN 
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME

	BEGIN TRY
		SET @batch_start_time = GETDATE()
		PRINT'==================================';
		PRINT'>>Truncating silver.crm_cust_info';
		IF OBJECT_ID('silver.crm_cust_info','U') is not null
			DROP TABLE silver.crm_cust_info

		PRINT'>>Loading data into silver.crm_cust_info';
		SET @start_time =GETDATE();
		WITH cte_check_crm_cust_info as 
		(
			SELECT 
				cst_id,
				cst_key,
				TRIM(cst_firstname) AS cst_firstname,
				TRIM(cst_lastname) AS cst_lastname,

				CASE 
					WHEN UPPER(TRIM(cst_marital_status))='M' THEN 'Married'
					WHEN UPPER(TRIM(cst_marital_status))='S' THEN 'Single'
					ELSE 'Unknown'
				END cst_marital_status,


				CASE 
					WHEN UPPER(TRIM(cst_gndr))='M' THEN 'Male'
					WHEN UPPER(TRIM(cst_gndr))='F' THEN 'Female'
					ELSE 'Unknown'
				END cst_gender,
				cst_create_date,
				ROW_NUMBER() OVER(PARTITION BY cst_id ORDER BY cst_create_date DESC) AS rr
			FROM bronze.crm_cust_info
			WHERE cst_id is not null
		)
		SELECT 
			cst_id,cst_key,cst_firstname,cst_lastname,cst_marital_status,cst_gender,cst_create_date
		INTO silver.crm_cust_info
		FROM cte_check_crm_cust_info 
		WHERE rr=1;
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'


		-- clean crm_prd_info
		PRINT'==================================';
		PRINT'>>Truncating silver.crm_prd_info';
		IF OBJECT_ID('silver.crm_prd_info','U') is not null
			DROP TABLE silver.crm_prd_info


		PRINT'>>Loading data into silver.crm_prd_info';
		SET @start_time =GETDATE()
		SELECT 
			prd_id,
			TRIM(prd_key) as prd_key,
			REPLACE(LEFT(prd_key,5),'-','_') as prd_key_cat,
			SUBSTRING(prd_key,7,LEN(prd_key)-6) as prd_key_sales,
			TRIM(prd_nm) as prd_nm,
			ISNULL(prd_cost,0) AS prd_cost,
			CASE 
				WHEN UPPER(TRIM(prd_line))='R' THEN 'Road'
				WHEN UPPER(TRIM(prd_line))='M' THEN 'Mountain'
				WHEN UPPER(TRIM(prd_line))='S' THEN 'Other Sales'
				WHEN UPPER(TRIM(prd_line))='T' THEN 'Touring'
				ELSE 'Unknown'
			END as prd_line,
			prd_start_dt,
			prd_end_dt
		INTO silver.crm_prd_info
		FROM bronze.crm_prd_info
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'


		--clean crm_sales_details
		PRINT'==================================';
		PRINT'>>Truncating silver.crm_sales_details';
		IF OBJECT_ID('silver.crm_sales_details','U') is not null
			DROP TABLE silver.crm_sales_details


		PRINT'>>Loading data into silver.crm_sales_details';
		SET @start_time =GETDATE()
		SELECT 
			sls_ord_num,
			sls_prd_key,
			sls_cust_id,
			cast(CASE 
				WHEN LEN(sls_order_dt)!=8 THEN NULL
				ELSE sls_order_dt
			END as date) as sls_order_dt, 
			CAST(sls_ship_dt as date) AS sls_ship_dt,
			CAST(sls_due_dt AS DATE) as sls_due_dt,
			CASE 
				WHEN sls_sales is null or sls_sales<=0 THEN sls_quantity*sls_price
				ELSE sls_sales
			END as sls_sales,
			sls_quantity,
			CASE 
				WHEN sls_price is null THEN sls_sales/sls_quantity
				WHEN sls_price <0 THEN abs(sls_price)
				ELSE sls_price
			END	AS sls_price
		INTO silver.crm_sales_details
		FROM bronze.crm_sales_details
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'



		--clean erp_cust_az12
		PRINT'==================================';
		PRINT'>>Truncating silver.erp_cust_az12';
		IF OBJECT_ID('silver.erp_cust_az12','U') is not null
			DROP TABLE silver.erp_cust_az12


		PRINT'>>Loading data into silver.erp_cust_az12';
		SET @start_time =GETDATE()
		SELECT 
			cid,
			RIGHT(cid,10) as cust_id,
			CASE 
				WHEN bdate>GETDATE() THEN NULL 
				ELSE bdate
			END AS bdate,
			CASE 
				WHEN UPPER(TRIM(gen)) IN ('M', 'MALE')   THEN 'Male'
				WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
				ELSE 'Unknown'
			END gen
		INTO silver.erp_cust_az12
		FROM bronze.erp_cust_az12 
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'


		--clean erp_loc_a101
		PRINT'==================================';
		PRINT'>>Truncating silver.erp_loc_a101';
		IF OBJECT_ID('silver.erp_loc_a101','U') is not null
			DROP TABLE silver.erp_loc_a101

		PRINT'>>Loading data into silver.erp_loc_a101';
		SET @start_time =GETDATE()
		SELECT 
			REPLACE(cid,'-','') as cid,
			CASE 
				WHEN cntry='DE' THEN 'Germany'
				WHEN cntry='US' or cntry='USA' THEN 'United States'
				WHEN cntry is null or TRIM(cntry)='' THEN 'Unknown'
				ELSE cntry
			END AS cntry
		INTO silver.erp_loc_a101
		FROM bronze.erp_loc_a101
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'


		--clean erp_px_cat_g1v2
		PRINT'==================================';
		PRINT'>>Truncating silver.erp_px_cat_g1v2';
		IF OBJECT_ID('silver.erp_px_cat_g1v2','U') is not null
			DROP TABLE silver.erp_px_cat_g1v2

		PRINT'>>Loading data into silver.erp_px_cat_g1v2';
		SET @start_time =GETDATE()
		SELECT 
			id,
			cat,
			subcat,
			maintenance
		INTO silver.erp_px_cat_g1v2
		FROM bronze.erp_px_cat_g1v2
		SET @end_time =GETDATE()
		PRINT 'Total load: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS VARCHAR) +' seconds'
		PRINT'==================================';

		SET @batch_end_time=GETDATE()
		PRINT '>>> Total batch load: '+  CAST(DATEDIFF(SECOND,@batch_start_time,@batch_end_time) AS VARCHAR) +' seconds'


	END TRY

	BEGIN CATCH 
		PRINT '==========================================='
		PRINT 'ERROR OCCURRED DURING LOADING SILVER LAYER'
		PRINT 'Error Message ' + ERROR_MESSAGE();
		PRINT 'Error Number ' + CAST(ERROR_NUMBER() AS VARCHAR);
		PRINT 'Error State ' + CAST(ERROR_STATE() AS VARCHAR);
		PRINT '==========================================='
	END CATCH

END
