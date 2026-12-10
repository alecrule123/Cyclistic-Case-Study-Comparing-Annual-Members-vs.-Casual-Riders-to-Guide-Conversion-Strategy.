-- Inspect column names and data types across all monthly tables

SELECT
  table_name,
  column_name,
  data_type
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
  column_name,
  table_name;
