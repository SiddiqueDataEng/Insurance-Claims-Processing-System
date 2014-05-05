/*
 * Insurance Claims Processing System
 * Project #24 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'ClaimsDB')
BEGIN
    ALTER DATABASE ClaimsDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ClaimsDB;
END
GO

CREATE DATABASE ClaimsDB
ON PRIMARY
(
    NAME = 'ClaimsDB_Data',
    FILENAME = 'C:\SQLData\ClaimsDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'ClaimsDB_Log',
    FILENAME = 'C:\SQLData\ClaimsDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE ClaimsDB SET RECOVERY SIMPLE;
ALTER DATABASE ClaimsDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE ClaimsDB;
GO

PRINT 'Database ClaimsDB created successfully';
PRINT 'Project: Insurance Claims Processing System';
PRINT 'Description: Claims lifecycle and approvals management';
GO
