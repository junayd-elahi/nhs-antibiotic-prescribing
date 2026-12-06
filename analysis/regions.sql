-- Where are the persistent outliers? (ICB as of August 2026)
WITH outliers AS (
  SELECT PRACTICE_CODE FROM scores
  WHERE ratio > 1.5 GROUP BY PRACTICE_CODE HAVING COUNT(*) = 24
), latest AS (
  SELECT PRACTICE_CODE, ICB_NAME FROM raw.epd_antibiotics WHERE month = '202608'
)
SELECT ICB_NAME, COUNT(*) AS persistent_outliers
FROM outliers JOIN latest USING (PRACTICE_CODE)
GROUP BY ICB_NAME ORDER BY persistent_outliers DESC;
