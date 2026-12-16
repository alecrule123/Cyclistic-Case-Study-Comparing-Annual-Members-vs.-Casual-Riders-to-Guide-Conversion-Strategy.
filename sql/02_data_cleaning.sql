-- NOTE:
-- Queries are organized by data-cleaning topic and documented
-- in the order of the cleaning sections. Some follow-up queries
-- were performed after later tables were created. Run individual
-- sections only after their referenced tables are available.

-- =====================================================
-- 1. Inspect Monthly Table Schemas
-- =====================================================

-- Inspected the schemas of all 12 monthly tables using
-- INFORMATION_SCHEMA.COLUMNS to compare column names and data types.
-- Identified an inconsistent data type for ride_id in October
-- and November 2026, where it was imported as INTEGER instead
-- of STRING.

SELECT
  table_name,
  column_name,
  data_type
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
  column_name,
  table_name;

-- =====================================================
-- 2. Combine Monthly Tables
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
-- 5.3 Check Usability of Records with Missing Station Information
-- =====================================================

-- Check whether records with missing station information
-- still contain the fields needed for the primary analysis.

SELECT
  COUNT(*) AS total_records,

  COUNTIF(
    start_station_name IS NULL
    OR start_station_id IS NULL
    OR end_station_name IS NULL
    OR end_station_id IS NULL
  ) AS records_with_missing_station_information,

  COUNTIF(
    (
      start_station_name IS NULL
      OR start_station_id IS NULL
      OR end_station_name IS NULL
      OR end_station_id IS NULL
    )
    AND started_at IS NOT NULL
    AND ended_at IS NOT NULL
  ) AS records_with_missing_station_information_and_valid_timestamps,

  COUNTIF(
    (
      start_station_name IS NULL
      OR start_station_id IS NULL
      OR end_station_name IS NULL
      OR end_station_id IS NULL
    )
    AND started_at IS NOT NULL
    AND ended_at IS NOT NULL
    AND member_casual IS NOT NULL
  ) AS records_also_with_valid_rider_category

FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`;

-- =====================================================
-- 5.4 Investigate Records with Missing Ending Coordinates
-- =====================================================

-- Check whether records with missing ending coordinates
-- retain ending station information and primary analysis fields.

SELECT
  COUNT(*) AS total_records,

  COUNTIF(
    end_lat IS NULL
    OR end_lng IS NULL
  ) AS records_with_missing_ending_coordinates,

  COUNTIF(
    end_lat IS NULL
    AND end_lng IS NULL
  ) AS records_missing_both_coordinates,

  COUNTIF(
    (end_lat IS NULL OR end_lng IS NULL)
    AND end_station_name IS NOT NULL
    AND end_station_id IS NOT NULL
  ) AS records_with_ending_station_information,

  COUNTIF(
    (end_lat IS NULL OR end_lng IS NULL)
    AND started_at IS NOT NULL
    AND ended_at IS NOT NULL
    AND member_casual IS NOT NULL
  ) AS records_with_primary_analysis_fields

FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`;

-- =====================================================
-- 5.5 Final Missing Value Verification
-- =====================================================

-- Count NULL values in every column of the final standardized dataset.

SELECT
  COUNTIF(end_lat IS NULL) AS missing_end_lat,
  COUNTIF(end_lng IS NULL) AS missing_end_lng,
  COUNTIF(end_station_id IS NULL) AS missing_end_station_id,
  COUNTIF(end_station_name IS NULL) AS missing_end_station_name,
  COUNTIF(ended_at IS NULL) AS missing_ended_at,
  COUNTIF(member_casual IS NULL) AS missing_member_casual,
  COUNTIF(ride_id IS NULL) AS missing_ride_id,
  COUNTIF(rideable_type IS NULL) AS missing_rideable_type,
  COUNTIF(start_lat IS NULL) AS missing_start_lat,
  COUNTIF(start_lng IS NULL) AS missing_start_lng,
  COUNTIF(start_station_id IS NULL) AS missing_start_station_id,
  COUNTIF(start_station_name IS NULL) AS missing_start_station_name,
  COUNTIF(started_at IS NULL) AS missing_started_at
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`;

-- =====================================================
-- 5.6 Count Unique Records with Missing Values
-- =====================================================

-- Count each record only once, even if multiple columns contain NULL values.

SELECT
  COUNTIF(
    end_lat IS NULL
    OR end_lng IS NULL
    OR end_station_id IS NULL
    OR end_station_name IS NULL
    OR start_station_id IS NULL
    OR start_station_name IS NULL
  ) AS records_with_missing_values
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`;

-- =====================================================
-- Later Follow-Up Review of Missing Station Information
-- =====================================================

-- Revisited missing station information to determine whether
-- missing ending station IDs could be recovered using existing
-- station name and ID relationships (Completed after Step 9).


-- =====================================================
-- 5.7 Investigate Missing Ending Station IDs
-- =====================================================

-- Check whether ending station names with missing IDs
-- consistently correspond to one known station ID.

WITH station_id_lookup AS (
  SELECT
    end_station_name,
    COUNT(DISTINCT end_station_id) AS known_id_count,
    STRING_AGG(DISTINCT end_station_id, ', ') AS known_station_ids
  FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`
  WHERE
    end_station_name IS NOT NULL
    AND end_station_id IS NOT NULL
  GROUP BY
    end_station_name
),

missing_ids AS (
  SELECT
    end_station_name,
    COUNT(*) AS missing_id_records
  FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`
  WHERE
    end_station_name IS NOT NULL
    AND end_station_id IS NULL
  GROUP BY
    end_station_name
)

SELECT
  missing_ids.end_station_name,
  missing_ids.missing_id_records,
  COALESCE(station_id_lookup.known_id_count, 0) AS known_id_count,
  station_id_lookup.known_station_ids
FROM
  missing_ids
LEFT JOIN
  station_id_lookup
ON
  missing_ids.end_station_name = station_id_lookup.end_station_name
ORDER BY
  missing_ids.missing_id_records DESC;


-- =====================================================
-- 5.8 Fill Missing Ending Station IDs
-- =====================================================

-- Fill missing ending station IDs using verified station name-to-ID matches.
-- Only use station names that correspond to exactly one known station ID.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final` AS

WITH station_id_lookup AS (
  SELECT
    end_station_name,
    ANY_VALUE(end_station_id) AS known_station_id
  FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`
  WHERE
    end_station_name IS NOT NULL
    AND end_station_id IS NOT NULL
  GROUP BY
    end_station_name
  HAVING
    COUNT(DISTINCT end_station_id) = 1
)

SELECT
  trips.* REPLACE (
    COALESCE(
      trips.end_station_id,
      station_id_lookup.known_station_id
    ) AS end_station_id
  )
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized` AS trips
LEFT JOIN
  station_id_lookup
ON
  trips.end_station_name = station_id_lookup.end_station_name
  AND trips.end_station_id IS NULL;


-- =====================================================
-- 5.9 Verify Recovered Ending Station IDs
-- =====================================================

-- Confirm the missing ending station IDs were filled.

SELECT
  COUNTIF(end_station_id IS NULL) AS remaining_missing_ending_ids,
  COUNTIF(end_station_name IS NOT NULL AND end_station_id IS NOT NULL) AS records_with_both_ending_fields
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 5.10 Verify Record Count After Recovering Ending Station IDs
-- =====================================================

-- Confirm filling missing ending station IDs did not change the record count.

SELECT
  COUNT(*) AS final_record_count
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 5.11 Final Unique Record Count with Missing Values
-- =====================================================

-- Count records containing at least one NULL value
-- after recovering the missing ending station IDs.

SELECT
  COUNTIF(
    start_station_name IS NULL
    OR start_station_id IS NULL
    OR end_station_name IS NULL
    OR end_station_id IS NULL
    OR end_lat IS NULL
    OR end_lng IS NULL
  ) AS records_with_missing_values
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;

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
-- 8.3 Standardize Starting Station Names
-- =====================================================

-- Apply the approved station name corrections.
-- Use the validated dataset as the source.
-- Preserve all records and other column values.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized` AS

SELECT
  * REPLACE (
    CASE
      -- Confirmed station name changes
      WHEN start_station_id = 'CHI00226'
        THEN 'Wilton Ave & Diversey Pkwy'

      WHEN start_station_id = 'CHI00295'
        THEN 'Wells St & Ohio St'

      WHEN start_station_id = 'CHI00382'
        THEN 'Southport Ave & Diversey Pkwy'

      WHEN start_station_id = 'CHI00472'
        THEN 'Leavitt St & Argyle'

      WHEN start_station_id = 'CHI00511'
        THEN 'Stony Island Ave & 57th St'

      WHEN start_station_id = 'CHI00632'
        THEN 'North Branch St & Haines St'

      WHEN start_station_id = 'CHI00752'
        THEN 'Sheridan Rd & Loyola Ave'

      WHEN start_station_id = 'CHI01755'
        THEN 'Kostner Ave & 87th St'

      WHEN start_station_id = 'CHI01783'
        THEN 'Meade Ave & Belmont Ave'

      WHEN start_station_id = 'CHI02025'
        THEN 'Michigan Ave & 9th St'

      WHEN start_station_id = 'CHI02044'
        THEN 'Robert Crown Community Center'

      WHEN start_station_id = 'CHI02046'
        THEN 'Divvy Stations Warehouse'

      WHEN start_station_id = 'CHI02086'
        THEN 'Richmond St & Bloomingdale Ave'

      WHEN start_station_id = 'CHI02173'
        THEN 'Clark St & Madison St'

      WHEN start_station_id = 'CHI02330'
        THEN 'Museum Campus Metra Station'

      -- Formatting and spelling standardization
      WHEN start_station_id = 'CHI00299'
        THEN 'Kingsbury St & Kinzie St'

      WHEN start_station_id = 'CHI00438'
        THEN 'Dearborn St & Adams St'

      WHEN start_station_id = 'CHI00624'
        THEN 'Damen Ave & Coulter St'

      WHEN start_station_id = 'CHI00825'
        THEN 'Ada St & 113th Pl'

      WHEN start_station_id = 'CHI00833'
        THEN 'N Paulina St & Lincoln Ave'

      WHEN start_station_id = 'CHI00943'
        THEN 'N Whipple St & Irving Park Rd'

      WHEN start_station_id = 'CHI01744'
        THEN 'St Clair St & Erie St'

      WHEN start_station_id = 'CHI01797'
        THEN 'St Louis Ave & 71st St'

      WHEN start_station_id = 'CHI01851'
        THEN 'St Louis Ave & 59th St'

      WHEN start_station_id = 'CHI01859'
        THEN 'Kolin Ave & 26th St'

      WHEN start_station_id = 'CHI02412'
        THEN 'Damen Ave & Rogers St'

      -- Remove extraneous suffixes and labels
      WHEN start_station_id = 'CHI00806'
        THEN 'W Washington Blvd & N Peoria St'

      WHEN start_station_id = 'CHI00808'
        THEN 'N Carpenter St & W Lake St'

      WHEN start_station_id = 'CHI00816'
        THEN 'Hubbard St Depot'

      WHEN start_station_id = 'CHI00822'
        THEN 'Ping Tom Park East'

      WHEN start_station_id = 'CHI00834'
        THEN 'N Southport Ave & W Newport Ave'

      WHEN start_station_id = 'CHI00836'
        THEN 'W Armitage Ave & N Sheffield Ave'

      WHEN start_station_id = 'CHI00878'
        THEN 'Morgan St & Lake St'

      WHEN start_station_id = 'CHI00882'
        THEN 'N Damen Ave & W Chicago Ave'

      WHEN start_station_id = 'CHI01665'
        THEN 'Hastings St Depot'

      WHEN start_station_id = 'CHI01837'
        THEN 'Lincoln Ave & Roscoe St'

      WHEN start_station_id = 'CHI01988'
        THEN 'Green St & Randolph St'

      WHEN start_station_id = 'CHI02022'
        THEN 'Bissell St & Armitage Ave'

      WHEN start_station_id = 'CHI02052'
        THEN 'Wilton Ave & Diversey Pkwy'

      WHEN start_station_id = 'CHI02094'
        THEN 'Rockwell/Irving Park'

      WHEN start_station_id = 'CHI02101'
        THEN "Riley O'Neil Memorial Station at City Hall"

      WHEN start_station_id = 'CHI02175'
        THEN 'Dearborn St & Adams St'

      WHEN start_station_id = 'CHI02365'
        THEN 'North Ave Beach Pedestrian Bridge'

      WHEN start_station_id = 'CHI02366'
        THEN 'North Ave Beach'

      WHEN start_station_id = 'CHI02428'
        THEN 'Lincolnwood Dr & Central St Overflow Corral'

      -- Correct approved individual station variations
      WHEN start_station_id = 'CHI01757'
        THEN 'Springfield Ave & 80th St'

      WHEN start_station_id = 'CHI02170'
        THEN 'Kenwood Ave & 57th St'

      -- Combine the two Orrington name variations.
      -- Preserve Dodge Ave & Mulford St as a separate location.
      WHEN start_station_id = 'CHI00798'
        AND start_station_name = 'Orrington & Clark'
        THEN 'Orrington Ave & Clark St'

      ELSE start_station_name
    END AS start_station_name
  )
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`;

-- =====================================================
-- 8.4 Verify Starting Station Name Standardization
-- =====================================================

-- Check whether any of the original station name variations
-- targeted for standardization remain in the new table.

SELECT
  start_station_id,
  start_station_name,
  COUNT(*) AS occurrences
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
WHERE
  (start_station_id = 'CHI00226'
    AND start_station_name = '[Archived] Wilton Ave & Diversey Pkwy')

  OR (start_station_id = 'CHI00295'
    AND start_station_name = 'Dearborn St & Erie St')

  OR (start_station_id = 'CHI00299'
    AND start_station_name = 'Kingsbury St & Kinzie St 1')

  OR (start_station_id = 'CHI00382'
    AND start_station_name = 'Greenview Ave & Diversey Pkwy')

  OR (start_station_id = 'CHI00438'
    AND start_station_name = 'Dearborn St & Adams St 1')

  OR (start_station_id = 'CHI00472'
    AND start_station_name = 'Leavitt St & Lawrence Ave')

  OR (start_station_id = 'CHI00511'
    AND start_station_name = 'Lake Park Ave & 56th St')

  OR (start_station_id = 'CHI00624'
    AND start_station_name = 'Damen Ave/Coulter St')

  OR (start_station_id = 'CHI00632'
    AND start_station_name = 'Halsted St & North Branch St')

  OR (start_station_id = 'CHI00752'
    AND start_station_name = 'Sheridan Rd & Arthur Ave')

  OR (start_station_id = 'CHI00798'
    AND start_station_name = 'Orrington & Clark')

  OR (start_station_id = 'CHI00806'
    AND start_station_name = 'Washington Blvd & Peoria St Public Rack')

  OR (start_station_id = 'CHI00808'
    AND start_station_name = 'Carpenter St & Lake St Public Rack')

  OR (start_station_id = 'CHI00816'
    AND start_station_name = 'Hubbard St Depot Public Rack')

  OR (start_station_id = 'CHI00822'
    AND start_station_name = 'Ping Tom Park East Public Rack')

  OR (start_station_id = 'CHI00825'
    AND start_station_name = 'Ada St & 113th Place')

  OR (start_station_id = 'CHI00833'
    AND start_station_name = 'Paulina St & Lincoln Ave Public Rack')

  OR (start_station_id = 'CHI00834'
    AND start_station_name = 'Southport Ave & Newport Ave Public Rack')

  OR (start_station_id = 'CHI00836'
    AND start_station_name = 'Sheffield Ave & Armitage Ave Public Rack')

  OR (start_station_id = 'CHI00878'
    AND start_station_name = 'Morgan St & Lake St*')

  OR (start_station_id = 'CHI00882'
    AND start_station_name = 'Damen Ave & Chicago Ave Public Rack')

  OR (start_station_id = 'CHI00943'
    AND start_station_name = 'Whipple/Irving Park')

  OR (start_station_id = 'CHI01665'
    AND start_station_name = 'Hastings St Depot Public Rack')

  OR (start_station_id = 'CHI01744'
    AND start_station_name = 'St. Clair St & Erie St 1')

  OR (start_station_id = 'CHI01755'
    AND start_station_name IN (
      'Kildare Ave & 85th St (Kostner Ave & 87th St TEMPORARY)',
      'Kildare Ave & 85th St',
      'Kostner & 87th'
    ))

  OR (start_station_id = 'CHI01757'
    AND start_station_name = 'Springfield Ave & 81st PL')

  OR (start_station_id = 'CHI01783'
    AND start_station_name IN (
      'Marmora Ave & Belmont Ave',
      'Marmora Ave & Belmont Ave (temporary)'
    ))

  OR (start_station_id = 'CHI01797'
    AND start_station_name = 'St. Louis & 71st St')

  OR (start_station_id = 'CHI01837'
    AND start_station_name = 'Lincoln Ave & Roscoe St*')

  OR (start_station_id = 'CHI01851'
    AND start_station_name = 'St. Louis Ave & 59th St')

  OR (start_station_id = 'CHI01859'
    AND start_station_name = 'Kildare Ave & 26th St')

  OR (start_station_id = 'CHI01988'
    AND start_station_name = 'Green St & Randolph St*')

  OR (start_station_id = 'CHI02022'
    AND start_station_name = 'Bissell St & Armitage Ave*')

  OR (start_station_id = 'CHI02025'
    AND start_station_name = 'Michigan Ave & 11th St')

  OR (start_station_id = 'CHI02044'
    AND start_station_name = 'Dodge Ave & Main St')

  OR (start_station_id = 'CHI02046'
    AND start_station_name = 'SCOOTERS CLASSIC - 2132 W Hubbard ST')

  OR (start_station_id = 'CHI02052'
    AND start_station_name = 'Wilton Ave & Diversey Pkwy*')

  OR (start_station_id = 'CHI02086'
    AND start_station_name = 'Francisco Ave & Bloomingdale Ave')

  OR (start_station_id = 'CHI02094'
    AND start_station_name = 'Rockwell/Irving Park Corral')

  OR (start_station_id = 'CHI02101'
    AND start_station_name = 'LaSalle St & Washington St')

  OR (start_station_id = 'CHI02170'
    AND start_station_name = 'Lake Park Ave & 56th St (temp location)')

  OR (start_station_id = 'CHI02173'
    AND start_station_name = 'Clark St & Washington St')

  OR (start_station_id = 'CHI02175'
    AND start_station_name = 'Dearborn St & Adams St 2')

  OR (start_station_id = 'CHI02330'
    AND start_station_name = '11th St Ped Bridge')

  OR (start_station_id = 'CHI02412'
    AND start_station_name = 'Damen Ave & Rodgers St')

  OR (start_station_id = 'CHI02428'
    AND start_station_name = 'Lincolnwood Dr & Central St Overflow Ebike Corral')

GROUP BY
  start_station_id,
  start_station_name
ORDER BY
  start_station_id,
  start_station_name;

-- =====================================================
-- 8.5 Verify Record Count After Starting Station Standardization
-- =====================================================

-- Confirm starting station name standardization did not add or remove records.

WITH record_counts AS (
  SELECT
    (SELECT
      COUNT(*)
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_validated`
    ) AS before_count,

    (SELECT
      COUNT(*)
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
    ) AS after_count
)

SELECT
  before_count,
  after_count,
  after_count - before_count AS record_difference
FROM
  record_counts;

-- =====================================================
-- 9.1 Identify Inconsistent Ending Station ID and Name Pairings
-- =====================================================

-- Identify station IDs associated with more than one station name.
-- Include occurrence counts and average coordinates for investigation.

SELECT
  end_station_id,
  end_station_name,
  COUNT(*) AS occurrences,
  AVG(end_lat) AS end_lat,
  AVG(end_lng) AS end_lng
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
WHERE
  end_station_id IS NOT NULL
  AND end_station_name IS NOT NULL
GROUP BY
  end_station_id,
  end_station_name
HAVING
  end_station_id IN (
    SELECT
      end_station_id
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
    WHERE
      end_station_id IS NOT NULL
      AND end_station_name IS NOT NULL
    GROUP BY
      end_station_id
    HAVING
      COUNT(DISTINCT end_station_name) > 1
  )
ORDER BY
  end_station_id,
  occurrences DESC;


-- =====================================================
-- 9.2 Compare Ending Station Name Variations
-- =====================================================

-- Compare occurrence counts, average coordinates, and date ranges
-- for ending station IDs associated with multiple names.

SELECT
  end_station_id,
  end_station_name,
  COUNT(*) AS occurrences,
  AVG(end_lat) AS average_end_lat,
  AVG(end_lng) AS average_end_lng,
  MIN(ended_at) AS first_used,
  MAX(ended_at) AS last_used
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
WHERE
  end_station_id IS NOT NULL
  AND end_station_name IS NOT NULL
  AND end_station_id IN (
    SELECT
      end_station_id
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
    WHERE
      end_station_id IS NOT NULL
      AND end_station_name IS NOT NULL
    GROUP BY
      end_station_id
    HAVING
      COUNT(DISTINCT end_station_name) > 1
  )
GROUP BY
  end_station_id,
  end_station_name
ORDER BY
  end_station_id,
  occurrences DESC;


-- =====================================================
-- 9.3 Standardize Ending Station Names
-- =====================================================

-- Standardize approved ending station names using station IDs.
-- Preserve previously investigated exceptions and distinct locations.
-- Create a new table containing both standardized starting and ending station names.

CREATE OR REPLACE TABLE
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized` AS

SELECT
  * REPLACE (
    CASE
      WHEN end_station_id = 'CHI00226'
        THEN 'Wilton Ave & Diversey Pkwy'

      WHEN end_station_id = 'CHI00295'
        THEN 'Wells St & Ohio St'

      WHEN end_station_id = 'CHI00299'
        THEN 'Kingsbury St & Kinzie St'

      WHEN end_station_id = 'CHI00382'
        THEN 'Southport Ave & Diversey Pkwy'

      WHEN end_station_id = 'CHI00438'
        THEN 'Dearborn St & Adams St'

      WHEN end_station_id = 'CHI00472'
        THEN 'Leavitt St & Argyle'

      WHEN end_station_id = 'CHI00511'
        THEN 'Stony Island Ave & 57th St'

      WHEN end_station_id = 'CHI00624'
        THEN 'Damen Ave & Coulter St'

      WHEN end_station_id = 'CHI00632'
        THEN 'North Branch St & Haines St'

      WHEN end_station_id = 'CHI00752'
        THEN 'Sheridan Rd & Loyola Ave'

      WHEN end_station_id = 'CHI00798'
        AND end_station_name = 'Orrington & Clark'
        THEN 'Orrington Ave & Clark St'

      WHEN end_station_id = 'CHI00806'
        THEN 'W Washington Blvd & N Peoria St'

      WHEN end_station_id = 'CHI00808'
        THEN 'N Carpenter St & W Lake St'

      WHEN end_station_id = 'CHI00816'
        THEN 'Hubbard St Depot'

      WHEN end_station_id = 'CHI00822'
        THEN 'Ping Tom Park East'

      WHEN end_station_id = 'CHI00825'
        THEN 'Ada St & 113th Pl'

      WHEN end_station_id = 'CHI00833'
        THEN 'N Paulina St & Lincoln Ave'

      WHEN end_station_id = 'CHI00834'
        THEN 'N Southport Ave & W Newport Ave'

      WHEN end_station_id = 'CHI00836'
        THEN 'W Armitage Ave & N Sheffield Ave'

      WHEN end_station_id = 'CHI00878'
        THEN 'Morgan St & Lake St'

      WHEN end_station_id = 'CHI00882'
        THEN 'N Damen Ave & W Chicago Ave'

      WHEN end_station_id = 'CHI00943'
        THEN 'N Whipple St & Irving Park Rd'

      WHEN end_station_id = 'CHI01665'
        THEN 'Hastings St Depot'

      WHEN end_station_id = 'CHI01744'
        THEN 'St Clair St & Erie St'

      WHEN end_station_id = 'CHI01755'
        THEN 'Kostner Ave & 87th St'

      WHEN end_station_id = 'CHI01757'
        THEN 'Springfield Ave & 80th St'

      WHEN end_station_id = 'CHI01783'
        THEN 'Meade Ave & Belmont Ave'

      WHEN end_station_id = 'CHI01797'
        THEN 'St Louis Ave & 71st St'

      WHEN end_station_id = 'CHI01837'
        THEN 'Lincoln Ave & Roscoe St'

      WHEN end_station_id = 'CHI01851'
        THEN 'St Louis Ave & 59th St'

      WHEN end_station_id = 'CHI01859'
        THEN 'Kolin Ave & 26th St'

      WHEN end_station_id = 'CHI01988'
        THEN 'Green St & Randolph St'

      WHEN end_station_id = 'CHI02022'
        THEN 'Bissell St & Armitage Ave'

      WHEN end_station_id = 'CHI02025'
        THEN 'Michigan Ave & 9th St'

      WHEN end_station_id = 'CHI02044'
        THEN 'Robert Crown Community Center'

      WHEN end_station_id = 'CHI02046'
        THEN 'Divvy Stations Warehouse'

      WHEN end_station_id = 'CHI02052'
        THEN 'Wilton Ave & Diversey Pkwy'

      WHEN end_station_id = 'CHI02086'
        THEN 'Richmond St & Bloomingdale Ave'

      WHEN end_station_id = 'CHI02094'
        THEN 'Rockwell/Irving Park'

      WHEN end_station_id = 'CHI02101'
        THEN "Riley O'Neil Memorial Station at City Hall"

      WHEN end_station_id = 'CHI02170'
        THEN 'Kenwood Ave & 57th St'

      WHEN end_station_id = 'CHI02173'
        THEN 'Clark St & Madison St'

      WHEN end_station_id = 'CHI02175'
        THEN 'Dearborn St & Adams St'

      WHEN end_station_id = 'CHI02197'
        AND end_station_name = 'Cottage Grove Ave & 115th St'
        THEN 'Front Ave & 115th St'

      WHEN end_station_id = 'CHI02365'
        THEN 'North Ave Beach Pedestrian Bridge'

      WHEN end_station_id = 'CHI02366'
        THEN 'North Ave Beach'

      WHEN end_station_id = 'CHI02412'
        THEN 'Damen Ave & Rogers St'

      ELSE end_station_name
    END AS end_station_name
  )
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`;


-- =====================================================
-- 9.4 Verify Ending Station Name Standardization
-- =====================================================

-- Check whether any targeted ending station name variations remain.

SELECT
  end_station_id,
  end_station_name,
  COUNT(*) AS remaining_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`
WHERE
  (end_station_id = 'CHI00226'
    AND end_station_name = '[Archived] Wilton Ave & Diversey Pkwy')

  OR (end_station_id = 'CHI00295'
    AND end_station_name != 'Wells St & Ohio St')

  OR (end_station_id = 'CHI00299'
    AND end_station_name != 'Kingsbury St & Kinzie St')

  OR (end_station_id = 'CHI00382'
    AND end_station_name != 'Southport Ave & Diversey Pkwy')

  OR (end_station_id = 'CHI00438'
    AND end_station_name != 'Dearborn St & Adams St')

  OR (end_station_id = 'CHI00472'
    AND end_station_name != 'Leavitt St & Argyle')

  OR (end_station_id = 'CHI00511'
    AND end_station_name != 'Stony Island Ave & 57th St')

  OR (end_station_id = 'CHI00624'
    AND end_station_name != 'Damen Ave & Coulter St')

  OR (end_station_id = 'CHI00632'
    AND end_station_name != 'North Branch St & Haines St')

  OR (end_station_id = 'CHI00752'
    AND end_station_name != 'Sheridan Rd & Loyola Ave')

  OR (end_station_id = 'CHI00798'
    AND end_station_name = 'Orrington & Clark')

  OR (end_station_id = 'CHI00806'
    AND end_station_name != 'W Washington Blvd & N Peoria St')

  OR (end_station_id = 'CHI00808'
    AND end_station_name != 'N Carpenter St & W Lake St')

  OR (end_station_id = 'CHI00816'
    AND end_station_name != 'Hubbard St Depot')

  OR (end_station_id = 'CHI00822'
    AND end_station_name != 'Ping Tom Park East')

  OR (end_station_id = 'CHI00825'
    AND end_station_name != 'Ada St & 113th Pl')

  OR (end_station_id = 'CHI00833'
    AND end_station_name != 'N Paulina St & Lincoln Ave')

  OR (end_station_id = 'CHI00834'
    AND end_station_name != 'N Southport Ave & W Newport Ave')

  OR (end_station_id = 'CHI00836'
    AND end_station_name != 'W Armitage Ave & N Sheffield Ave')

  OR (end_station_id = 'CHI00878'
    AND end_station_name != 'Morgan St & Lake St')

  OR (end_station_id = 'CHI00882'
    AND end_station_name != 'N Damen Ave & W Chicago Ave')

  OR (end_station_id = 'CHI00943'
    AND end_station_name != 'N Whipple St & Irving Park Rd')

  OR (end_station_id = 'CHI01665'
    AND end_station_name != 'Hastings St Depot')

  OR (end_station_id = 'CHI01744'
    AND end_station_name != 'St Clair St & Erie St')

  OR (end_station_id = 'CHI01755'
    AND end_station_name != 'Kostner Ave & 87th St')

  OR (end_station_id = 'CHI01757'
    AND end_station_name != 'Springfield Ave & 80th St')

  OR (end_station_id = 'CHI01783'
    AND end_station_name != 'Meade Ave & Belmont Ave')

  OR (end_station_id = 'CHI01797'
    AND end_station_name != 'St Louis St & 71st St')

  OR (end_station_id = 'CHI01837'
    AND end_station_name != 'Lincoln Ave & Roscoe St')

  OR (end_station_id = 'CHI01851'
    AND end_station_name != 'St Louis Ave & 59th St')

  OR (end_station_id = 'CHI01859'
    AND end_station_name != 'Kolin Ave & 26th St')

  OR (end_station_id = 'CHI01988'
    AND end_station_name != 'Green St & Randolph St')

  OR (end_station_id = 'CHI02022'
    AND end_station_name != 'Bissell St & Armitage Ave')

  OR (end_station_id = 'CHI02025'
    AND end_station_name != 'Michigan Ave & 9th St')

  OR (end_station_id = 'CHI02044'
    AND end_station_name != 'Robert Crown Community Center')

  OR (end_station_id = 'CHI02046'
    AND end_station_name != 'Divvy Stations Warehouse')

  OR (end_station_id = 'CHI02052'
    AND end_station_name != 'Wilton Ave & Diversey Pkwy')

  OR (end_station_id = 'CHI02086'
    AND end_station_name != 'Richmond St & Bloomingdale Ave')

  OR (end_station_id = 'CHI02094'
    AND end_station_name != 'Rockwell/Irving Park')

  OR (end_station_id = 'CHI02101'
    AND end_station_name != "Riley O'Neil Memorial Station at City Hall")

  OR (end_station_id = 'CHI02170'
    AND end_station_name != 'Kenwood Ave & 57th St')

  OR (end_station_id = 'CHI02173'
    AND end_station_name != 'Clark St & Madison St')

  OR (end_station_id = 'CHI02175'
    AND end_station_name != 'Dearborn St & Adams St')

  OR (end_station_id = 'CHI02197'
    AND end_station_name = 'Cottage Grove Ave & 115th St')

  OR (end_station_id = 'CHI02365'
    AND end_station_name != 'North Ave Beach Pedestrian Bridge')

  OR (end_station_id = 'CHI02366'
    AND end_station_name != 'North Ave Beach')

  OR (end_station_id = 'CHI02412'
    AND end_station_name != 'Damen Ave & Rogers St')

GROUP BY
  end_station_id,
  end_station_name
ORDER BY
  end_station_id,
  end_station_name;


-- =====================================================
-- 9.5 Verify Record Count After Ending Station Standardization
-- =====================================================

-- Confirm ending station name standardization did not add or remove records.

WITH record_counts AS (
  SELECT
    (SELECT
      COUNT(*)
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_standardized`
    ) AS before_count,

    (SELECT
      COUNT(*)
    FROM
      `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_fully_standardized`
    ) AS after_count
)

SELECT
  before_count,
  after_count,
  after_count - before_count AS record_difference
FROM
  record_counts;

-- =====================================================
-- 10.1 Identify Empty Strings in Text Columns
-- =====================================================

-- Count empty strings in all seven STRING columns.

SELECT
  COUNTIF(ride_id = '') AS empty_ride_id,
  COUNTIF(rideable_type = '') AS empty_rideable_type,
  COUNTIF(member_casual = '') AS empty_member_casual,
  COUNTIF(start_station_id = '') AS empty_start_station_id,
  COUNTIF(start_station_name = '') AS empty_start_station_name,
  COUNTIF(end_station_id = '') AS empty_end_station_id,
  COUNTIF(end_station_name = '') AS empty_end_station_name
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 10.2 Identify Zero and Unusually Long Ride Durations
-- =====================================================

-- Examine ride durations in seconds to identify
-- zero-duration rides and unusually long rides.

SELECT
  COUNT(*) AS total_records,
  COUNTIF(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND) = 0
  ) AS zero_duration_rides,
  MIN(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND)
  ) AS shortest_ride_seconds,
  MAX(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND)
  ) AS longest_ride_seconds,
  AVG(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND)
  ) AS average_ride_seconds
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 10.2.2 Verify Longest Ride Durations
-- =====================================================

-- Display the 20 longest ride durations.

SELECT
  ride_id,
  started_at,
  ended_at,
  TIMESTAMP_DIFF(ended_at, started_at, SECOND) AS ride_duration_seconds
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  ended_at IS NOT NULL
  AND started_at IS NOT NULL
ORDER BY
  ride_duration_seconds DESC
LIMIT 20;


-- =====================================================
-- 10.2.3 Examine Rides Over 24 Hours by Rider and Bike Type
-- =====================================================

-- Group rides exceeding 24 hours by rider category and bike type.

SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS rides_over_24_hours,
  AVG(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND)
  ) / 3600 AS average_duration_hours,
  MAX(
    TIMESTAMP_DIFF(ended_at, started_at, SECOND)
  ) AS longest_duration_seconds
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400
GROUP BY
  member_casual,
  rideable_type
ORDER BY
  member_casual,
  rideable_type;


-- =====================================================
-- 10.2.4 Examine Rides Over 24 Hours by Duration Range
-- =====================================================

-- Group rides exceeding 24 hours into duration ranges.

SELECT
  CASE
    WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) <= 90000
      THEN '24-25 hours'
    WHEN TIMESTAMP_DIFF(ended_at, started_at, SECOND) <= 93600
      THEN '25-26 hours'
    ELSE 'Over 26 hours'
  END AS duration_range,
  COUNT(*) AS ride_count
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400
GROUP BY
  duration_range
ORDER BY
  duration_range;


-- =====================================================
-- 10.3 Check Latitude and Longitude Validity
-- =====================================================

-- Identify coordinates outside valid geographic ranges.

SELECT
  COUNT(*) AS total_records,
  COUNTIF(start_lat < -90 OR start_lat > 90) AS invalid_start_latitudes,
  COUNTIF(start_lng < -180 OR start_lng > 180) AS invalid_start_longitudes,
  COUNTIF(end_lat < -90 OR end_lat > 90) AS invalid_end_latitudes,
  COUNTIF(end_lng < -180 OR end_lng > 180) AS invalid_end_longitudes
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 10.3.2 Identify Coordinates Outside the Chicago Area
-- =====================================================

-- Identify coordinates outside a broad geographic boundary
-- surrounding the Chicago metropolitan area.

SELECT
  COUNTIF(
    start_lat IS NOT NULL
    AND start_lng IS NOT NULL
    AND (start_lat < 41.0 OR start_lat > 42.5
      OR start_lng < -88.5 OR start_lng > -87.0)
  ) AS outside_start_coordinates,
  COUNTIF(
    end_lat IS NOT NULL
    AND end_lng IS NOT NULL
    AND (end_lat < 41.0 OR end_lat > 42.5
      OR end_lng < -88.5 OR end_lng > -87.0)
  ) AS outside_end_coordinates
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;


-- =====================================================
-- 10.4 Verify Final Dataset Record Count
-- =====================================================

-- Confirm the final cleaned dataset record count.

SELECT
  COUNT(*) AS final_total_records
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`;
