-- SELECT *
-- FROM leadtime_table;

-- SELECT *
-- FROM leadtime_table
-- LIMIT 5;
-- Dates are stored as text in the format YYYY-MM-DD. The following query calculates the lead time in days for each SKU by subtracting the production initiation date from the production completion date using the julianday function. The result is limited to 10 records for review.
-- SELECT sku_number,
--        julianday(production_completion) - julianday(production_initiation) AS leadtime
-- FROM leadtime_table
-- LIMIT 10;
-- Check for any records where the production initiation or completion dates are marked as "NA", which indicates missing data. This query counts the number of such records.
-- SELECT COUNT(*)
-- FROM leadtime_table
-- WHERE production_initiation = "NA" OR production_completion = "NA";
-- Check for any records where the calculated lead time is less than or equal to zero, which may indicate data entry errors or anomalies. This query counts the number of such records.
-- SELECT COUNT(*)
-- FROM (SELECT julianday(production_completion) - julianday(production_initiation) AS leadtime
--       FROM leadtime_table)
--       WHERE leadtime <= 0;
-- The following query retrieves all records where the calculated lead time is less than or equal to zero, allowing for a detailed review of potential data issues. This can help identify specific SKUs that may require further investigation or correction.
-- SELECT *
-- FROM (SELECT sku_number,
--              production_initiation,
--              production_completion,
--              julianday(production_completion) - julianday(production_initiation) AS leadtime
--       FROM leadtime_table)
-- WHERE leadtime <= 0;
-- julianday function was not covered in lecutre; but we couldn't figure out another way to take the date as formated into the way we needed it. We used SQLite documentation (see References).
-- SELECT COUNT(*) 
-- FROM leadtime_table;

-- Checks there are 100,118 rows and 0 NA dates. 6 rows have a lead time of 0 (start and finish on the same day) and 0 rows have a negative lead time (finish before start).  The lead time is calculated as the difference between the production completion date and the production initiation date, measured in days.  The query uses the julianday function to convert the date strings into Julian day numbers, which allows for accurate date arithmetic.  The results are limited to 10 records for review, providing a snapshot of the lead time calculations for different SKUs.

SELECT sku_number,
       julianday(production_completion) - julianday(production_initiation) AS leadtime
FROM leadtime_table;