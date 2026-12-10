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
