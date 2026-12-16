# Data Cleaning Log

## 1. Project Overview

**Project:** Cyclistic Bike-Share Analysis  
**Tools:** Google BigQuery, SQL  
**Dataset:** Cyclistic Historical Bike-Share Trip Data  
**Planned Analysis Period:** December 2025 – November 2026

### Purpose
This document records the steps taken to inspect, clean, and prepare the Cyclistic bike-share dataset for analysis. It also documents data quality issues, observations, and decisions made throughout the process.

---

## 2. Data Collection and Initial Inspection

| Step | Work Performed | Observations / Notes |
|---|---|---|
| 1 | Downloaded 12 monthly datasets | December 2025 – November 2026 |
| 2 | Extracted monthly ZIP archives | Extracted CSV files are being stored locally. |
| 3 | Reviewed monthly filenames | Observed a possible January 2026 filename discrepancy. The extracted CSV filename appeared to indicate 2025, although it was a different file from the January 2025 dataset. Requires verification against the actual ride dates. |

---

## 3. Data Cleaning Process

1. Imported the 12 monthly CSV datasets into BigQuery.
   - Used automatic schema detection during each import.
2. Inspected the schemas of all 12 monthly tables using `INFORMATION_SCHEMA.COLUMNS`.
   - Compared column names and data types to identify inconsistencies between tables and any potentially incorrect data types.
   - Identified `ride_id` as having an inconsistent data type in October and November 2026, where it was imported as INT instead of STRING.
3. Combined all 12 monthly tables into one dataset using `UNION ALL`.
   - Converted `ride_id` to STRING for October and November 2026 using `CAST()` to maintain consistent data types across all 12 months.
   - Created the combined table named `cyclistic_trips_combined`.
   - Verified that the combined dataset contained 6,386,317 records.
3. Identified and removed duplicate records.
   - Identified 35 duplicate ride IDs, each appearing twice.
   - Inspected all 70 associated records and confirmed they were identical.
   - Removed 35 redundant records using `SELECT DISTINCT`.
   - Created a new deduplicated table while preserving the original combined dataset.
4. Inspected and removed leading and trailing spaces from text columns.
   - Inspected all seven STRING columns for leading and trailing spaces.
   - Confirmed `ride_id` and `member_casual` contained no leading or trailing spaces.
   - Identified affected values in the four station columns and counted their individual occurrences.
   - Total affected records by column:
     - `start_station_name`: [33,639]
     - `end_station_name`: [35,446]
     - `start_station_id`: [643]
     - `end_station_id`: [587]
   - Used `TRIM()` to remove extra spaces from station names and IDs.
   - Created a new cleaned table while preserving the previous deduplicated dataset.
   - Verified the cleaning process by checking all four station columns again.
   - Confirmed no leading or trailing spaces remained in any of the four columns.
5. Identified and investigated missing values.
   - Inspected all 13 columns for NULL values and counted missing values by column.
   - Compared missing station names and IDs to determine whether missing values occurred together.
   - Confirmed missing starting station names and IDs occurred together.
   - Identified records with missing ending station names, IDs, and coordinates.
   - Compared records with missing station information against required analysis fields.
   - Confirmed all 2,117,709 records with missing station information still contained valid timestamps and rider categories.
   - Investigated all 5,169 records with missing ending coordinates and confirmed they also lacked ending station information but retained the fields needed for primary analysis.
   - Ran a final NULL check across all 13 columns in the fully standardized dataset.
   - Counted unique records containing at least one NULL value, identifying 2,117,709 affected records.
   - Retained all records with missing values because the missing information does not prevent the primary ride-duration and rider-type analyses.
   - No records were removed due to missing values.
   - During a later review of data quality (after step 9), revisited missing station information to determine whether missing values could be recovered using existing station name and ID relationships.
   - Investigated 161 records with missing ending station IDs.
   - Identified 86 distinct ending station names and confirmed each corresponded to exactly one known ending station ID.
   - Filled all 161 missing ending station IDs using the verified station name-to-ID matches.
   - Created a new table named `cyclistic_trips_final`, preserving the previous fully standardized dataset.
   - Verified that 161 ending station IDs were recovered and 1,371,444 missing ending station IDs remained.
   - Verified that the correction did not change the total record count of 6,386,033.
   - Recalculated the number of unique records containing at least one NULL value, reducing the count from 2,117,709 to 2,117,581.
6. Identified and excluded records with invalid timestamps.
   - Identified 249 records where `ended_at` occurred before `started_at`.
   - Determined these records could not provide reliable ride-duration measurements.
   - Excluded the 249 records from the cleaned dataset while preserving the previous dataset.
   - Created a new validated table named `cyclistic_trips_validated`.
   - Reduced the dataset from 6,386,282 to 6,386,033 records.
   - Verified that no records with invalid timestamp order remained.
7. Inspected rider and bike categories for unexpected values.
   - Examined distinct values and counted occurrences in `member_casual` and `rideable_type`.
   - Confirmed `member_casual` contained only `member` and `casual`, accounting for all 6,386,033 records.
   - Confirmed `rideable_type` contained only `electric_bike` and `classic_bike`, accounting for all 6,386,033 records.
   - Found no unexpected or inconsistent category values.
   - No cleaning was necessary.
8. Investigated and standardized starting station names.
   - Identified 107 station name variations across 52 starting station IDs.
   - Compared station names, coordinates, occurrence counts, and date ranges to investigate inconsistencies.
   - Compared station information against the 2026 City of Chicago Divvy Bicycle Stations dataset
   - Confirmed Street Spellings with Chicago.gov Street Guide
   - Standardized approved station names, including spelling differences, formatting inconsistencies, temporary locations, and station name changes.
   - Preserved meaningful distinctions and investigated exceptions where station IDs were associated with different physical locations.
   - Created a new standardized table named `cyclistic_trips_standardized` using `cyclistic_trips_validated` as the source, leaving the original validated dataset unchanged.
   - Verified that all targeted station name variations were successfully standardized.
   - Documented exceptions:
     - `CHI00798`: Preserved Dodge Ave & Mulford St separately from Orrington Ave & Clark St because they represent different locations.
     - `CHI01222`: Preserved Evanston Civic Center and Dempster CTA as separate locations.
     - `CHI02331`: Retained the single Hastings Test Station record without modification.
     - `CHI02371` and `CHI02372`: Preserved numbered public rack names because the numbers may identify distinct physical racks.
9. Investigated and standardized ending station names.
   - Identified 105 ending station name variations across 51 ending station IDs.
   - Compared occurrence counts, average coordinates, and date ranges to investigate inconsistencies.
   - Used the same investigation process as the starting station analysis to evaluate potential naming differences and distinct locations.
   - Standardized approved ending station names, including spelling differences, formatting inconsistencies, temporary locations, and station name changes.
   - Used the previously standardized starting station names as a reference to maintain consistency between starting and ending station records.
   - Created a new table named `cyclistic_trips_fully_standardized` using `cyclistic_trips_standardized` as the source, preserving the previous dataset.
   - Verified that none of the targeted ending station name variations remained after standardization.
   - Documented exceptions:
     - `CHI00798`: Standardized `Orrington & Clark` to `Orrington Ave & Clark St`. Kept `Dodge Ave & Mulford St` unchanged because the two names represent different physical locations associated with the same station ID.
     - `CHI01222`: Kept `Evanston Civic Center` and `Dempster CTA` as separate station names because they represent different locations rather than naming variations.
     - `CHI02197`: Changed the single `Cottage Grove Ave & 115th St` record to `Front Ave & 115th St` to match the selected standardized station name.
     - `CHI02331`: Kept the single `Hastings Test Station` record unchanged rather than assigning it another station name without sufficient evidence.
     - `CHI02371` and `CHI02372`: Kept the numbered public rack names unchanged because the rack numbers may distinguish separate physical locations.
10. Completed additional data quality checks.
   - Inspected all seven STRING columns for empty strings.
     - Checked `ride_id`, `rideable_type`, `member_casual`, `start_station_id`, `start_station_name`, `end_station_id`, and `end_station_name`.
     - Confirmed that no empty strings were present in any of the seven columns.
   - Investigated zero and unusually long ride durations.
     - Identified 2,004 rides with durations recorded as 0 seconds.
     - Identified a longest ride duration of 93,597 seconds (approximately 26 hours).
     - Identified 5,046 rides exceeding 24 hours.
     - Confirmed that all 5,046 rides exceeding 24 hours used classic bikes, including 4,007 casual rides and 1,039 member rides.
     - Found that 5,034 of these rides lasted between 24 and 25 hours, while 12 lasted between 25 and 26 hours.
     - Inspected the 20 longest rides to investigate unusually long durations.
     - Retained all zero-duration and unusually long rides because there was insufficient evidence to determine that these records were invalid.
   - Checked latitude and longitude values for invalid or geographically inconsistent coordinates.
     - Confirmed that no starting or ending coordinates fell outside the valid global latitude and longitude ranges.
     - Checked coordinates against broad geographic boundaries surrounding the Chicago metropolitan area.
     - Found no starting or ending coordinates outside those boundaries.
   - Verified the final dataset record count.
     - Confirmed that the final cleaned dataset contained 6,386,033 records.
     - Confirmed that the record count remained unchanged during the additional data quality checks.
---

## 4. Data Quality Summary

| Measurement | Result |
|---|---|
| Initial total records | 6,386,317 |
| Final total records | 6,386,033 |
| Duplicate records identified and removed | 35 |
| Records with missing values identified | 2,117,581 |
| Records with missing values removed | 0 |
| Invalid records identified and removed | 249 |

---

## 5. Additional Notes and Decisions

- Original ZIP archives and extracted CSV files are being kept locally to preserve the source data.
- Original datasets will remain unchanged during the cleaning process.
- The possible January 2026 filename discrepancy will be investigated during data inspection.
