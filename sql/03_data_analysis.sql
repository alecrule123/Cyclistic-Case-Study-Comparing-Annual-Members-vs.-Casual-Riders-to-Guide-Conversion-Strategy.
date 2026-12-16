-- =====================================================
-- 1. Total Rides by Membership
-- =====================================================

-- Business question:
-- How many rides were taken by casual riders
-- compared with annual members?

-- Purpose:
-- Establish an overall comparison of ride volume
-- between the two membership groups.

SELECT
  member_casual,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
GROUP BY
  member_casual
ORDER BY
  total_rides DESC;

-- Results:
-- Annual members: 4,118,024 rides
-- Casual riders: 2,268,009 rides
-- Annual members accounted for more total rides.

-- =====================================================
-- 2. Average and Median Ride Duration
-- =====================================================

-- Business question:
-- Do casual riders or annual members take longer rides on average?

-- Purpose:
-- Compare the average and median ride duration between the two membership groups.

-- -----------------------------------------------------
-- 2.1 Average Ride Duration
-- -----------------------------------------------------

SELECT
  member_casual,
  ROUND(AVG(TIMESTAMP_DIFF(ended_at, started_at, MINUTE)), 2)
    AS average_ride_duration_minutes
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
GROUP BY
  member_casual
ORDER BY
  member_casual;

-- -----------------------------------------------------
-- 2.2 Median Ride Duration
-- -----------------------------------------------------

-- Calculate the median ride duration for each membership group.
-- Use seconds instead of minutes to preserve decimal precision,
-- since TIMESTAMP_DIFF in MINUTE returns whole-minute values.
-- Divide the median seconds by 60 to convert the result to minutes.

SELECT
  member_casual,
  ROUND(
    APPROX_QUANTILES(
      TIMESTAMP_DIFF(ended_at, started_at, SECOND), 2
    )[OFFSET(1)] / 60, 2
  ) AS median_ride_duration_minutes
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
GROUP BY
  member_casual
ORDER BY
  member_casual;

-- Results:
-- Average duration:
-- Casual riders: 19.44 minutes
-- Annual members: 11.69 minutes
--
-- Median duration:
-- Casual riders: 10.40 minutes
-- Annual members: 8.47 minutes
--
-- Casual riders had longer average and median ride durations.
-- The difference between mean and median suggests that
-- longer rides are pulling the averages upward.

-- =====================================================
-- 3. Rides by Day of Week
-- =====================================================

-- Business question:
-- Do casual riders and annual members use Cyclistic differently
-- depending on the day of the week?

-- Purpose:
-- Compare the number of rides taken by each membership group
-- across the seven days of the week.


SELECT
  member_casual,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
GROUP BY
  member_casual,
  day_of_week
ORDER BY
  member_casual,
  day_of_week;


-- Results:
-- Casual riders had their highest ride volume on Saturday
-- (482,497), followed by Sunday (371,280).
-- Their lowest ride volume was on Wednesday (261,097).
--
-- Annual members had their highest ride volume on Tuesday
-- (677,600) and their lowest on Sunday (442,855).
--
-- Weekend rides accounted for approximately 37.64% of
-- casual rides and 23.69% of member rides.
--
-- Casual riders showed a stronger weekend usage pattern,
-- while annual members had a more weekday-oriented pattern.

-- =====================================================
-- 4. Average Ride Duration by Day of Week
-- =====================================================

-- Business question:
-- Do casual riders and annual members take longer rides
-- on certain days of the week?

-- Purpose:
-- Compare average ride duration by membership group
-- across the seven days of the week.


SELECT
  member_casual,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week,
  ROUND(AVG(TIMESTAMP_DIFF(ended_at, started_at, MINUTE)), 2)
    AS average_ride_duration_minutes
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
GROUP BY
  member_casual,
  day_of_week
ORDER BY
  member_casual,
  day_of_week;


-- Results:
-- Casual riders had their longest average rides on Sunday
-- (22.49 minutes), followed by Saturday (21.89 minutes).
-- Their shortest average rides occurred on Wednesday (16.36 minutes).
--
-- Annual members had their longest average rides on Saturday
-- (12.95 minutes), followed by Sunday (12.83 minutes).
-- Their shortest average rides occurred on Wednesday (11.09 minutes).
--
-- Both membership groups took longer rides on weekends.
-- Casual riders had longer average ride durations than members
-- on every day of the week.
