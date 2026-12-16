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

