-- =====================================================
-- 1. Data Import and Schema Inspection
-- =====================================================

-- 1.1 Inspect Monthly Table Schemas
-- Used INFORMATION_SCHEMA.COLUMNS to review column names
-- and data types across all 12 monthly tables.
-- This helped identify inconsistencies between tables.

SELECT
    table_name,
    column_name,
    data_type
FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
    column_name,
    table_name;
