# Cyclistic Bike-Share Analysis

## Project Overview

This project analyzes historical bike-share data from Cyclistic, a fictional bike-share company based in Chicago. The purpose of the analysis is to understand how annual members and casual riders use Cyclistic bikes differently and identify opportunities to increase annual memberships.

The analysis covers 12 months of ride data, from December 2025 through November 2026.

## Business Task

**How do annual members and casual riders use Cyclistic bikes differently?**

The goal is to identify differences in riding behavior between the two membership groups and use those findings to develop recommendations that could help convert casual riders into annual members.

## Data Sources

The project uses the Cyclistic Historical Bike-Share Trip Data, consisting of 12 monthly CSV files covering December 2025 through November 2026.

The dataset includes information such as:
- Ride identification numbers
- Bike types
- Starting and ending station names and IDs
- Ride start and end timestamps
- Starting and ending coordinates
- Rider membership type

## Tools Used

- **Google BigQuery:** Data storage, cleaning, and analysis.
- **SQL:** Combining monthly datasets, cleaning records, and analyzing riding patterns.
- **Tableau Public:** Creating visualizations to communicate the findings.

## Data Cleaning

The 12 monthly datasets were imported into BigQuery and combined into one table for analysis.

The cleaning process included:

- Inspecting monthly table schemas and correcting inconsistent data types.
- Combining all 12 monthly datasets.
- Identifying and removing duplicate ride records.
- Removing leading and trailing whitespace from station names and IDs.
- Reviewing missing values and filling 161 missing ending station IDs using verified station-name matches.
- Identifying and removing records with invalid timestamps.
- Checking membership and bike-type categories for unexpected values.
- Standardizing starting and ending station names using the 2026 City of Chicago Divvy station information.
- Performing additional data quality checks on ride durations, empty strings, and coordinates.

### Data Quality Summary

| **Measurement**                          | **Result** |
| ---------------------------------------- | ---------- |
| Initial total records                    | 6,386,317  |
| Final total records                      | 6,386,033  |
| Duplicate records identified and removed | 35         |
| Records with missing values identified   | 2,117,581 |
| Records with missing values removed      | 0          |
| Invalid records identified and removed   | 249        |

Missing station information was retained when it did not prevent the primary analysis. Unusual ride durations, including zero-second and rides longer than 24 hours, were also retained after review because unusual durations alone did not establish that a record was invalid.

## Data Analysis

The analysis focused on comparing ride volume, duration, timing, and station usage between casual riders and annual members.

The following questions were explored:

1. How many rides were taken by each membership group?
2. Which group had longer average and median ride durations?
3. How did ride volume differ by day of the week?
4. How did average ride duration vary by day of the week?
5. How did riding patterns change throughout the year?
6. Which bike types were preferred by each membership group?
7. What hours of the day had the highest ride activity?
8. Which starting stations were most popular for each membership group?

## Visualizations

### 1. Monthly Ride Distribution by Membership Type

![Monthly Ride Distribution](visuals/Monthly%20Ride%20Distribution.png)

[View Interactive Visualizations on Tableau Public](https://public.tableau.com/app/profile/nicholas.rule/viz/cyclistic_bike_share_analysis/MonthlyRideDistribution)

### 2. Weekday vs. Weekend Ride Distribution

![Weekday vs. Weekend Ride Distribution](visuals/Weekday%20vs.%20Weekend%20Ride%20Distribution.png)

[View Interactive Visualizations on Tableau Public](https://public.tableau.com/app/profile/nicholas.rule/viz/cyclistic_bike_share_analysis/MonthlyRideDistribution)

### 3. Hourly Ride Patterns by Membership Type

![Hourly Ride Patterns](visuals/Hourly%20Ride%20Patterns.png)

[View Interactive Visualizations on Tableau Public](https://public.tableau.com/app/profile/nicholas.rule/viz/cyclistic_bike_share_analysis/MonthlyRideDistribution)

### 4. Top Starting Stations by Membership Type

![Top Starting Stations](visuals/Top%20Starting%20Stations.png)

[View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/nicholas.rule/viz/cyclistic_bike_share_analysis/MonthlyRideDistribution)

## Key Findings

The analysis revealed several differences in how casual riders and annual members use Cyclistic bikes:

- **Ride volume:** Annual members accounted for approximately 64.5% of rides, while casual riders accounted for approximately 35.5%. This shows that casual riders already represent a substantial portion of Cyclistic's ridership and provide an opportunity for potential membership growth.

- **Ride duration:** Casual riders had longer average rides (19.43 minutes) than annual members (11.69 minutes). This suggests that casual riders may place value on longer recreational rides, which could be considered when promoting annual memberships.

- **Weekend usage:** Approximately 37.6% of casual rides occurred on weekends, compared with 23.7% of member rides. This suggests that weekend-focused membership promotions may be an effective way to reach casual riders.

- **Seasonal trends:** Both membership groups experienced increased ride activity during the spring and summer, followed by declines in the fall and winter. Casual riders exhibited greater seasonal variation, suggesting that the warmer months may provide a particularly valuable opportunity for membership marketing.

- **Bike preferences:** Both groups used electric bikes more often than classic bikes. Electric bikes accounted for approximately 76.5% of casual rides and 70.4% of member rides. Highlighting electric bike access and availability could be worth considering in membership promotions.

- **Hourly patterns:** Both groups had their highest ride volume during the late afternoon, particularly around 5 PM. Members also showed stronger morning activity. These patterns could help Cyclistic identify effective times for targeted marketing and promotions.

- **Starting stations:** Casual riders had greater concentration among their five most popular starting stations (7.54% of rides with known starting stations) than annual members (3.42%). Popular casual-rider locations, including Navy Pier, Millennium Park, and lakefront stations, could provide opportunities for location-based marketing.

## Recommendations

Based on the findings, the following recommendations could help Cyclistic increase annual memberships:

1. **Target casual riders with weekend membership promotions.** Casual riders had a stronger weekend riding pattern than annual members. Promotions that highlight the value of membership for frequent weekend use could encourage conversions.

2. **Focus marketing efforts during warmer months.** Casual riding activity increased substantially during the warmer months. Cyclistic could use this period to introduce membership offers and reach riders when bike usage is already high.

3. **Use popular casual-rider locations for targeted marketing.** Casual riders had higher concentrations at popular locations such as Navy Pier, Millennium Park, and Lakefront Stations. These locations could provide opportunities for targeted membership promotions.

These recommendations are potential strategies based on observed riding patterns. The dataset does not directly explain why riders choose casual or annual memberships.

## Conclusion

The analysis revealed clear differences in how casual riders and annual members use Cyclistic bikes. Casual riders were more active on weekends, took longer rides, and showed greater seasonal variation, while annual members demonstrated more consistent, weekday-oriented riding patterns.

These differences present opportunities for Cyclistic to tailor its membership marketing to casual riders. By focusing on weekend promotions, increasing outreach during the spring and summer months, and targeting popular casual-rider locations, Cyclistic could better communicate the value of annual memberships and encourage more casual riders to become members.

Although the data identifies differences in riding behavior, further research into rider motivations and membership preferences would help determine which strategies are most effective at increasing conversions.

## Project Files

The GitHub repository contains the SQL scripts, cleaning documentation, and project materials used throughout the analysis.

- [Data Folder README](data/README.md)
- [Data Cleaning Log](documentation/cleaning_log.md)
- [Data Import SQL](sql/01_data_import.sql)
- [Data Cleaning SQL](sql/02_data_cleaning.sql)
- [Data Analysis SQL](sql/03_data_analysis.sql)
- [Visualizations](visuals/)

Raw monthly CSV files are not included in the repository.
