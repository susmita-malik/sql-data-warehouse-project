/*
=================================================================
Ceate Database & Schemas
=================================================================
Script purpose : 
This scripts reate a new database named 'Datawarehouse' after checking if it already exists.
If the database, it is dropped and recreated . Additionally the scripts sets up three schemas within the database:
'bronze','silver' and 'gold'.

WARNING:
  Running htis script will drop the entire 'Datawarehouse' database if it exists.
  All the in the database willl be permanently deleted.proceed with caution 
  and ensure you have proper backups before running this script.
  */


  USE master;
  GO
--Drop and recreate the 'Datawarehouse' database
IF EXISTS ( SELECT 1 FROM sys.databases WHERE name = 'Datawarehouse')
BEGIN
ALTER DATABASE Datawarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE Datawarehouse;
END;
GO

--Create Database 'Data warehouse'

CREATE DATABASE Datawarehouse;
GO

USE Datawarehouse;
GO


--Create Schemas


CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
