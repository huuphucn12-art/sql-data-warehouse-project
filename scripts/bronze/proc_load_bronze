/*
=========================================
Load Data Into Bronze Layer
=========================================

Script's Purpose
	The script will create a stored procedure that will load data from 2 source files ('crm', 'erp') into Bronze's table

Parameters:
	None
	This stored procedure does not accept any parameters and does not return any values

Usage example:
	EXEC bronze.load_bronze


WARNING:
	If there is data in the same name table in the bronze layer, the procedure will truncate all data in that table 
	Caution: Ensure you have a backup file before running this script


*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN 
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME

	BEGIN TRY
		PRINT '=============================';
		PRINT 'Loading Bronze Layer';
		PRINT '=============================';


		PRINT '-----------------------------';
		PRINT 'Loading CRM Tables';
		PRINT '-----------------------------';
		SET @batch_start_time=GETDATE()	
		SET @start_time=GETDATE();

		PRINT '>>>Truncate table: bronze.crm_cust_info'
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT '>>>Inserting data into: bronze.crm_cust_info'
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_crm\cust_info.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'

		SET @start_time=GETDATE();
		PRINT '>>>Truncate table: bronze.crm_prd_info'
		TRUNCATE TABLE bronze.crm_prd_info;

		PRINT '>>>Inserting data into: bronze.crm_prd_info'
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_crm\prd_info.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'


		SET @start_time=GETDATE();
		PRINT '>>>Truncate table: bronze.crm_sales_details'
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT '>>>Inserting data into: bronze.crm_sales_details'
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_crm\sales_details.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'


		PRINT '-----------------------------';
		PRINT 'Loading ERP Tables';
		PRINT '-----------------------------';

		SET @start_time=GETDATE();
		PRINT '>>>Truncate table: bronze.erp_cust_az12'
		TRUNCATE TABLE bronze.erp_cust_az12;

		PRINT '>>>Inserting data into: bronze.erp_cust_az12'
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_erp\CUST_AZ12.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'


		SET @start_time=GETDATE();
		PRINT '>>>Truncate table: bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT '>>>Inserting data into: bronze.erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_erp\LOC_A101.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);

		SET @end_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'


		SET @start_time=GETDATE();
		PRINT '>>>Truncate table: bronze.erp_px_cat_g1v2'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT '>>>Inserting data into: bronze.erp_px_cat_g1v2'
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\huuph\Downloads\sql-data-warehouse-project-main\sql-data-warehouse-project-main\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH 
		(
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		SET @batch_end_time=GETDATE()
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(second,@start_time,@end_time) AS VARCHAR) + ' seconds';
		PRINT '----------------------------------------------'


		PRINT '>>Duration Procedure: '+ CAST(DATEDIFF(second,@batch_start_time,@batch_end_time) AS VARCHAR) + ' seconds';
	END TRY

	BEGIN CATCH
		PRINT '==========================================='
		PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message ' + ERROR_MESSAGE();
		PRINT 'Error Number ' + CAST(ERROR_NUMBER() AS VARCHAR);
		PRINT 'Error State ' + CAST(ERROR_STATE() AS VARCHAR);
		PRINT '==========================================='

	END CATCH
END

