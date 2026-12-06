-- How many practices are persistent outliers at other thresholds?
WITH t(threshold) AS (VALUES (1.25), (1.5), (1.75), (2.0)),
months AS (
  SELECT t.threshold, s.PRACTICE_CODE,
         COUNT(*) FILTER (WHERE s.ratio > t.threshold) AS high_months
  FROM scores s CROSS JOIN t
  GROUP BY t.threshold, s.PRACTICE_CODE
)
SELECT threshold,
       COUNT(*) FILTER (WHERE high_months = 24) AS all_24_months,
       COUNT(*) FILTER (WHERE high_months >= 20) AS at_least_20_of_24
FROM months
GROUP BY threshold
ORDER BY threshold;
