-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-20/problem?isFullScreen=true
-- Problem     Weather Observation Station 20
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-30, 01:08 a.m.
-- ──────────────────────────────────────────────────

WITH ORDERED_DATA AS (
    SELECT 
        LAT_N,
        ROW_NUMBER() OVER (ORDER BY LAT_N) AS RN,
        COUNT(*) OVER () AS TOTAL_ROWS
    FROM STATION
    WHERE LAT_N IS NOT NULL
)
SELECT ROUND(LAT_N, 4) AS MEDIAN
FROM ORDERED_DATA
WHERE RN = FLOOR((TOTAL_ROWS + 1) / 2.0);
