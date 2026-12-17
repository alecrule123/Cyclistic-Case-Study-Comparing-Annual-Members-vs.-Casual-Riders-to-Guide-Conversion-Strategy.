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
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual
ORDER BY
  total_rides DESC;

-- Results:
-- Annual members: 4,118,017 rides
-- Casual riders: 2,268,004 rides
--
-- Annual members accounted for approximately 64.5% of rides,
-- while casual riders accounted for approximately 35.5%.
--
-- Annual members took approximately 1.82 times as many rides
-- as casual riders during the analysis period.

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
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual
ORDER BY
  member_casual;

-- Results:
-- Casual riders: 19.43 minutes
-- Annual members: 11.69 minutes
--
-- Casual riders had a longer average ride duration
-- than annual members.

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
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual
ORDER BY
  member_casual;

-- Results:
-- Casual riders: 10.48 minutes
-- Annual members: 8.42 minutes
--
-- Casual riders had a higher median ride duration
-- than annual members.
--
-- Both groups had average ride durations higher than
-- their median durations, suggesting that longer rides
-- pulled the averages upward.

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
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  day_of_week
ORDER BY
  member_casual,
  day_of_week;

-- Results:
-- Casual riders had their highest ride volume on Saturday
-- (482,497), followed by Sunday (371,275).
-- Their lowest ride volume was on Wednesday (261,097).
--
-- Annual members had their highest ride volume on Tuesday
-- (677,600) and their lowest on Sunday (442,848).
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
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  day_of_week
ORDER BY
  member_casual,
  day_of_week;

-- Results:
-- Casual riders had their longest average rides on Sunday
-- (22.48 minutes), followed by Saturday (21.89 minutes).
-- Their shortest average rides occurred on Wednesday (16.36 minutes).
--
-- Annual members had their longest average rides on Saturday
-- (12.95 minutes), followed by Sunday (12.83 minutes).
-- Their shortest average rides occurred on Wednesday (11.09 minutes).
--
-- Both membership groups took longer rides on weekends.
-- Casual riders had longer average ride durations than members
-- on every day of the week.

-- =====================================================
-- 5. Monthly Ride Trends
-- =====================================================

-- Business question:
-- Do casual riders and annual members use Cyclistic
-- differently across the months of the year?

-- Purpose:
-- Compare monthly ride volume between the two membership
-- groups to identify seasonal patterns.

-- Limit the analysis to December 2025 through November 2026.

SELECT
  member_casual,
  FORMAT_TIMESTAMP('%Y-%m', started_at) AS month,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  month
ORDER BY
  month,
  member_casual;


-- Results:
-- Annual members took more rides than casual riders
-- during every month of the analysis period.
--
-- Casual riders had their highest ride volume in July
-- (357,779 rides) and their lowest in January
-- (24,740 rides).
--
-- Annual members had their highest ride volume in August
-- (521,092 rides) and their lowest in December
-- (112,455 rides).
--
-- Both membership groups experienced increased ride volume
-- during the warmer months and lower ride volume during
-- the colder months.
--
-- Casual rider usage appeared more concentrated in the
-- warmer months, while annual members maintained higher
-- ride volume throughout the year.

-- -----------------------------------------------------
-- 5.1 Monthly Ride Distribution for Visualization
-- -----------------------------------------------------

-- Purpose:
-- Calculate the percentage of each membership group's
-- total annual rides that occurred in each month.
-- This allows monthly riding patterns to be compared
-- without differences in total ride volume dominating
-- the comparison.

WITH monthly_rides AS (
  SELECT
    member_casual,
    FORMAT_TIMESTAMP('%Y-%m', started_at) AS month,
    COUNT(*) AS total_rides
  FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
  WHERE
    started_at >= TIMESTAMP('2025-12-01')
    AND started_at < TIMESTAMP('2026-12-01')
  GROUP BY
    member_casual,
    month
)

SELECT
  member_casual,
  month,
  total_rides,
  ROUND(
    total_rides * 100.0 /
    SUM(total_rides) OVER (PARTITION BY member_casual),
    2
  ) AS percentage_of_group_rides
FROM
  monthly_rides
ORDER BY
  month,
  member_casual;

-- Results:
-- Casual riders had their highest monthly share of rides
-- in July (15.78%), followed by August (15.30%).
--
-- Annual members had their highest monthly share of rides
-- in August (12.65%), followed by July (12.42%).
--
-- July and August accounted for approximately 31.08% of
-- casual riders' annual rides and 25.07% of member rides.
--
-- Casual riders' activity was more concentrated in the
-- warmer months, while members had a more distributed
-- pattern throughout the year.

-- =====================================================
-- 6. Bike Type Preferences
-- =====================================================

-- Business question:
-- Do casual riders and annual members prefer different
-- types of Cyclistic bikes?

-- Purpose:
-- Compare the number of rides each membership group takes
-- using each bike type.

SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  rideable_type
ORDER BY
  member_casual,
  total_rides DESC;


-- Results:
-- Both casual riders and annual members used electric bikes
-- more often than classic bikes.
--
-- Casual riders took 1,735,664 electric bike rides and
-- 532,340 classic bike rides.
--
-- Annual members took 2,897,040 electric bike rides and
-- 1,220,977 classic bike rides.
--
-- Electric bikes accounted for approximately 76.5% of
-- casual rides and 70.4% of member rides.
--
-- Casual riders had a higher percentage of electric bike
-- usage than annual members.

-- =====================================================
-- 7. Hourly Ride Patterns
-- =====================================================

-- Business question:
-- Do casual riders and annual members use Cyclistic
-- at different times of the day?

-- Purpose:
-- Compare the number of rides taken by each membership
-- group during each hour of the day.

SELECT
  member_casual,
  EXTRACT(HOUR FROM started_at) AS hour_of_day,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  hour_of_day
ORDER BY
  hour_of_day,
  member_casual;


-- Results:
-- Both casual riders and annual members had their highest
-- ride volume at 5 PM.
--
-- Casual riders recorded 212,427 rides at 5 PM, followed
-- by 195,957 rides at 4 PM.
--
-- Annual members recorded 440,871 rides at 5 PM, followed
-- by 387,605 rides at 4 PM.
--
-- Annual members also showed a noticeable increase in
-- ride volume during morning commuting hours, particularly
-- between 6 AM and 8 AM.
--
-- Casual riders had a more spread-out usage pattern
-- throughout the late morning and afternoon.

-- =====================================================
-- 8. Starting Station Popularity
-- =====================================================

-- Business question:
-- Do casual riders and annual members tend to start
-- their rides at different Cyclistic stations?

-- Purpose:
-- Identify the most popular starting stations for each
-- membership group and compare their usage.

SELECT
  member_casual,
  start_station_name,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
  AND start_station_name IS NOT NULL
GROUP BY
  member_casual,
  start_station_name
ORDER BY
  member_casual,
  total_rides DESC;


-- Results:
-- The top 10 starting stations for casual riders included
-- several popular Chicago attractions and lakefront locations.
--
-- Navy Pier was the most popular starting station for casual
-- riders, with 50,590 rides.
--
-- Other popular casual rider starting stations included
-- DuSable Lake Shore Dr & Monroe St (28,577),
-- Michigan Ave & Oak St (21,052), and Millennium Park (17,349).
--
-- Annual members had a different pattern. Their most popular
-- starting stations were primarily downtown street
-- intersections.
--
-- Canal St & Madison St was the most popular starting station
-- for annual members, with 23,384 rides, followed by
-- State St & Chicago Ave (23,263) and
-- Kingsbury St & Kinzie St 2 (23,110).
--
-- Casual riders' most popular starting stations were more
-- concentrated around tourist attractions and lakefront areas,
-- while annual members' most popular starting stations were
-- primarily located around downtown streets and intersections.

-- -----------------------------------------------------
-- 8.1 Top 5 Starting Stations for Visualization
-- -----------------------------------------------------

-- Purpose:
-- Identify the five most popular starting stations for
-- each membership group and calculate the percentage
-- of each group's rides that started at those stations.
-- This prepares the results for the Tableau visualization.

WITH station_rides AS (
  SELECT
    member_casual,
    start_station_name,
    COUNT(*) AS total_rides
  FROM
    `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
  WHERE
    started_at >= TIMESTAMP('2025-12-01')
    AND started_at < TIMESTAMP('2026-12-01')
    AND start_station_name IS NOT NULL
  GROUP BY
    member_casual,
    start_station_name
),

station_percentages AS (
  SELECT
    member_casual,
    start_station_name,
    total_rides,
    ROUND(
      total_rides * 100.0 /
      SUM(total_rides) OVER (PARTITION BY member_casual),
      2
    ) AS percentage_of_group_rides
  FROM
    station_rides
),

ranked_stations AS (
  SELECT
    *,
    ROW_NUMBER() OVER (
      PARTITION BY member_casual
      ORDER BY total_rides DESC
    ) AS station_rank
  FROM
    station_percentages
)

SELECT
  member_casual,
  start_station_name,
  total_rides,
  percentage_of_group_rides
FROM
  ranked_stations
WHERE
  station_rank <= 5
ORDER BY
  member_casual,
  station_rank;

-- Results:
-- Casual riders' most popular starting station was Navy Pier,
-- accounting for 2.84% of rides with known starting stations.
--
-- The top five casual starting stations accounted for
-- approximately 7.54% of rides with known starting stations.
--
-- Annual members' top starting stations were more evenly
-- distributed, with percentages ranging from 0.63% to 0.71%.
-- Their top five stations accounted for approximately 3.42%.
--
-- Casual riders showed greater concentration around their
-- most popular starting stations than annual members.

-- -----------------------------------------------------
-- 9.1 Weekday vs. Weekend Ride Distribution for Tableau
-- -----------------------------------------------------

-- Purpose:
-- Compare weekday and weekend ride totals between
-- casual riders and annual members.

SELECT
  member_casual,
  CASE
    WHEN EXTRACT(DAYOFWEEK FROM started_at) IN (1, 7)
      THEN 'Weekend'
    ELSE 'Weekday'
  END AS day_type,
  COUNT(*) AS total_rides
FROM
  `cyclistic-bike-share-analysis0.cyclistic_data.cyclistic_trips_final`
WHERE
  started_at >= TIMESTAMP('2025-12-01')
  AND started_at < TIMESTAMP('2026-12-01')
GROUP BY
  member_casual,
  day_type
ORDER BY
  member_casual,
  day_type;

-- Results:
-- Casual riders: 1,414,232 weekday rides and 853,772 weekend rides.
-- Annual members: 3,142,652 weekday rides and 975,365 weekend rides.
--
-- Approximately 37.6% of casual rides occurred on weekends,
-- compared with 23.7% of member rides.
--
-- Casual riders had a stronger weekend riding pattern,
-- while annual members were more weekday-oriented.
