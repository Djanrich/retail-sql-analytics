/*
File: 01_database_overview.sql
Purpose:
- Identify all tables available for analysis within the dbo schema
- Inspect column structure, data types, and nullability
- Establish familiarity with the database before performing analysis

Notes:
- No transformations are performed in this file
- Queries are read-only and intended for exploratory use only
*/
SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;

-- Objective: Inspect column structure, data types, and nullability
-- Purpose: Identify keys, dates, dimensions, and measures for analysis

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, ORDINAL_POSITION;