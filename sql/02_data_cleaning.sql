-- =====================================================
-- 1. Combine Monthly Tables
-- =====================================================

-- Combined all 12 monthly tables into one table using UNION ALL
-- Converted ride_id from INTEGER to STRING using CAST function for both October, November (2026) to maintain consistent data types.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_combined` AS

-- December 2025
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.december_2025`

UNION ALL

-- January 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.january_2026`

UNION ALL

-- February 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.february_2026`

UNION ALL

-- March 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.march_2026`

UNION ALL

-- April 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.april_2026`

UNION ALL

-- May 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.may_2026`

UNION ALL

-- June 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.june_2026`

UNION ALL

-- July 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.july_2026`

UNION ALL

-- August 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.august_2026`

UNION ALL

-- September 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.september_2026`

UNION ALL

-- October 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  CAST(ride_id AS STRING) AS ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.october_2026`

UNION ALL

-- November 2026
SELECT
  end_lat,
  end_lng,
  end_station_id,
  end_station_name,
  ended_at,
  member_casual,
  CAST(ride_id AS STRING) AS ride_id,
  rideable_type,
  start_lat,
  start_lng,
  start_station_id,
  start_station_name,
  started_at
FROM `cyclistic-bike-share-analysis0.cyclistic_data.november_2026`;

-- =====================================================
-- 3. Identify and Remove Duplicate Records
-- =====================================================

-- 3.1 Identify Duplicate Ride IDs

-- Identified ride IDs appearing more than once
-- in the combined dataset.

SELECT
  ride_id,
  COUNT(*) AS ride_count
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_combined`
GROUP BY
  ride_id
HAVING
  COUNT(*) > 1
ORDER BY
  ride_count DESC;


-- 3.2 Inspect Duplicate Records

-- Retrieved all records with duplicate ride IDs
-- to compare their values and verify whether
-- they were exact duplicates.

SELECT
  *
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_combined`
WHERE
  ride_id IN (
    SELECT
      ride_id
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_combined`
    GROUP BY
      ride_id
    HAVING
      COUNT(*) > 1
  )
ORDER BY
  ride_id;


-- 3.3 Remove Duplicate Records

-- Created a new table using SELECT DISTINCT
-- to remove 35 exact duplicate records.
-- Original combined table remains unchanged.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated` AS

SELECT DISTINCT
  *
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_combined`;

-- =====================================================
-- 4.1 Identify Values with Leading or Trailing Spaces
-- =====================================================

-- Identify affected start_station_name values and count occurrences.
SELECT
  'start_station_name' AS column_name,
  CONCAT('[', start_station_name, ']') AS affected_value,
  COUNT(*) AS occurrences
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  start_station_name != TRIM(start_station_name)
GROUP BY
  start_station_name

UNION ALL

-- Identify affected end_station_name values and count occurrences.
SELECT
  'end_station_name',
  CONCAT('[', end_station_name, ']'),
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  end_station_name != TRIM(end_station_name)
GROUP BY
  end_station_name

UNION ALL

-- Identify affected start_station_id values and count occurrences.
SELECT
  'start_station_id',
  CONCAT('[', start_station_id, ']'),
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  start_station_id != TRIM(start_station_id)
GROUP BY
  start_station_id

UNION ALL

-- Identify affected end_station_id values and count occurrences.
SELECT
  'end_station_id',
  CONCAT('[', end_station_id, ']'),
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  end_station_id != TRIM(end_station_id)
GROUP BY
  end_station_id

ORDER BY
  column_name,
  affected_value;

-- =====================================================
-- 4.2 Count Total Records with Extra Spaces
-- =====================================================

-- Count affected start_station_name records.
SELECT
  'start_station_name' AS column_name,
  COUNT(*) AS affected_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  start_station_name != TRIM(start_station_name)

UNION ALL

-- Count affected end_station_name records.
SELECT
  'end_station_name',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  end_station_name != TRIM(end_station_name)

UNION ALL

-- Count affected start_station_id records.
SELECT
  'start_station_id',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  start_station_id != TRIM(start_station_id)

UNION ALL

-- Count affected end_station_id records.
SELECT
  'end_station_id',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`
WHERE
  end_station_id != TRIM(end_station_id);

-- =====================================================
-- 4.3 Remove Leading and Trailing Spaces
-- =====================================================

-- Remove leading and trailing spaces from start_station_name.
-- Remove leading and trailing spaces from end_station_name.
-- Remove leading and trailing spaces from start_station_id.
-- Remove leading and trailing spaces from end_station_id.

-- Create a new cleaned table while preserving the
-- previous deduplicated dataset.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed` AS

SELECT
  * REPLACE (
    TRIM(start_station_name) AS start_station_name,
    TRIM(end_station_name) AS end_station_name,
    TRIM(start_station_id) AS start_station_id,
    TRIM(end_station_id) AS end_station_id
  )
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_deduplicated`;

-- =====================================================
-- 4.4 Verify Whitespace Cleaning
-- =====================================================

-- Confirm no leading or trailing spaces remain in start_station_name.
-- Confirm no leading or trailing spaces remain in end_station_name.
-- Confirm no leading or trailing spaces remain in start_station_id.
-- Confirm no leading or trailing spaces remain in end_station_id.

SELECT
  'start_station_name' AS column_name,
  COUNT(*) AS remaining_affected_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  start_station_name != TRIM(start_station_name)

UNION ALL

SELECT
  'end_station_name',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  end_station_name != TRIM(end_station_name)

UNION ALL

SELECT
  'start_station_id',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  start_station_id != TRIM(start_station_id)

UNION ALL

SELECT
  'end_station_id',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  end_station_id != TRIM(end_station_id);

-- =====================================================
-- 5.1 Identify Missing Values
-- =====================================================

-- Count NULL values in each column.

SELECT
  'end_lat' AS column_name,
  COUNTIF(end_lat IS NULL) AS missing_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'end_lng',
  COUNTIF(end_lng IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'end_station_id',
  COUNTIF(end_station_id IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'end_station_name',
  COUNTIF(end_station_name IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'ended_at',
  COUNTIF(ended_at IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'member_casual',
  COUNTIF(member_casual IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'ride_id',
  COUNTIF(ride_id IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'rideable_type',
  COUNTIF(rideable_type IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'start_lat',
  COUNTIF(start_lat IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'start_lng',
  COUNTIF(start_lng IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'start_station_id',
  COUNTIF(start_station_id IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'start_station_name',
  COUNTIF(start_station_name IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'started_at',
  COUNTIF(started_at IS NULL)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`;

-- Results identified missing values in station names, station IDs,
-- and ending coordinates, prompting further investigation 

-- =====================================================
-- 5.2 Compare Missing Station Names and IDs
-- =====================================================

-- Determine whether missing station names and IDs
-- occur together or independently.

SELECT
  COUNTIF(start_station_name IS NULL AND start_station_id IS NULL)
    AS start_both_missing,

  COUNTIF(start_station_name IS NULL AND start_station_id IS NOT NULL)
    AS start_name_missing,

  COUNTIF(start_station_name IS NOT NULL AND start_station_id IS NULL)
    AS start_id_missing,

  COUNTIF(end_station_name IS NULL AND end_station_id IS NULL)
    AS end_both_missing,

  COUNTIF(end_station_name IS NULL AND end_station_id IS NOT NULL)
    AS end_name_missing,

  COUNTIF(end_station_name IS NOT NULL AND end_station_id IS NULL)
    AS end_id_missing

FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`;

-- =====================================================
-- 6.1 Identify Invalid Timestamps
-- =====================================================

-- Find rides where the ending timestamp occurs before
-- the starting timestamp.

SELECT
  ride_id,
  started_at,
  ended_at,
  member_casual,
  rideable_type
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  ended_at < started_at
ORDER BY
  started_at;

-- Identified 249 records with invalid timestamp order.


-- =====================================================
-- 6.2 Exclude Records with Invalid Timestamps
-- =====================================================

-- Exclude the 249 records identified in query 6.1.
-- Create a new table while preserving the previous dataset.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated` AS

SELECT
  *
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`
WHERE
  ended_at >= started_at;


-- =====================================================
-- 6.3 Verify Record Count After Cleaning
-- =====================================================

-- Compare record counts before and after excluding
-- records with invalid timestamps.

SELECT
  'Before cleaning' AS dataset,
  COUNT(*) AS total_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_trimmed`

UNION ALL

SELECT
  'After cleaning',
  COUNT(*)
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`;

-- Confirmed 249 records were excluded.
-- Before cleaning: 6,386,282 records.
-- After cleaning: 6,386,033 records.


-- =====================================================
-- 6.4 Verify No Invalid Timestamps Remain
-- =====================================================

-- Check for any remaining rides where the ending
-- timestamp occurs before the starting timestamp.

SELECT
  COUNT(*) AS remaining_invalid_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
WHERE
  ended_at < started_at;

-- Confirmed 0 records with invalid timestamp order remain.

-- =====================================================
-- 7.1 Identify Unexpected Category Values
-- =====================================================

-- Inspect distinct rider and bike categories and count their occurrences
-- to identify any unexpected or inconsistent values.

-- Check rider categories.
SELECT
  member_casual,
  COUNT(*) AS occurrences
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
GROUP BY
  member_casual
ORDER BY
  occurrences DESC;

-- Results:
-- member: 4,118,024
-- casual: 2,268,009


-- Check bike categories.
SELECT
  rideable_type,
  COUNT(*) AS occurrences
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
GROUP BY
  rideable_type
ORDER BY
  occurrences DESC;

-- Results:
-- electric_bike: 4,632,711
-- classic_bike: 1,753,322

-- Confirmed all returned values were expected.
-- No unexpected category values were identified.

-- =====================================================
-- 8.1 Identify Inconsistent Starting Station ID and Name Pairings
-- =====================================================

-- Identify station IDs associated with more than one station name.
-- Include occurrence counts and average coordinates for investigation.

SELECT
  start_station_id,
  start_station_name,
  COUNT(*) AS occurrences,
  AVG(start_lat) AS start_lat,
  AVG(start_lng) AS start_lng
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
WHERE
  start_station_id IS NOT NULL
  AND start_station_name IS NOT NULL
GROUP BY
  start_station_id,
  start_station_name
HAVING
  start_station_id IN (
    SELECT
      start_station_id
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
    WHERE
      start_station_id IS NOT NULL
      AND start_station_name IS NOT NULL
    GROUP BY
      start_station_id
    HAVING
      COUNT(DISTINCT start_station_name) > 1
  )
ORDER BY
  start_station_id,
  occurrences DESC;

-- =====================================================
-- 8.2 Investigate Starting Station Name Inconsistencies
-- =====================================================

-- Compare station name variations, coordinates,
-- occurrence counts, and date ranges.

SELECT
  start_station_id,
  start_station_name,
  COUNT(*) AS occurrences,
  AVG(start_lat) AS avg_start_lat,
  AVG(start_lng) AS avg_start_lng,
  MIN(started_at) AS first_used,
  MAX(started_at) AS last_used
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
WHERE
  start_station_id IS NOT NULL
  AND start_station_name IS NOT NULL
  AND start_station_id IN (
    SELECT
      start_station_id
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
    WHERE
      start_station_id IS NOT NULL
      AND start_station_name IS NOT NULL
    GROUP BY
      start_station_id
    HAVING
      COUNT(DISTINCT start_station_name) > 1
  )
GROUP BY
  start_station_id,
  start_station_name
ORDER BY
  start_station_id,
  first_used;

-- =====================================================
-- 8.3 Standardize Confirmed Starting Station Names
-- =====================================================
-- Standardize confirmed outdated, inconsistent, or incorrectly formatted
-- starting station names using one consistent name per station ID.
--
-- NOTE:
-- This query contains only the confirmed mappings so far.
-- Additional mappings from the 107-row investigation must be reviewed
-- and added before this is considered the final standardization query.
--
-- CHI02371 and CHI02372 are intentionally left unchanged because their
-- numbered North Ave Beach Public Rack names may identify individual racks.
--
-- This process does not add or remove records.
-- The original validated dataset remains unchanged.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized` AS

SELECT
  * REPLACE (
    CASE
      -- Confirmed station name changes
      WHEN start_station_id = 'CHI00511'
        THEN 'Stony Island Ave & 57th St'

      WHEN start_station_id = 'CHI01859'
        THEN 'Kolin Ave & 26th St'

      WHEN start_station_id = 'CHI02101'
        THEN 'Riley O''Neil Memorial Station at City Hall'

      -- Formatting and spelling standardization
      WHEN start_station_id = 'CHI00825'
        THEN 'Ada St & 113th Pl'

      WHEN start_station_id = 'CHI01797'
        THEN 'St Louis Ave & 71st St'

      WHEN start_station_id = 'CHI01851'
        THEN 'St Louis Ave & 59th St'

      WHEN start_station_id = 'CHI02365'
        THEN 'North Ave Beach Pedestrian Bridge'

      WHEN start_station_id = 'CHI02366'
        THEN 'North Ave Beach'

      WHEN start_station_id = 'CHI02412'
        THEN 'Damen Ave & Rogers St'

      -- Remove extraneous suffixes and labels
      WHEN start_station_id = 'CHI00299'
        THEN 'Kingsbury St & Kinzie St'

      WHEN start_station_id = 'CHI00438'
        THEN 'Dearborn St & Adams St'

      WHEN start_station_id = 'CHI00878'
        THEN 'Morgan St & Lake St'

      WHEN start_station_id = 'CHI01744'
        THEN 'St Clair St & Erie St'

      WHEN start_station_id = 'CHI01837'
        THEN 'Lincoln Ave & Roscoe St'

      WHEN start_station_id = 'CHI01988'
        THEN 'Green St & Randolph St'

      WHEN start_station_id = 'CHI02022'
        THEN 'Bissell St & Armitage Ave'

      WHEN start_station_id = 'CHI02052'
        THEN 'Wilton Ave & Diversey Pkwy'

      WHEN start_station_id = 'CHI02175'
        THEN 'Dearborn St & Adams St'

      WHEN start_station_id = 'CHI01665'
        THEN 'Hastings St Depot'

      WHEN start_station_id = 'CHI02094'
        THEN 'Rockwell/Irving Park'

      WHEN start_station_id = 'CHI02428'
        THEN 'Lincolnwood Dr & Central St Overflow Corral'

      ELSE start_station_name
    END AS start_station_name
  )
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`;

-- =====================================================
-- 8.4 Verify Standardized Starting Station Names
-- =====================================================

-- Check whether any starting station IDs still have
-- more than one station name after standardization.

SELECT
  start_station_id,
  COUNT(DISTINCT start_station_name) AS distinct_station_names,
  STRING_AGG(DISTINCT start_station_name, ' | ') AS station_names
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
WHERE
  start_station_id IS NOT NULL
  AND start_station_name IS NOT NULL
GROUP BY
  start_station_id
HAVING
  COUNT(DISTINCT start_station_name) > 1
ORDER BY
  distinct_station_names DESC,
  start_station_id;

-- =====================================================
-- 8.5 Verify Record Count After Standardization
-- =====================================================

-- Confirm that station name standardization did not
-- add or remove any records.

SELECT
  COUNT(*) AS standardized_record_count
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`;

-- =====================================================
-- 8.6 Verify Starting Station Name Consistency
-- =====================================================

-- Check whether any starting station IDs still have
-- more than one station name after standardization.

SELECT
  start_station_id,
  COUNT(DISTINCT start_station_name) AS distinct_station_names,
  STRING_AGG(DISTINCT start_station_name, ' | ') AS station_names
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
WHERE
  start_station_id IS NOT NULL
  AND start_station_name IS NOT NULL
GROUP BY
  start_station_id
HAVING
  COUNT(DISTINCT start_station_name) > 1
ORDER BY
  distinct_station_names DESC,
  start_station_id;
