/*
==============================================
Create Database and Schemas
==============================================

Script's Purpose:
	This script creates a new database named 'DataWarehouse', but after checking, it already exists
	If the database exits then drop that database, then create a new one
	Then, 3 schemas ('bronze', 'silver', 'gold') will be created

WARNING:
	If there is a database that has the same name 'DataWarehouse', then all data in that database will be dropped.
	Proceed with caution and ensure you have backups before running these scripts
*/
USE master;
GO


-- Drop and recreate a new database

IF EXISTS (SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
	DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse;

USE DataWarehouse;
GO


-- Create Schemas

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
