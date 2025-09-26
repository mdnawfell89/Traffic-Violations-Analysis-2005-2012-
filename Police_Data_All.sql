-- Yearly breakdown of stop outcomes: Citation, Warning, and Arrest Driver
-- Monthly breakdown of violations (Citation, Warning, Arrest)
-- Daily breakdown of violations (Citation, Warning, Arrest)
-- Hourly breakdown of violations
-- Includes day of week and hour of the day
-- Helps analyze peak hours for each type of stop outcome
-- Stores the result into a new table: violation_hour
SELECT
    YEAR(stop_date) AS year,
    MONTH(stop_date) AS month,
    DAY(stop_date) AS day,
	DATEPART(HOUR, stop_time) AS hour,
    DATENAME(MONTH, stop_date) AS month_name,
    DATENAME(WEEKDAY, stop_date) AS day_name,
    COUNT(CASE WHEN stop_outcome = 'Citation' THEN 1 END) AS citation_count,
    COUNT(CASE WHEN stop_outcome = 'Warning' THEN 1 END) AS warning_count,
    COUNT(CASE WHEN stop_outcome = 'Arrest Driver' THEN 1 END) AS arrest_count
-- Optionally store result into a new table using INTO (commented out)
--into violation_hour
FROM police_data2
GROUP BY 
    YEAR(stop_date), 
    MONTH(stop_date), 
    DAY(stop_date),
    DATENAME(MONTH, stop_date),
    DATENAME(WEEKDAY, stop_date),
	DATEPART(HOUR, stop_time)
ORDER BY year, month, day, HOUR;
--____________________________________________________________________

-- Daily and hourly breakdown of different types of traffic violations
-- Useful for analyzing trends by time of day and day of week
-- This query breaks down the counts of specific violation types (e.g., Speeding, Equipment issues, etc.)

SELECT
    YEAR(stop_date) AS year,                    -- Extract the year of the stop
    MONTH(stop_date) AS month,                  -- Extract the month number
    DAY(stop_date) AS day,                      -- Extract the day of the month
    DATEPART(HOUR, stop_time) AS hour,          -- Extract the hour from the stop time
    DATENAME(MONTH, stop_date) AS month_name,   -- Get the full month name (e.g., January)
    DATENAME(WEEKDAY, stop_date) AS day_name,   -- Get the full day name (e.g., Monday)

    -- Count the number of occurrences for each specific violation type
    COUNT(CASE WHEN violation = 'Speeding' THEN 1 END) AS speeding,
    COUNT(CASE WHEN violation = 'Moving violation' THEN 1 END) AS moving_violation,
    COUNT(CASE WHEN violation = 'Equipment' THEN 1 END) AS equipment,
    COUNT(CASE WHEN violation = 'Registration/plates' THEN 1 END) AS registration_plates,
    COUNT(CASE WHEN violation = 'Other' THEN 1 END) AS other

    -- Optionally store the result into a new table (commented out)
    -- INTO violation_types
FROM police_data2
GROUP BY 
    YEAR(stop_date), 
    MONTH(stop_date), 
    DAY(stop_date),
    DATENAME(MONTH, stop_date),
    DATENAME(WEEKDAY, stop_date),
    DATEPART(HOUR, stop_time)
ORDER BY year, month, day, hour;  -- Sort results chronologically
