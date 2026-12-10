-- =====================================================
-- 01_DATA_IMPORT.SQL
-- Cyclistic Bike-Share Analysis
-- =====================================================

-- PURPOSE:
-- Inspect the column names and data types across all
-- 12 monthly tables to identify schema inconsistencies.


-- =====================================================
-- 1. SCHEMA INSPECTION
-- =====================================================

SELECT
    table_name,
    column_name,
    data_type
FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
    column_name,
    table_name;
